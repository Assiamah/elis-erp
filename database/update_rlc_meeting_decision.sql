-- Record an RLC meeting decision for one or more jobs.
-- The text argument is a JSON payload produced by the ERP decision form:
-- {
--   "job_numbers": ["JOB-001", "JOB-002"],
--   "decision_status": "Approved" | "Rejected",
--   "decision_note": "...",
--   "fullname": "...",
--   "userid": "...",
--   "regional_code": "<numeric region id>"
-- }

CREATE OR REPLACE FUNCTION csau.update_rlc_meeting_decision(bill_number text)
RETURNS text
LANGUAGE plpgsql
VOLATILE
AS $function$
DECLARE
    request_payload jsonb;
    decision_status_value text;
    decision_note_value text;
    decision_made_by_value text;
    decision_made_by_id_value text;
    regional_code_value text;
    regional_id_value integer;
    job_numbers_value text[];
    requested_count integer;
    matching_count integer;
BEGIN
    IF bill_number IS NULL OR btrim(bill_number) = '' THEN
        RETURN '0';
    END IF;

    BEGIN
        request_payload := bill_number::jsonb;
    EXCEPTION
        WHEN invalid_text_representation THEN
            RETURN '0';
    END;

    IF jsonb_typeof(request_payload -> 'job_numbers') IS DISTINCT FROM 'array' THEN
        RETURN '0';
    END IF;

    decision_status_value := btrim(COALESCE(request_payload ->> 'decision_status', ''));
    decision_note_value := btrim(COALESCE(request_payload ->> 'decision_note', ''));
    decision_made_by_value := btrim(COALESCE(request_payload ->> 'fullname', ''));
    decision_made_by_id_value := btrim(COALESCE(request_payload ->> 'userid', ''));
    regional_code_value := btrim(COALESCE(request_payload ->> 'regional_code', ''));

    IF decision_status_value NOT IN ('Approved', 'Rejected')
       OR decision_note_value = ''
       OR decision_made_by_value = ''
       OR decision_made_by_id_value = ''
       OR regional_code_value !~ '^[0-9]+$' THEN
        RETURN '0';
    END IF;

    BEGIN
        regional_id_value := regional_code_value::integer;
    EXCEPTION
        WHEN numeric_value_out_of_range THEN
            RETURN '0';
    END;
    requested_count := jsonb_array_length(request_payload -> 'job_numbers');
    IF requested_count = 0 THEN
        RETURN '0';
    END IF;

    SELECT array_agg(DISTINCT btrim(job_number))
      INTO job_numbers_value
      FROM jsonb_array_elements_text(request_payload -> 'job_numbers') AS selected(job_number)
     WHERE btrim(job_number) <> '';

    -- Reject blank or duplicate job numbers instead of silently changing the request.
    IF job_numbers_value IS NULL OR cardinality(job_numbers_value) <> requested_count THEN
        RETURN '0';
    END IF;

    -- Require every selected job to still be queued for this user's region.
    SELECT count(*)
      INTO matching_count
      FROM csau.lc_rlc_meeting_list AS meeting
     WHERE meeting.job_number = ANY(job_numbers_value)
       AND meeting.overseen_region_code = regional_id_value
       AND meeting.case_status = 'Ready For Meeting'
       AND COALESCE(meeting.decision_status, '') = '';

    IF matching_count <> requested_count THEN
        RETURN '0';
    END IF;

    UPDATE csau.lc_rlc_meeting_list AS meeting
       SET decision_status = decision_status_value,
           decision_note = decision_note_value,
           decision_date = CURRENT_TIMESTAMP,
           decision_made_by = decision_made_by_value,
           decision_made_by_id = decision_made_by_id_value,
           case_status = decision_status_value
     WHERE meeting.job_number = ANY(job_numbers_value)
       AND meeting.overseen_region_code = regional_id_value
       AND meeting.case_status = 'Ready For Meeting'
       AND COALESCE(meeting.decision_status, '') = '';

    GET DIAGNOSTICS matching_count = ROW_COUNT;
    IF matching_count <> requested_count THEN
        RAISE EXCEPTION 'RLC decision update affected % rows; expected %', matching_count, requested_count;
    END IF;

    RETURN '1';
END;
$function$;

ALTER FUNCTION csau.update_rlc_meeting_decision(text)
    OWNER TO postgres;

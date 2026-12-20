-- Save or load an editable offer-letter note for a job and compose-note type.
-- POST this JSON text to csau.save_load_lc_compose_notes(text).
-- Example load: {"action":"load","job_number":"LRD..."}
-- Example save: {"action":"save","job_number":"LRD...","type_of_compose_note":"Formal Lease","remarks_or_notes":"<p>...</p>"}

CREATE OR REPLACE FUNCTION csau.save_load_lc_compose_notes(vr_request text)
RETURNS text
LANGUAGE plpgsql
VOLATILE
AS $function$
DECLARE
    v_request jsonb := COALESCE(NULLIF(vr_request, '')::jsonb, '{}'::jsonb);
    v_action text := lower(COALESCE(v_request->>'action', ''));
    v_job_number text := NULLIF(btrim(v_request->>'job_number'), '');
    v_case_number text := NULLIF(btrim(v_request->>'case_number'), '');
    v_transaction_number text := NULLIF(btrim(v_request->>'transaction_number'), '');
    v_note_type text := NULLIF(btrim(v_request->>'type_of_compose_note'), '');
    v_content text := COALESCE(v_request->>'remarks_or_notes', '');
    v_existing_id bigint;
    v_note jsonb;
    v_region_code integer;
BEGIN
    IF v_action NOT IN ('load', 'save') THEN
        RETURN jsonb_build_object('success', false, 'message', 'Action must be load or save.')::text;
    END IF;

    IF v_job_number IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Job number is required.')::text;
    END IF;

    IF v_action = 'load' THEN
        SELECT to_jsonb(n)
          INTO v_note
          FROM csau.lc_compose_notes n
         WHERE n.job_number = v_job_number
           AND (v_note_type IS NULL OR n.type_of_compose_note = v_note_type)
         ORDER BY n.created_date DESC NULLS LAST, n.cmp_id DESC
         LIMIT 1;

        RETURN jsonb_build_object(
            'success', true,
            'action', 'load',
            'note', v_note
        )::text;
    END IF;

    IF v_case_number IS NULL OR v_note_type IS NULL OR btrim(v_content) = '' THEN
        RETURN jsonb_build_object('success', false, 'message', 'Case number, note type, and content are required to save.')::text;
    END IF;

    IF length(v_content) > 200000 THEN
        RETURN jsonb_build_object('success', false, 'message', 'Note content exceeds the allowed size.')::text;
    END IF;

    IF COALESCE(v_request->>'overseen_region_code', '') ~ '^\d+$' THEN
        v_region_code := (v_request->>'overseen_region_code')::integer;
    END IF;

    -- Serialize writes for this job/type pair so concurrent saves do not insert duplicates.
    PERFORM pg_advisory_xact_lock(hashtext(v_job_number || ':' || v_note_type));

    SELECT n.cmp_id
      INTO v_existing_id
      FROM csau.lc_compose_notes n
     WHERE n.job_number = v_job_number
       AND n.type_of_compose_note = v_note_type
     ORDER BY n.cmp_id DESC
     LIMIT 1
     FOR UPDATE;

    IF v_existing_id IS NULL THEN
        INSERT INTO csau.lc_compose_notes AS n (
            job_number,
            business_process_name,
            business_process_sub_name,
            overseen_region_code,
            case_number,
            transaction_number,
            type_of_compose_note,
            remarks_or_notes,
            created_by,
            created_by_id,
            updated_by,
            updated_by_id,
            created_date
        ) VALUES (
            v_job_number,
            NULLIF(v_request->>'business_process_name', ''),
            NULLIF(v_request->>'business_process_sub_name', ''),
            v_region_code,
            v_case_number,
            COALESCE(v_transaction_number, v_case_number),
            v_note_type,
            v_content,
            NULLIF(v_request->>'created_by', ''),
            NULLIF(v_request->>'created_by_id', ''),
            NULLIF(v_request->>'updated_by', ''),
            NULLIF(v_request->>'updated_by_id', ''),
            CURRENT_TIMESTAMP
        ) RETURNING to_jsonb(n) INTO v_note;
    ELSE
        UPDATE csau.lc_compose_notes AS n
           SET business_process_name = NULLIF(v_request->>'business_process_name', ''),
               business_process_sub_name = NULLIF(v_request->>'business_process_sub_name', ''),
               overseen_region_code = COALESCE(v_region_code, n.overseen_region_code),
               case_number = v_case_number,
               transaction_number = COALESCE(v_transaction_number, v_case_number),
               remarks_or_notes = v_content,
               updated_by = NULLIF(v_request->>'updated_by', ''),
               updated_by_id = NULLIF(v_request->>'updated_by_id', '')
         WHERE n.cmp_id = v_existing_id
         RETURNING to_jsonb(n) INTO v_note;
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'action', 'save',
        'note', v_note
    )::text;
EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('success', false, 'message', SQLERRM)::text;
END;
$function$;

ALTER FUNCTION csau.save_load_lc_compose_notes(text) OWNER TO postgres;


-- FUNCTION: csau.load_save_collection_details_by_job_number(text)

-- DROP FUNCTION IF EXISTS csau.load_save_collection_details_by_job_number(text);

CREATE OR REPLACE FUNCTION csau.load_save_collection_details_by_job_number_not_set_as_completed(
	application_details text)
    RETURNS text
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE PARALLEL UNSAFE
AS $BODY$
DECLARE 
  
  
   json_result_obj TEXT DEFAULT '';
   vr_job_number TEXT DEFAULT '';
   vr_collected_by TEXT DEFAULT '';
   vr_collected_by_id_type TEXT DEFAULT '';
   vr_collected_by_id_number TEXT DEFAULT '';
   vr_collected_by_phone_number TEXT DEFAULT '';
   vr_collection_issued_by_id TEXT DEFAULT '';
   vr_collection_notes TEXT DEFAULT '';
   vr_modified_by TEXT DEFAULT '';
   vr_modified_by_id TEXT DEFAULT '';
  
BEGIN

    vr_job_number:=application_details::json->>'job_number';
    vr_collected_by:=application_details::json->>'collected_by';
    vr_collected_by_id_type:=application_details::json->>'collected_by_id_type';
    vr_collected_by_id_number:=application_details::json->>'collected_by_id_number';
    vr_collected_by_phone_number:=application_details::json->>'collected_by_phone_number';
	vr_collection_notes:=application_details::json->>'collection_notes';
 	vr_modified_by:=application_details::json->>'modified_by';
    vr_modified_by_id:=application_details::json->>'modified_by_id';
	vr_collection_issued_by_id:=application_details::json->>'collection_issued_by_id';

          INSERT INTO csau.lc_comments_on_application(
            jn_id,
            job_number,
            officers_general_comments,
            officers_recommendation,
            officers_remarks,
            division,
            divisional_registry_unit,
            created_by,
            created_by_id,
            created_date,
            modified_by,
            modified_by_id,
            modified_date,
            year_created)
            VALUES (
            0,
            vr_job_number,
            'Offer Letter has been collected by ' || vr_collected_by ||' with ID '|| vr_collected_by_id_type || ' : ' || vr_collected_by_id_number ||' and Phone Number: ' || vr_collected_by_phone_number || ' on ' || CURRENT_DATE || '. ' || vr_collection_notes,
            '',
            'Pending',
            'CSAU',
            'CSAU Front Office',
            vr_modified_by,--'application_details_rec.fullname',
            vr_modified_by_id,--'application_details_rec.userid',
            CURRENT_DATE ,
            vr_modified_by,--'application_details_rec.fullname',
            vr_modified_by_id,--'application_details_rec.userid',
            CURRENT_DATE,
            EXTRACT(YEAR FROM CURRENT_DATE));

  
IF  json_result_obj IS NULL THEN
    
  json_result_obj = json_build_object('success',false,'msg','Error Loading Data');
ELSE
  json_result_obj = json_build_object('success',false,'msg','SUCCESS');
END IF;
   
  
  RETURN json_result_obj;
END;
$BODY$;

ALTER FUNCTION csau.load_save_collection_details_by_job_number_not_set_as_completed(text)
    OWNER TO postgres;


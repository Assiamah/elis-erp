-- Extends the RLC meeting load response with decision rows so the ERP can
-- display and filter Approved/Rejected history by date and status.

CREATE OR REPLACE FUNCTION csau.select_load_application_for_rlc_meeting(
    vr_region_id text
)
RETURNS text
LANGUAGE sql
COST 100
STABLE PARALLEL UNSAFE
AS $function$
WITH params AS (
    SELECT vr_region_id::integer AS region_id
),
ready_for_rlc_meeting_list AS (
    SELECT COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'job_number', p.job_number,
                'business_process_sub_name', p.business_process_sub_name,
                'case_number', p.case_number,
                'ar_name', p.ar_name,
                'nature_of_instrument', p.nature_of_instrument,
                'type_of_interest', p.type_of_interest,
                'parcel_description', p.parcel_description,
                'plot_number', p.plot_number,
                'glpin', p.glpin,
                'locality', p.locality,
                'plan_no', p.plan_no,
                'ltr_plan_no', p.ltr_plan_no,
                'extent', p.extent,
                'registry_mapref', p.registry_mapref,
                'grantors_name', csau.select_get_client_grantor(p.transaction_number::text)
            ) ORDER BY p.created_date DESC NULLS LAST, p.rlc_id DESC
        ),
        '[]'::jsonb
    ) AS result
    FROM csau.lc_rlc_meeting_list AS p
    CROSS JOIN params AS x
    WHERE p.case_status = 'Ready For Meeting'
      AND p.overseen_region_code = x.region_id
),
rlc_meeting_history_list AS (
    SELECT COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'job_number', p.job_number,
                'business_process_sub_name', p.business_process_sub_name,
                'case_number', p.case_number,
                'ar_name', p.ar_name,
                'nature_of_instrument', p.nature_of_instrument,
                'type_of_interest', p.type_of_interest,
                'parcel_description', p.parcel_description,
                'plot_number', p.plot_number,
                'glpin', p.glpin,
                'locality', p.locality,
                'plan_no', p.plan_no,
                'ltr_plan_no', p.ltr_plan_no,
                'extent', p.extent,
                'registry_mapref', p.registry_mapref,
                'grantors_name', p.grantors_name,
                'decision_date', to_char(p.decision_date, 'DD Mon YYYY HH12:MI AM'),
                'decision_date_key', to_char(p.decision_date, 'YYYY-MM-DD'),
                'decision_status', p.decision_status,
                'decision_note', p.decision_note,
                'decision_made_by', p.decision_made_by,
                'decision_made_by_id', p.decision_made_by_id
            ) ORDER BY p.decision_date DESC NULLS LAST, p.rlc_id DESC
        ),
        '[]'::jsonb
    ) AS result
    FROM csau.lc_rlc_meeting_list AS p
    CROSS JOIN params AS x
    WHERE p.overseen_region_code = x.region_id
      AND p.decision_status IN ('Approved', 'Rejected')
),
rlc_meeting_application_counts AS (
    SELECT
        COUNT(*) FILTER (WHERE p.decision_status = 'Approved') AS approved_count,
        COUNT(*) FILTER (WHERE p.decision_status = 'Rejected') AS rejected_count
    FROM csau.lc_rlc_meeting_list AS p
    CROSS JOIN params AS x
    WHERE p.overseen_region_code = x.region_id
)
SELECT jsonb_build_object(
    'success', true,
    'ready_for_rlc_meeting_list', ready.result,
    'rlc_meeting_history_list', history.result,
    'count_for_approved_rlc_meeting_application', counts.approved_count,
    'count_for_rejected_rlc_meeting_application', counts.rejected_count
)::text
FROM ready_for_rlc_meeting_list AS ready
CROSS JOIN rlc_meeting_history_list AS history
CROSS JOIN rlc_meeting_application_counts AS counts;
$function$;

ALTER FUNCTION csau.select_load_application_for_rlc_meeting(text)
    OWNER TO postgres;

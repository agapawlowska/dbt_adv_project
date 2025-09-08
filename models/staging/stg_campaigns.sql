WITH stg_campaigns AS (
    SELECT * FROM {{source('advproject', 'campaigns')}}
)

SELECT
    campaign_id,
    name as campaign_name,
    start_date as campaign_start_date,
    end_date as campaign_end_date,
    duration_days as campaign_duration_days,
    total_budget as campaign_total_budget
FROM stg_campaigns
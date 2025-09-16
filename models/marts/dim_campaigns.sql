{{ config(
    materialized='incremental',
    unique_key='campaign_id',
    incremental_strategy='merge'
)}}

WITH dim_campaigns AS (
    SELECT * FROM {{ref('stg_campaigns')}}
)

SELECT
    campaign_id,
    campaign_name,
    campaign_start_date,
    MONTH(campaign_start_date) AS start_month,
    QUARTER(campaign_start_date) AS start_quarter,
    campaign_end_date,
    campaign_duration_days,
    CASE
        WHEN campaign_duration_days BETWEEN 0 AND 35 THEN 'short' 
        WHEN campaign_duration_days BETWEEN 36 AND 70 THEN 'medium'
        ELSE 'long' 
    END AS duration_days_group,
    IFF(CURRENT_DATE() BETWEEN campaign_start_date AND campaign_end_date, 'Y', 'N') AS is_active,
    campaign_total_budget,
    CASE
        WHEN campaign_total_budget < 20000 THEN '>20k'
        WHEN campaign_total_budget < 40000 THEN '20-40k'
        WHEN campaign_total_budget < 60000 THEN '40-60k'
        WHEN campaign_total_budget < 80000 THEN '60-80k'
        WHEN campaign_total_budget < 100000 THEN '80-100k'
        ELSE '100k+'
    END AS budget_group,
    CURRENT_TIMESTAMP() AS updated_at
FROM dim_campaigns D


{% if is_incremental() %}
    WHERE campaign_id NOT IN (SELECT campaign_id FROM {{ this }})
{% endif %}
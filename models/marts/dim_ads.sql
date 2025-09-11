{{ config(
    materialized='incremental',
    unique_key='ad_id'
) }}

WITH dim_ads AS (
    SELECT * FROM {{ref('stg_ads')}}
)

SELECT
    ad_id,
    campaign_id,
    ad_platform,
    ad_type,
    target_gender,
    target_age_group,
    target_interests
FROM dim_ads

{% if is_incremental() %}
    WHERE ad_id NOT IN (SELECT ad_id FROM {{ this }})
{% endif %}
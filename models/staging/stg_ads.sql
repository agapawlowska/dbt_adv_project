WITH stg_ads AS (
    SELECT * FROM {{ source('advproject', 'ads') }}
)

SELECT 
    ad_id,
    campaign_id,
    ad_platform,
    ad_type,
    target_gender,
    target_age_group as campaign_target_group_age,
    target_interests
FROM stg_ads
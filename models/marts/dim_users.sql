{{ config(
    materialized='incremental',
    unique_key='user_id',
    incremental_strategy='merge'
)}}

WITH cte as (
    select stg.*, 
    count(user_id) over (partition by USER_ID order by user_id) as ct
    from {{ref('stg_users')}} stg
    order by user_id
)
-- remove duplicate user_ids

SELECT user_id,
       user_gender,
       user_age,
       user_age_group,
       user_country,
       user_location,
       user_interests, 
       CURRENT_TIMESTAMP() AS updated_at
FROM cte
WHERE cte.ct = 1
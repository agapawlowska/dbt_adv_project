WITH stg_users AS (
    SELECT * FROM {{source('advproject', 'users')}}
)

SELECT
    user_id,
    user_gender,
    user_age,
    age_group as user_age_group,
    country as user_country,
    location as user_location,
    interests as user_interests
FROM stg_users
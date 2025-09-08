WITH stg_events AS (
    SELECT * FROM {{source('advproject', 'ad_events')}}
)

SELECT
    event_id,
    ad_id,
    user_id,
    timestamp as event_timestamp,
    day_of_week as event_day_of_week,
    time_of_day as event_time_of_day,
    CASE
        WHEN day_of_week IN('Saturday', 'Sunday') THEN 'Y'
        ELSE 'N'
    END AS weekend_flag,
    event_type as ad_event_type
FROM stg_events
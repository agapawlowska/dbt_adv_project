{{ config(
    materialized='incremental',
    unique_key='EVENT_ID'
)}}

select * from {{ref('stg_ad_events')}}
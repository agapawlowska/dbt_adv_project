{% snapshot snapshot_campaigns %}

{{
    config(
        target_schema='snapshots',
        unique_key='campaign_id',
        strategy='timestamp',
        updated_at='updated_at',
        hard_deletes='invalidate'
    )
}}

SELECT * FROM {{ref('dim_campaigns')}}

{% endsnapshot %}
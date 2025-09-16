{% snapshot snapshot_users %}

{{
    config(
        target_schema='snapshots',
        unique_key='user_id',
        strategy='timestamp',
        updated_at='updated_at',
        hard_deletes='invalidate'
    )
}}

SELECT * FROM {{ref('dim_users')}}

{% endsnapshot %}
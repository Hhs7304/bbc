{{ config(materialized='table', schema='gold') }}

{% set pipeline_config = [
  {
    "table": ref('silver_bookings'), 
    "alias": "b", 
    "columns": ["b.booking_id", "b.listing_id", "b.booking_date", "b.total_amount", "b.booking_status", "b.created_at"]
  },
  {
    "table": ref('silver_listings'), 
    "alias": "l", 
    "join_on": "b.listing_id = l.listing_id",
    "columns": ["l.host_id", "l.property_type", "l.room_type", "l.city", "l.country", "l.accommodates", "l.bedrooms", "l.bathrooms", "l.price_per_night", "l.price_per_night_tag", "l.created_at as listing_created_at"]
  },
  {
    "table": ref('silver_hosts'), 
    "alias": "h", 
    "join_on": "l.host_id = h.host_id",
    "columns": ["h.host_name", "h.host_since", "h.is_superhost", "h.response_rate", "h.response_rate_quality", "h.created_at as host_created_at"]
  }
] %}

SELECT
  {% for segment in pipeline_config %}
    {% for col in segment.columns %}
      {{ col }}{% if not loop.last or not loop.parentloop.last %},{% endif %}
    {% endfor %}
  {% endfor %}
FROM 
  {% for segment in pipeline_config %}
    {% if loop.first %}
      {{ segment.table }} {{ segment.alias }}
    {% else %}
      LEFT JOIN {{ segment.table }} {{ segment.alias }} ON {{ segment.join_on }}
    {% endif %}
  {% endfor %}
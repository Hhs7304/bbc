{% macro multiply(col1, col2, scale=2) %}
    ROUND({{ col1 }} * {{ col2 }}, {{ scale }})
{% endmacro %}

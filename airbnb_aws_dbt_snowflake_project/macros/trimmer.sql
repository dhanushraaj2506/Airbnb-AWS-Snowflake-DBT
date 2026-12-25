{% macro trim_string(Column_name, node ) %}
    {{ col_name  | trim | upper }}
{% endmacro %}
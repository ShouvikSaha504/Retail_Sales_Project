{#
  clean_text : one rule for tidying text, reused in every Silver model.
  Removes spaces at both ends, and turns an empty value into NULL.
  Usage:  {{ clean_text('first_name') }}
#}
{% macro clean_text(column_name) -%}
    NULLIF(TRIM({{ column_name }}), '')
{%- endmacro %}

{#
  audit_columns : the columns every Silver model ends with.
  Usage:  {{ audit_columns() }}
#}
{% macro audit_columns() -%}
    _source_file          AS source_file,
    _loaded_at            AS loaded_at,
    CURRENT_TIMESTAMP()   AS dbt_built_at
{%- endmacro %}

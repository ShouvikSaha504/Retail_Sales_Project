{#
  generate_schema_name : decides WHICH SCHEMA each model is built in.

  By default dbt glues your personal schema in front, for example
  DBT_YOURNAME_CLEAN. This version uses the schema name exactly as written,
  so Silver goes to CLEAN and Gold goes to MART.
#}
{% macro generate_schema_name(custom_schema_name=none, node=none) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim | upper }}
    {%- endif -%}
{%- endmacro %}

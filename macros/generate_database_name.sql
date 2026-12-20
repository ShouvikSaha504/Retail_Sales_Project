{#
  generate_database_name : decides WHICH DATABASE each model is built in.

  dbt calls this macro for every model. A folder in dbt_project.yml says
  +database: silver or +database: gold, and this macro turns that short
  word into the real database name: RETAIL_SILVER or RETAIL_GOLD.
  A model with no +database goes to the connection's default database.
#}
{% macro generate_database_name(custom_database_name=none, node=none) -%}
    {%- if custom_database_name is none -%}
        {{ target.database }}
    {%- else -%}
        {{ (var('database_prefix') ~ '_' ~ custom_database_name) | upper }}
    {%- endif -%}
{%- endmacro %}

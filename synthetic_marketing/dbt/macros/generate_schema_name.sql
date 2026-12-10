{# dbt's default plus one branch: the `ci` target builds every model into ci_<PR number>. #}
{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}

    {%- if target.name == "ci" -%}

        {{ default_schema }}_{{ env_var('DBT_CI_SCHEMA_SUFFIX') }}

    {%- elif custom_schema_name is none -%}

        {{ default_schema }}

    {%- else -%}

        {{ default_schema }}_{{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}

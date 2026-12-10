{# Runs on main with --target prod: Orchestra takes production state from the last successful run on main. #}
{% macro drop_ci_schema() %}
    {% set schema = "ci_" ~ env_var("DBT_CI_SCHEMA_SUFFIX") %}
    {% do adapter.drop_schema(api.Relation.create(database=target.database, schema=schema)) %}
    {{ log("Dropped schema " ~ schema, info=true) }}
{% endmacro %}

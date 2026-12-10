{# Drops the PR's CI schema. Must be on main: the PR branch may already be deleted. #}
{% macro drop_ci_schema() %}
    {% set schema = generate_schema_name(none, none) | trim %}
    {% do adapter.drop_schema(api.Relation.create(database=target.database, schema=schema)) %}
    {{ log("Dropped schema " ~ schema, info=true) }}
{% endmacro %}

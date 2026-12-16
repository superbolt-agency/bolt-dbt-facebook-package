{%- macro get_facebook_missing_core_measures(stg_fields) -%}

{#- Action columns only exist once Meta has reported the action. The client models select these four by name, so before
    the first purchase they are returned as 0. Emits nothing for a column the staging table already has. -#}
{%- for field in ['link_clicks','add_to_cart','purchases','revenue'] if field not in stg_fields %}
    0::float as "{{ field }}",
{%- endfor -%}

{%- endmacro -%}

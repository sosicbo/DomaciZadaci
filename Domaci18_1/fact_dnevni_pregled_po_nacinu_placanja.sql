{{ config(materialized='incremental', 
   incremental_strategy='merge',
    unique_key=['datum_key', 'payment_type']) }}

SELECT
datum_key
, payment_type
, COUNT(*) AS broj_dostava
, ROUND(SUM(order_value),2) AS ukupna_vrednost
, ROUND(AVG(order_value),2) AS prosecna_vrednost
FROM {{ref('fact_dostave')}}
{% if is_incremental() %}
WHERE datum_key >=(SELECT max(datum_key) - INTERVAL 1 DAY FROM {{this}})
{% endif %}
GROUP BY datum_key, payment_type

{# -severity: warn  test dobija WARN a ne i PASS jer smo obrisali paymnet type 3 koje je pronasao -dbt nastavlja izvrsavanje, build je uspesan (zut).
- bez severity: warn isti test je FAIL, build je neuspesan, zaustavlja dalji tok(dok WARN samo upozorava).#}


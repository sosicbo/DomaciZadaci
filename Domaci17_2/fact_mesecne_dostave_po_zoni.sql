{{ config(materialized='incremental', unique_key=['mesec_key', 'zona_key']) }}

SELECT
DATE_FORMAT(datum_key, 'yyyy-MM') AS mesec_key
, pickup_zona_key AS zona_key
, COUNT(*) AS broj_dostava
, ROUND(SUM(delivery_distance),2) AS ukupna_udaljenost_km
, ROUND(AVG(delivery_distance),2) AS prosecna_udaljenost_km
FROM {{ref('fact_dostave')}}
{% if is_incremental() %}
WHERE DATE_FORMAT(datum_key, 'yyyy-MM') >= (SELECT max(mesec_key) FROM {{this}})
{% endif %}
GROUP BY DATE_FORMAT(datum_key, 'yyyy-MM'), pickup_zona_key 
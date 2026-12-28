
SELECT
{{ kategorija_trajanja('trajanje_min') }} AS kategorija_trajanja
, COUNT(*) AS broj_dostava
, ROUND(SUM(order_value),2) AS ukupna_vrednost
, ROUND(AVG(order_value),2) AS prosecna_vrednost
FROM {{ref('fact_dostave')}}
WHERE order_value>{{ var('minimalna_vrednost')}}
GROUP BY {{ kategorija_trajanja('trajanje_min') }}

{# vars menja vrednost samo za jedno pokretanje, tabela u bazi ima podatke za .1000, a sledeci dbt run bez vars ponovo koristi 500 iz dbt_project.yml#}

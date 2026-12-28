{{ config(materialized='view') }}

SELECT
payment_type
, COUNT(*) AS broj_dostava
, ROUND(SUM(order_value),2) AS ukupna_vrednost
, ROUND(AVG(order_value),2) AS prosecna_vrednost_dostave
, ROUND(100.00 * COUNT(*)/(SELECT COUNT(*) FROM {{ref('fact_dostave') }}),2)procenat_u_ukupnom_broju
FROM {{ref('fact_dostave')}}
GROUP BY payment_type


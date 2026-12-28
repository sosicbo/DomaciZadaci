{% set zone=['1','2','3']%}

SELECT
COALESCE(k.naziv, 'Nepoznato') AS naziv
, COUNT(*) AS broj_dostava
, ROUND(SUM(d.delivery_fee),2) AS ukupna_naknada,
{% for zona in zone %}
SUM(CASE WHEN d.pickup_zona_key='{{zona}}' THEN 1 ELSE 0 END) AS zona_{{zona}}{% if not loop.last %}, {% endif %}
{% endfor %}
FROM {{ ref('fact_dostave') }} d
LEFT JOIN {{ ref('dim_kurirska_sluzba') }} k ON k.sluzba_key=d.sluzba_key
GROUP BY COALESCE(k.naziv, 'Nepoznato')
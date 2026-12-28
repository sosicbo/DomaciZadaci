SELECT datum_key, payment_type, count(*) AS broj
FROM {{ref('fact_dnevni_pregled_po_nacinu_placanja')}}
GROUP BY datum_key, payment_type
HAVING COUNT(*)>1

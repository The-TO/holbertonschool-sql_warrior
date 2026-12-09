SELECT t.num_facture,
    SUM(m.prix_base * ty.coefficient) AS depenses
FROM mangas m 
JOIN table_location t ON m.num_manga = t.num_manga
JOIN types_location ty ON t.code_type = ty.code_type
GROUP BY t.num_facture
ORDER BY num_facture
SELECT c.code_client, c.prenom, c.nom, COUNT(*) AS nombre_de_location, ROUND(SUM(m.prix_base * ty.coefficient), 2) AS total_depenses
FROM table_location tl
JOIN factures f ON tl.num_facture = f.num_facture
JOIN clients c ON f.code_client = c.code_client
JOIN types_location ty ON tl.code_type = ty.code_type
JOIN mangas m ON tl.num_manga = m.num_manga
GROUP BY c.code_client, c.prenom, c.nom
ORDER BY total_depenses DESC
LIMIT 5;
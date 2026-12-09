SELECT f.num_facture, c.prenom, c.nom, m.titre, ty.libelle, tl.date_retour
FROM table_location tl
JOIN factures f ON tl.num_facture = f.num_facture
JOIN clients c ON f.code_client = c.code_client
JOIN types_location ty ON tl.code_type = ty.code_type
JOIN mangas m ON tl.num_manga = m.num_manga

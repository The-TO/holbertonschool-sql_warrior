SELECT m.titre, ma.prenom, ma.nom, ma.pays
FROM mangas m
JOIN mangakas ma ON m.code_mangaka = ma.code_mangaka
ORDER BY titre
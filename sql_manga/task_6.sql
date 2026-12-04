SELECT g.signification AS genre,
    COUNT(m.num_manga) AS nombre_de_manga_par_genre
FROM mangas m
JOIN genres_manga g ON g.code_genre = m.code_genre
GROUP BY g.code_genre, g.signification
ORDER BY nombre_de_manga_par_genre DESC, g.code_genre ASC
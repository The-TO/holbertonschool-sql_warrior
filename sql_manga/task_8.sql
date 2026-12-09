SELECT ville, COUNT(code_client) AS nombre_de_clients, sum(enfants) AS nombre_d_enfants
FROM clients
GROUP BY ville
ORDER BY ville
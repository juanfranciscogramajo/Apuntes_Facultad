SELECT a.especie, a.anios, a.calle, a.nro, l.nombreL
FROM Arbol a
INNER JOIN Localidad  l ON l.codigoPostal = a.codigoPostal
WHERE a.nroArbol IN(
    SELECT p.nroArbol
    FROM Poda p
    WHERE p.fecha>= '2022-01-01' AND p.fecha < '2023-01-01'
)
AND a.nroArbol NOT IN (
    SELECT p.nroArbol
    FROM Poda p
    WHERE p.fecha>= '2023-01-01' AND p.fecha < '2024-01-01'
)

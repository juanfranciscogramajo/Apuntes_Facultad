SELECT a.especie, a.anios, a.calle, a.nro, l.nombreL
FROM Arbol a
INNER JOIN Localidad  l ON l.codigoPostal = a.codigoPostal
WHERE NOT EXISTs (
    SELECT p.nroArbol
    FROM Poda p
    WHERE p.nroArbol = a.nroArbol
)

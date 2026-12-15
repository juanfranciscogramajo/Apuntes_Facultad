Socio           = (nroSocio, DNI, nombre, apellido, telefono, direccion)
Editorial       = (codEditorial, nombre, pais)
Libro           = (isbn, titulo, codEditorial(FK), anio, stockA)
Autor           = (codAutor, nombre, apellido, nacionalidad)
LibroAutor      = (isbn(FK), codAutor(FK))
Prestamo        = (nroPrestamo, nroSocio(FK), fecha)
DetallePrestamo = (nroPrestamo(FK), isbn(FK), dias)

SELECT *
FROM CLIENTE c
WHERE NOT EXISTS(
	SELECT *
	FROM Agencia a
	WHERE NOT EXISTS(
		SELEC *
		FROM Viaje v
		WHERE v.razon_social = a.razon AND v.dni = c.dni 
)
SELECT e.nombre, e.descripcion
FROM Equipo e
WHERE NOT EXISTS (
	SELECT *
	FROM TorneoPesca t
	WHERE NOT EXISTS(
		SELECT *
		FROM Inscripcion i
		WHERE i.codtorneo = t.codtorneo AND e.code = i.code)
)
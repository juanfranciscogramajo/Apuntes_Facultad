Operadores fundamentales
- **Selección (σ):** Filtra filas que cumplen una condición (equivale a `WHERE` en SQL).
- **Proyección (π):** Extrae columnas específicas y elimina filas duplicadas del resultado.
- **Unión (\(\cup \)):** Combina tuplas de dos relaciones compatibles sin duplicados.
- **Diferencia de conjuntos (-):** Devuelve las tuplas presentes en la primera relación pero no en la segunda.
- **Producto cartesiano (×):** Combina cada tupla de una relación con cada tupla de otra.
- **Renombrado (ρ):** Cambia el nombre de una relación o de sus atributos.
Operadores derivados y extensiones
- **Join (\(\Join \)):** Combina datos de dos tablas según una condición (theta join, equi join, natural join o outer join).
- **Intersección (\(\cap \)):** Obtiene las tuplas comunes a dos relaciones compatibles.
- **División (÷):** Encuentra tuplas de una relación que se relacionan con todas las de otra.
- **Agregación y agrupación:** Extensiones prácticas para funciones como `SUM`, `COUNT`, `AVG`, `MIN` y
- 
## 1-1)
π nombre, apellido, DNI, telefono, direccion(σ (DNI > 278342380)(Cliente))
1-2)
π nombre, apellido, DNI, telefono, direccion(σ (DNI > 26345920 ^ total <= 100000)(Cliente|x| Factura))
1-3) 
π nombre, apellido, DNI, telefono, direccion(Cliente |x| σ (fecha >= '01/01/2020' ^ fecha <= '31/12/2020')( Factura))
1-4)$$\pi_{\text{nombre, apellido, DNI, telefono, direccion}} \left( \text{Cliente} - \pi_{\text{idCliente, nombre, apellido, DNI, telefono, direccion}} \left( \text{Cliente} \bowtie \sigma_{\text{fecha} \ge \text{'01/01/2020'} \land \text{fecha} \le \text{'31/12/2020'}}(\text{Factura}) \right) \right)$$
1-5)
Compraron2020 <= π idCliente (σ fecha >= 01/01/2020 ^ fecha <= 31/12/2020(factura))
CompraronSin2020 <= π idCliente (σ fecha <= 01/01/2020 ^ fecha >= 31/12/2020(factura))
π nombre, apellido, DNI, telefono, direccion( Cliente |X| (ClienteSin2020 - Compraron2020))
1-6)
π nombreP, descripcion, precio, stock (Producto |x| (π idProducto (Producto) - π idProducto (Detalle)))
1-7)
productos <= π idCliente (σ nombreP = 'ProductoX'^fecha >= '01/01/2020' ^ fecha<= '31/12/2020'(Factura |X| Detalle |X| Producto))
clientes <= π idCliente (Cliente) - productos
πnombre, apellido, DNI, telefono, direccion (Cliente |X| Clientes)
1-8)
compraronA <= π idCliente (σ nombreP = 'Producto A'(Factura |X| Detalle |X| Producto))
compraronB <= π idCliente (σ nombreP = 'Producto B'(Factura |X| Detalle |X| Producto))
π nombre, apellido, DNI, telefono, direccion (Cliente |X| (compraronA - compraronB)) 
1-9)
π nroTicket, total, fecha, hora, DNI(σ nombreP = 'Producto C'(Factura |X| Detalle |X| Producto|x|Cliente))
1-10)
Producto<= Producto∪{(1000, “Producto Z”, “mi producto”, $10000, 1000)}
## 2-1)
π DNI, nombre, apellido, direccion, email, fecha_nacimiento(σ apellido = 'Garcia' ∨ fecha_nacimiento < '01/01/2005' ^ genero_musical = 'Rock and roll'(Integrante|X|Banda))
2-2)
escenarios2019 = πnroEscenario(σfecha >= '01/01/2019' ^ 'fecha<=31/12/2019'(Recital))
πnombre_escenario, ubicación, descripción (Escenario|X|(πnroEscenario(Escenario) - escenarios2019)
2-3)
πnombre_escenario, ubicación, descripción (σ(fecha >= '01/01/2020' ^ 'fecha<=31/12/2020')∨ genero_musical = 'Rock and roll'(Banda|X|Recital|X|Escenario))
2-4)
πnombreBanda, genero_musical, ano_creacion(σ cubierto=true^(fecha >= '01/01/2020' ^ 'fecha<=31/12/2020')(Banda|X|Recital|X|Escenario))
2-5)
π DNI, nombre, apellido, direccion, email(σ fecha_nacimiento >= '01/01/2000' ^fecha_nacimiento <= '31/12/2005' ^ genero_musical = 'Pop' ^ fecha >= '01/01/2020' ^ 'fecha<=31/12/2020' (Integrante|X|Banda|X|Recital)
2-6)
bandasCerati = πcodigoB (σnombre_escenario = 'Gustavo Cerati'(Escenario|X|Recital))
bandasGardel = πcodigoB (σnombre_escenario = 'Carlos Gardel'(Escenario|X|Recital))
π DNI, nombre, apellido, email(Integrante|X|(bandasCerati-bandasGardel))
2-7)
Banda <= σnombreBanda <> 'Ratones Paranoicos'(Banda)U π codigoB,nombreBanda,genero_musical,1983(σnombreBanda='Ratones Paranoicos'(Banda))
2-8) 
bandas2020 <= πcodigoB(σfecha >= '01/01/2020'^'fecha<=31/12/2020'(Recital))
bandas2019 <= πcodigoB(σfecha >= '01/01/2019'^'fecha<=31/12/2019'(Recital))
πnombreBanda,genero_musical,ano_creacion(Banda|X|(bandas2020∩bandas2019))
2-9)
πnombreBanda,fecha,hora,nombre_escenario,ubicacion(σ fecha ='14/12/2019'(Bandas|X|Recital|X|Escenario))
## 3-1)
Cliente <= Cliente-(σDni = 25326992(Cliente))
Viaje <= Viaje-(σDni = 25326992(Cliente))
3-2)
Locales <=πDNI(σcpOrigen=cpDestino(viaje))
NoLocales <=πDNI(σcpOrigen<>cpDestino(viaje))
πDNI, nombre, apellido, telefono, direccion(Cliente|X|(NoLocales-Locales))
3-3)
viajes <= πRAZON_SOCIAL,direccion,telef,e-mail(σDNI <> 22222222 ^ FECHA >= '01/01/2020' ^ FECHA <= '31/12/2020'(Viaje))
Agencia-viajes
3-4)
viajes2020 <= πrazon_social(σFECHA >= '01/01/2020' ^ FECHA <= '31/12/2020'(Viaje))
viajes2019 <= πrazon_social(σFECHA >= '01/01/2019' ^ FECHA <= '31/12/2019'(Viaje))
πRAZON_SOCIAL,direccion,telef,e-mail(Agencia|X|(viajes2019-viajes2020))
3-5)
Agencia <= Agencia U {(2000, 132 1231, 2231451234, casamarino@gmail.com)}
3-6)
lp <= πCODIGOPOSTAL(σnombreCiudad='La Plata'(Ciudad))
lincoln <= πCODIGOPOSTAL(σnombreCiudad='Lincoln'(Ciudad))
viajesLincoln<=πDNI(Viaje|X|lincoln)
viajesLp<=πDNI(Viaje|X|lp))
πDNI, nombre, apellido, teléfono, dirección(Cliente|X|(viajesLincoln-viajesLp))
3-7)
todo <= πdni, razon_social(Viaje) % σ razon_social(πRAZON_SOCIAL (Agencia))
πnombre,apellido,direccion,telefono(Cliente|X|todo)
3-8)
viajes2020 <= σ CODIGOPOSTAL (πcpDestino (σFECHA >= '01/01/2020' ^ FECHA <= '31/12/2020'(Viaje)))
πCODIGOPOSTAL, nombreCiudad, añoCreacion(Ciudad|X|(πCODIGOPOSTAL(Ciudad)-viajes2020))
3-9)
agencias2019<=πrazon_social(σFECHA >= '01/01/2019' ^ FECHA <= '31/12/2019'(Viaje))
( Agencia ⋈ A2019 ) ∪ σ dirección='General Pinto 1234' (Agencia)
3-10)
ClientesSin<=Cliente - σDNI=2789655(Cliente)
Cliente<= ClienteSin U πDNI, nombre, apellido, '221-4400345', dirección(σDNI=2789655(Cliente))
## 4-1)
πDNI, nombre apellido, email(σciudad='La Plata' ^ fecha >= '01/01/2019' ^ fecha <= '31/12/2019'(Integrante|X|Inscripcion|X|Torneo))
4-2)
equipos2019<=πcodigoE(σfecha >= '01/01/2019' ^ fecha <= '31/12/2019'(Inscripcion|X|TorneoPesca))
otro<=πcodigoE(σfecha < '01/01/2019' ^ fecha > '31/12/2019'(Inscripcion|X|TorneoPesca))
πnombreE, descripcionE(Equipo|X|(equipos2019-otro)
4-3)
lagunas2020 <= πnroLaguna(σfecha < '01/01/2020' ^ fecha > '31/12/2020'(TorneoPesca))
lagunas2019 <= πnroLaguna(σfecha < '01/01/2019' ^ fecha > '31/12/2019'(TorneoPesca))
πnombreL, ubicacion, extension, descripcion(Laguna|X|(lagunas2019-lagunas2020))
4-4)
torneos2019 <=πcodTorneo(σfecha >= '01/01/2020' ^ fecha <= '31/12/2020'^ nombreL = 'laguna x'(TorneoPesca|X|Laguna))
gan <=πcodigoE(σgano =  true(Inscripcion|X|torneos2019)) 
πnombreE, descripcionE(Equipo|X|gan)
4-5)
EquipoLaguna <=πcodigoE, nroLaguna(Inscripcion|X| TorneoPesca)
Lagunas<= nroLaguna(Laguna)
πnombreE, descripcionE(Equipos |X|(EquipoLaguna%Lagunas))
4-6)
Equipo<= Equipo - σcodigo=1000(Equipo))
Inscripcion<= Inscripcion - σcodigo=1000(Equipo))
Integrante<= Integrante - σcodigo=1000(Equipo))
4-7)
lagunas <= πnroLaguna(TorneoPesca)
nros<= πnroLaguna(Laguna)-Lagunas
πnombreL, ubicacion, extension, descripcion(Laguna |X|nros)
4-8)
equipos2019<= πcodigoE((σfecha < '01/01/2019' ^ fecha > '31/12/2019'(Inscripción|x|TorneoPesca))
equipos2020<= πcodigoE((σfecha < '01/01/2020' ^ fecha > '31/12/2020'(Inscripción|x|TorneoPesca))
πnombreE, descripcionE(Equipo |X|(equipos2019-equipos2020))
## 5-1)
lp <=  πcodigoCiudad(σnombre = 'La Plata')
clubLP <= Club|X| lp
est <= ρ (codigoEstadio, codigoClub, nombreEstadio, direccion) (Estadio)
π nombre, anioFundacion, nombreEstadio, direccion (clubesLP |X| est)
5-2)
riverPlate<= π dni(σnombre = 'River Plate'^hasta=null(Club|X|ClubJugador)
boca<= π dni(σnombre = 'Boca Juniors'(Club|X|ClubJugador)
π dni,nombre,apellido,edad,codigoCiudad (jugador |X| (riverPlate ∩ boca))
5-3)
marcelo<=π dni(nombre= 'Marcelo Gallardo' (Jugador))
clubes<=πcodigoClub(ClubJugador|X|marcelo)
ciudadC<=ρ(codigoCiudad,nombreCiudad)(Ciudad)
πnombre,anioFundacion,nombreCiudad(Club|X| clubes |X| ciudadC)
5-4)
junin <= π codigoCiudad (σ nombre = 'Junin'(Ciudad))
clubesJunin <=π codigoClubes (Club |X| junin)
jugadores <= π dni ( σ hasta = null (ClubJugador |X| clubesJunin))
π dni, nombre, apellido (σ edad <= 25 (Jugador |X| Jugadores))
5-5)
chivil <= π codigoCiudad (σ nombre = 'Chivilcoy' (Ciudad))
jugadores <= π dni (σ edad > 25 (Jugador |X| chivil))
clubes <= π codigoClub (σ hasta = null (Jugadores |X| ClubJugador))
π nombre (Club |X| clubes)
5-6)
clubes <=  π dni, codigoClub (ClubJugador) % π codigoClub (Club)
π nombre, apellido (Jugador |X| clubes)
5-7)
lp <= π codigoCiudad (σ nombre = 'La Plata'(Ciudad))
jugadores <= π dni (Jugador |X| lp)
clubes <= π codigoClub (ClubJugador |X| jugadores)
π nombre  (Club - (Club |X| clubes))
5-8)
clubR <= π codigoClub(σ nombre = 'Rosario Central'(Club))
jugadores<= π dni(ClubJugador |X| clubR)
π dni, nombre, apellido (Jugador |X| jugadores)\
5-9)
j <= π dni (σ dni = 24242424 (Jugador))
ClubJugador <= (ClubJugador - (ClubJugador |X| j))
Jugador <= (Jugador - (Jugador |X| j))
## 6-1)
π nombre,descripcion, fechaInicioP,fechaFinP(σ fechaFin <> null ^ fechafinP >= fechaFinEstimada)
6-2)
responsable <= ρ DNI (π DNIResponsable (Proyecto))
π nombre, apellido, telefono, direccion, fechaIngreso(Empleado |X| (π DNI(Empleado) - responsable))
6-3)
back <= ρ codEquipo(π equipoBackend (σ nombreP = 'Proyecto X'(Proyecto)))
front <= ρ codEquipo(π equipoFrontend (σ nombreP = 'Proyecto X'(Proyecto)))
empleBack <= π DNI (Empleado_Equipo |X| back)
empleFront <= π DNI (Empleado_Equipo |X| front)
π DNI, nombre, apellido, telefono, direccion (Empleado |X| (empleBack U empleFront))
6-4)
sinEmp <= π codEquipo (Equipo) - π codEquipo(Empleado_Equipo)
lid <= π DNI
equip <= σ descripcionTecnologias = 'Java'(Equipo |X| sinEmp)
lider <= ρ (DNILider, nombre, apellido, telefono, direccion, fechaIngreso) (Empleado)
π nombreE, DNILider, nombre, apellido, telefono, direccion, fechaIngreso (java |X| lider)
6-5)
emp <= σ DNI = 40568965 (Empleado)
Empleado <= Empleado - emp
Empleado <= Empleado U {(40568965, carlos, Memen, 221323, 213123124, 03/10/2023)}
6-6)
resp <= ρ DNI(π DNIResponsable(Proyecto))
lid <= ρ DNI(π DNILider(Equipo))
π DNI, nombre, apellido, telefono, direccion (Empleado |X| (resp - lid)) 
## 10.1)
a)
10.2)
a)
10.3)
a,d
10.4) a,d
10.5) b,c
PARCIAL 
![[Pasted image 20261130204007.png]]

tripleFelina <= πid_mascota(σnombrev = 'Triple Felina' ^ precio < 10000(Aplicacion_Vacuna))
πidMascota (Mascota |X| tripleFelina)

consultas2026 <= πid_mascota(σfecha >= '2026-01-01' ^ fecha < '2027-01-01'(Consulta))
πid_mascota, nombre, especie, raza, f_nac, dni_cliente(Mascota |X| (πid_mascota(Mascota) - consultas2026))

SELECT m.nombre, m.especie, m.raza, m.f_nac, m.dni_cliente
FROM Mascota m
INNER JOIN Aplicacion_Vacuna a ON a.id_mascota = m.id_mascota
WHERE a.nombreV = 'Triple Felina' AND a.precio < 10000

SELECT m.nombre, m.especie, m.raza, m.f_nac, m.dni_cliente
FROM Mascota m
WHERE m.id_mascota NOT IN (
    SELECT c.id_mascota
    FROM Consulta c 
    WHERE c.fecha >= '2026-01-01' AND c.fecha < '2027-01-01'
)

SELECT c.nombre, c.apellido, c.telefono, COUNT()  as cantidad_mascotas
FROM Cliente c
INNER JOIN Mascota m ON m.dni_cliente = c.dni
GROUP BY c.dni, c.nombre, c.apellido, c.telefono
HAVING COUNT() > 2
ORDER BY cantidad_mascotas DESC; 

SELECT m.nombre, m.especie, m.raza, m.f_nax, m.dni_cliente
FROM Mascota m
INNER JOIN Consulta c ON c.id_mascota = m.id_mascota
WHERE c.diagnostico = '%rabia%'
AND NOT EXISTS(
	SELECT *
	FROM Aplicacion_Vacuna a
	WHERE m.id_mascota = a.id_mascota AND nombreV = 'Antirrabica'
)

INSERT TO Mascota (id_mascota, nombre, especie, raza, f_nac, dni_cliente) VALUES (213123, Andy, perro, maltes, 2025-05-05, 47020512)
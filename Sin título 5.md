Persona = (DNI, Apellido, Nombre, Fecha_Nacimiento, Estado_Civil, Genero) 

Alumno = (DNI (fk), Legajo, Anio_Ingreso) 

Profesor = (DNI (fk), Matricula, Nro_Expediente) 

Titulo = (Cod_Titulo, Nombre, Descripcion) 

Titulo-Profesor = (Cod_Titulo (fk), DNI (fk), Fecha) 

Curso = (Cod_Curso, Nombre, Descripcion, Fecha_Creacion, Duracion) 

Alumno-Curso = (DNI (fk), Cod_Curso (fk), Anio, Desempenio, Calificacion) 

Profesor-Curso = (DNI (fk), Cod_Curso (fk), Fecha_Desde, Fecha_Hasta?)
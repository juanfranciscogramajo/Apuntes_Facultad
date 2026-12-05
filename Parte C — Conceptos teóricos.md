

## Parcial Primera Fecha 06/12/2025

1. En paginación por demanda, el Kernel es responsable de setear el valor del bit R en 1 cuando detecta el uso de una página.
    F
2. En la técnica de Frecuencia de Fallo de Páginas, es condición suficiente que todos los procesos tengan una tasa de fallos superior a la cota superior definida para indicar que el sistema se encuentra en Hiperpaginación (Thrashing). 
    V
3. La ventaja en la memoria virtual que es implementada con paginación por demanda es que las páginas de un proceso pueden estar tanto en RAM (memoria principal) o en el área de swap para que el proceso pueda acceder a su contenido.
    F
4. En el modelo del working set visto, la selección de una ventana Δ pequeña causará que (seleccione una opción):
    

- no se llegue a contener la localidad.X
    
- se mantengan páginas que no forman parte de la localidad.
    

6. La asignación de espacio indexada en un filesystem podrá causar fragmentación externa si se utilizan clusters de gran tamaño. F
    
7. En la técnica de buffer caché de System V, un header permanecerá ligado a una única hash durante toda su vida.
    F
8. En el diseño de la Entrada/Salida, el servicio de “Buffering” es brindado por el driver (controlador) de cada dispositivo.
    F
9. Un FileSystem es un componente de software que implementa archivos teniendo en cuenta las diferencias entre cada medio de almacenamiento donde el FileSystem podrá usarse.
    V
10. La técnica de reemplazo de páginas global resulta beneficiosa sobre la local, dado que permite aislar la tasa de fallo de páginas de cada proceso.
    F
11. Según la implementación de File System de System V, ejecutar el comando “mv archi.doc nue.doc” causará que el i-nodo del directorio donde se encuentra el archivo archi.doc sufra cambios en algunos de sus atributos.
    V

## Parcial Segunda Fecha 20/12/2025

1. En el diseño de la Entrada/Salida, la gestión de errores al utilizar los dispositivos es implementada por el subsistema de E/S del Kernel. V o F
    V
2. Un File System es un componente de software que implementa archivos de forma independiente al medio de almacenamiento donde el mismo será utilizado. V o F
    F
3. Teniendo en cuenta los estados del bit R y M (R, M), ¿cuál sería la página óptima para elegir como víctima? (Seleccione una opción)  
    [ ] (1,0) [X ] (0,0) [ ] (1,1) [ ] (0,1)
    
4. Seleccione una opción. En paginación por demanda, el [ X] Hardware [ ] Kernel es responsable de setear el valor del bit M en 1 cuando detecta la escritura en una dirección de la página.
    
5. En la técnica de Frecuencia de Fallo de Páginas (PFF), cuando un proceso supera el umbral superior definido, indica (seleccione):  
    [ ] Que hay Hiperpaginación [ ] Que al proceso le sobran marcos [X ] Que el proceso requiere más marcos
    
6. En la técnica de paginación por demanda, cuando un proceso requiere utilizar una página que se encuentra en el área de SWAP, solicita al Kernel que cargue la misma en un marco mediante el llamado a una SysCall. V o F
    F
7. En el modelo del working set visto, la selección de una ventana Δ pequeña causará que (seleccione una opción):  
    [X ] no se llegue a contener la localidad [ ] se mantengan páginas que no forman parte de la localidad
    
8. En la técnica de buffer caché de System V, cada header se relaciona a una hash queue según el número de bloque que contiene, excepto cuando el header se encuentra en la free list. V o F
    F
9. ¿Cuál/cuáles de las siguientes técnicas de asignación de espacio en un filesystem podrá(n) causar fragmentación interna si se utilizan clusters de gran tamaño como unidad de asignación? (Seleccione)  
    [ X] Enlazada [ ] Continua [ ] Indexada
    
10. Según la implementación de File System de System V, al crear un nuevo archivo dentro de un directorio se crea un nuevo i-nodo en la tabla de i-nodos. V o F
    V

## Parcial Flotante 07/02/2026 

1. En paginación por demanda, el Kernel es responsable de setear el valor del bit M en 1 cuando detecta la modificación de una página. V o F
    F
2. En la técnica de Frecuencia de Fallo de Páginas, es condición suficiente que todos los procesos tengan una tasa de fallos superior a la cota superior definida para indicar que el sistema se encuentra en Hiperpaginación (Thrashing). V o F
    V
3. La paginación por demanda es posible de implementarla por los desarrolladores del Kernel sin la necesidad de contar con apoyo del hardware. V o F
    F
4. En el modelo del working set visto, la selección de una ventana Δ grande causará que (seleccione una opción):
    

- no se llegue a contener la localidad.
    
- se mantengan páginas que no forman parte de la localidad.V
    

6. La asignación de espacio indexada en un filesystem podrá causar fragmentación externa si se utilizan clusters de gran tamaño. V o F
    F
7. En la técnica de buffer caché de System V, un header solo se encontrará en la free list si el mismo no cuenta con un bloque cargado. V o F
    F
8. En el diseño de la Entrada/Salida, el servicio de “Buffering” es brindado por el subsistema de E/S de forma independiente al dispositivo. V o F
    V
9. Un FileSystem es un componente de hardware que implementa archivos, brindando las operaciones necesarias para que el usuario las pueda utilizar (crear, agregar, borrar, etc.). V o F
    F
10. La técnica de reemplazo de páginas local es beneficiosa respecto a la global, dado que permite aislar la tasa de fallo de páginas real de cada proceso. V o F
    V
11. Según la implementación de File System de System V, ejecutar el comando “ln parcial.txt nuevo.doc” causará que el i-nodo del archivo parcial.txt y el del directorio donde se encuentra parcial.txt sufran cambios en algunos de sus atributos. V o F
    V

## Parcial Primera Fecha  | Redictado 2025 (Sin fecha)

Para cada pregunta (de la 1 a la 10), indique si la misma es Verdadera o Falsa y justifique brevemente su respuesta.

1. En paginación por demanda, el Kernel coloca un 1 en el bit R cuando alguna dirección de la página correspondiente a ese bit es modificada por el proceso.
    F
2. En la técnica de Frecuencia de Fallo de Páginas, si se detecta que la tasa de fallos de uno de los procesos en ejecución supera la cota superior, se dice que el sistema se encuentra en Hiperpaginación (Trashing).
    F
3. En la memoria virtual implementada con paginación por demanda, la utilización del área de swap permite que el proceso se pueda ejecutar tanto si la página requerida se encuentra cargada en la memoria principal como si está en dicha área de swap.
    F
4. Dado un sistema con paginación donde se utilizan tablas de páginas de 1 (un) nivel, y dados dos procesos P1 y P2, si el espacio de direcciones de P1 tiene un tamaño de 150Mb y el de P2 de 244Mb, entonces la tabla de páginas de P2 será de un tamaño mayor a la de P1.
    V
5. En paginación por demanda, cuando un proceso detecta que no cuenta en memoria principal con una página que necesita, utiliza una SysCall para solicitarle al Kernel que la suba.
    F
6. En un sistema con paginación por demanda, donde además el hardware utiliza TLB, si se produce un TLB Miss al intentar resolver una dirección de memoria, entonces también se producirá un Page Fault.
    F
7. En el diseño de la Entrada/Salida en un kernel se busca lograr una forma uniforme de poder utilizar los diferentes dispositivos de hardware.
    V
8. Un FileSystem es un componente de hardware que permite el uso de los dispositivos de almacenamiento para implementar archivos sobre ellos.
    F
9. En la implementación de Filesystems, la utilización de clusters de gran tamaño podría causar una mayor fragmentación interna.
    V
10. Según la implementación de Filesystem de SystemV vista en clase, cuando se modifica el contenido de un archivo A1, también se modificará la entrada del directorio donde se encuentra dicho archivo A1.
    F

** En la técnica de Buffer cache de SystemV vista en clase, y asumiendo que la función de hash es “mod 5”, se sabe que el primer header en la free list contiene el bloque 33 y que un proceso requiere el bloque 45, que no se encuentra en buffer cache. Entonces, al cargar el bloque 45 en buffer cache, el único cambio que se producirá en el header que contenía el bloque 33 (que es el que se utilizará para colocar el 45) es el de los 2 punteros a la free list, ya que dejará de estar libre.

## Parcial Segunda Fecha 18/07/2025

1. En paginación por demanda, el Kernel es responsable de setear el valor del bit M en 1 o en 0 según detecta la modificación de una página o la resguarda en el área de swap.
    F
2. En la técnica de Frecuencia de Fallo de Páginas, es condición suficiente que todos los procesos tengan una tasa de fallos superior a la cota superior definida para indicar que el sistema se encuentra en Hiperpaginación (Thrashing).
    V
3. En la memoria virtual implementada con paginación por demanda, la utilización del área de swap permite que el proceso se pueda ejecutar tanto si la página requerida se encuentra cargada en la memoria principal como si está en dicha área de swap.
    F
4. Dado un sistema con paginación donde se utilizan tablas de páginas de 1 (un) nivel, el tamaño de la tabla de páginas de cada proceso será proporcional al tamaño del espacio de direcciones lógico que el proceso requiera para su ejecución.
    V
5. En paginación por demanda, cada proceso es responsable de validar en su tabla de páginas si la página que necesita se encuentra cargada, o no, en memoria principal.
    F
6. En un sistema con paginación por demanda, donde además el hardware utiliza TLB, que ocurra un TLB Miss no implica que también ocurrirá un Page Fault.
    V
7. En el diseño de la Entrada/Salida, el servicio de “Caching” es brindado por el driver (controlador) de cada dispositivo.
    F
8. Un FileSystem es un componente de software que implementa archivos teniendo en cuenta las diferencias entre cada medio de almacenamiento donde el FileSystem podrá usarse.
    V
9. En la implementación de Filesystems, la utilización de clusters de gran tamaño podría causar una mayor fragmentación externa.
    F
10. Según la implementación de Filesystem de SystemV vista en clase, cuando se modifica el nombre de un archivo A1, también se modificará el i-nodo del directorio donde se encuentra dicho archivo A1.
    V

**
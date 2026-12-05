1. A y B provocan fallos y el c y d fallan por direcciones invalidas.
2. Rep equit= -
   P1 = 10, P2 = 10, P3 = 10, P4 = 10
   Rep prop =
   P1 = 15x40/ 63 = 10
   P2 y P3 = 20x40 / 63 = 13
   P4 = 8x40 / 63 = 5
3. **FIFO (_First In, First Out_):** El peor en rendimiento; al sacar simplemente la página más antigua, puede desalojar una página que se usa constantemente y provocar fallos inmediatos.
    
- **Segunda Chance:** Mejora a FIFO al evitar sacar páginas que fueron referenciadas hace poco.
    
- **LRU (_Least Recently Used_):** Es la mejor aproximación práctica porque saca la página que lleva más tiempo sin usarse, aprovechando la localidad temporal.
    
- **OPT (Óptimo):** Garantiza la menor tasa posible de fallos de página (es el límite teórico ideal), aunque es imposible de implementar en la práctica.
- c) el kernel lo detecta por el bit de modificacion. El kernel si el bit m=0 pisa directamente, si es 1 realiza una op extra de E/S, carga la pag en marco reservado.
1. 1, 2, 15, 4, 6, 2, 1, 5, 6, 10, 4, 6, 7, 9, 1, 6, 12, 11, 12, 2, 3, 1, 8, 1, 13, 14, 15, 3, 8
   
segunda chance

|     | 1   | 2   | 15  | 4   | 6   | 2   | 1   | 5   | 6   | 10  | 4   | 6   | 7   | 9   | 1   | 6   | 12  | 11  | 12  | 2   | 3   | 1   | 8   | 1   | 13  | 14  | 15  | 3   | 8   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 1   | 1   | 1   | 1*  | 1   | 1   | 1   | 4   | 4   | 4   | 4   | 4   | 4   | 12  | 12  | 12* | 12* | 12* | 12* | 12  | 12  | 12  | 12  | 15  | 15  | 15  |
| f2  |     | 2   | 2   | 2   | 2   | 2*  | 2*  | 2   | 2   | 2   | 2   | 2   | 7   | 7   | 7   | 7   | 7   | 11  | 11  | 11  | 11  | 11  | 8   | 8   | 8   | 8   | 8   | 3   | 3   |
| f3  |     |     | 15  | 15  | 15  | 15  | 15  | 5   | 5   | 5   | 5   | 5   | 5   | 9   | 9   | 9   | 9   | 9   | 9   | 2   | 2   | 2   | 2   | 2   | 13  | 13  | 13  | 13  | 8   |
| f4  |     |     |     | 4   | 4   | 4   | 4   | 4   | 4   | 10  | 10  | 10  | 10  | 10  | 1   | 1   | 1   | 1   | 1   | 1   | 3   | 3   | 3   | 3   | 3   | 14  | 14  | 14  | 14  |
| f5  |     |     |     |     | 6   | 6   | 6   | 6   | 6*  | 6*  | 6   | 6*  | 6*  | 6*  | 6*  | 6*  | 6   | 6   | 6   | 6   | 6   | 1   | 1   | 1*  | 1*  | 1*  | 1   | 1   | 1   |
|     | X   | X   | X   | X   | X   |     |     | X   |     | X   | X   |     | X   | X   | X   |     | X   | X   |     | X   | X   | X   | X   |     | X   | X   | X   | X   | X   |
2,2 seg
FIFO

|     | 1   | 2   | 15  | 4   | 6   | 2   | 1   | 5   | 6   | 10  | 4   | 6   | 7   | 9   | 1   | 6   | 12  | 11  | 12  | 2   | 3   | 1   | 8   | 1   | 13  | 14  | 15  | 3   | 8   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 5   | 5   | 5   | 5   | 5   | 5   | 5   | 5   | 6   | 6   | 6   | 6   | 6   | 6   | 1   | 1   | 1   | 1   | 1   | 1   | 3   | 3   |
| f2  |     | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 10  | 10  | 10  | 10  | 10  | 10  | 10  | 12  | 12  | 12  | 12  | 12  | 12  | 8   | 8   | 8   | 8   | 8   | 8   | 8   |
| f3  |     |     | 15  | 15  | 15  | 15  | 15  | 15  | 15  | 15  | 15  | 15  | 7   | 7   | 7   | 7   | 7   | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 13  | 13  | 13  | 13  | 13  |
| f4  |     |     |     | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 9   | 9   | 9   | 9   | 9   | 9   | 2   | 2   | 2   | 2   | 2   | 2   | 14  | 14  | 14  | 14  |
| f5  |     |     |     |     | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 1   | 1   | 1   | 1   | 1   | 1   | 3   | 3   | 3   | 3   | 3   | 3   | 15  | 15  | 15  |
|     | X   | X   | X   | X   | X   |     |     | X   |     | X   |     |     | X   | X   | X   | X   | X   | X   |     | X   | X   | X   | X   |     | X   | X   | X   | X   |     |
2,1 seg
LRU

| **Marco / Pág.** | **1** | **2**  | **15** | **4**  | **6** | **2** | **1** | **5** | **6** | **10** | **4**  | **6**  | **7** | **9** | **1** |
| ---------------- | ----- | ------ | ------ | ------ | ----- | ----- | ----- | ----- | ----- | ------ | ------ | ------ | ----- | ----- | ----- |
| **F1**           | 1     | 1      | 1      | 1      | 1     | 1     | 1     | 1     | 1     | 1      | 1      | 1      | 7     | 7     | 7     |
| **F2**           |       | 2      | 2      | 2      | 2     | 2     | 2     | 2     | 2     | 2      | 4      | 4      | 4     | 4     | 4     |
| **F3**           |       |        | 15     | 15     | 15    | 15    | 15    | 5     | 5     | 5      | 5      | 5      | 5     | 9     | 9     |
| **F4**           |       |        |        | 4      | 4     | 4     | 4     | 4     | 4     | 10     | 10     | 10     | 10    | 10    | 1     |
| **F5**           |       |        |        |        | 6     | 6     | 6     | 6     | 6     | 6      | 6      | 6      | 6     | 6     | 6     |
| **PF?**          | **X** | **X**  | **X**  | **X**  | **X** |       |       | **X** |       | **X**  | **X**  |        | **X** | **X** | **X** |
| **Marco / Pág.** | **6** | **12** | **11** | **12** | **2** | **3** | **1** | **8** | **1** | **13** | **14** | **15** | **3** | **8** |       |
| **F1**           | 7     | 7      | 11     | 11     | 11    | 11    | 11    | 8     | 8     | 8      | 8      | 8      | 3     | 3     |       |
| **F2**           | 4     | 12     | 12     | 12     | 12    | 12    | 12    | 12    | 12    | 13     | 13     | 13     | 13    | 13    |       |
| **F3**           | 9     | 9      | 9      | 9      | 2     | 2     | 2     | 2     | 2     | 2      | 14     | 14     | 14    | 14    |       |
| **F4**           | 1     | 1      | 1      | 1      | 1     | 3     | 3     | 3     | 3     | 3      | 3      | 15     | 15    | 15    |       |
| **F5**           | 6     | 6      | 6      | 6      | 6     | 6     | 1     | 1     | 1     | 1      | 1      | 1      | 1     | 8     |       |
| **PF?**          |       | **X**  | **X**  |        | **X** | **X** | **X** | **X** |       | **X**  | **X**  | **X**  | **X** | **X** |       |
2,2 seg
Optimo

|     | 1   | 2   | 15  | 4   | 6   | 2   | 1   | 5   | 6   | 10  | 4   | 6   | 7   | 9   | 1   | 6   | 12  | 11  | 12  | 2   | 3   | 1   | 8   | 1   | 13  | 14  | 15  | 3   | 8   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 13  | 14  | 15  | 15  | 15  |
| f2  |     | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 2   | 3   | 3   | 3   | 3   | 3   | 3   | 3   | 3   | 3   |
| f3  |     |     | 15  | 15  | 15  | 15  | 15  | 5   | 5   | 10  | 10  | 10  | 7   | 9   | 9   | 9   | 12  | 12  | 12  | 12  | 12  | 12  | 8   | 8   | 8   | 8   | 8   | 8   | 8   |
| f4  |     |     |     | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 11  | 11  |
| f5  |     |     |     |     | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   | 6   |
|     | X   | X   | X   | X   | X   |     |     | X   |     | X   |     |     | X   | X   |     |     | X   | X   |     |     | X   |     | X   |     | X   | X   | X   |     |     |
1,6 seg


5. A: 1, 3, 1,| 2, 4, 1,| 5, 1, 4,| 7, 9, 4 
   B: 2, 4,| 6, 2, 4,| 1, 8,| 3, 1, 8 
   C: 1, 2,| 4, 8|, 6, 1, 4, 1|
LRU

|     | B2  | B4  | A1  | A3  | A1  | C1  | C2  | B6  | B2  | B4  | A2  | A4  | A1  | C4  | C8  | B1  | B8  | C6  | C1  | C4  | C1  | A5  | A1  | A4  | B3  | B1  | B8  | C   | A7  | A9  | A4  | B   | A   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B1  | B1  | B1  | B1  | B1  | B1  | B1  | B1  | A4  | A4  | A4  | A4  | A4  | A4  | A4  | A4  | A4  |     |
| f2  |     | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B8  | B8  | B8  | B8  | B8  | B8  | B8  | B8  | B3  | B3  | B3  | B3  | B3  | B3  | B3  |     |     |
| f3  |     |     | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A4  | A4  | A4  | A4  | A4  | A4  | A4  | C1  | C1  | C1  | C1  | C1  | C1  | C1  | C1  | C1  |     | A7  | A7  | A7  | A7  |     |
| f4  |     |     |     | A3  | A3  | A3  | A3  | A3  | A3  | A3  | A2  | A2  | A2  | A2  | A2  | A2  | A2  | C6  | C6  | C6  | C6  | C6  | C6  | C6  | C6  | B1  | B1  | B1  | B1  | B1  | B1  |     |     |
| f5  |     |     |     |     |     | C1  | C1  | C1  | C1  | C1  | C1  | C1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A5  | A5  | A5  | A5  | A5  | A5  | A5  | A5  | A9  | A9  | A9  |     |
| f6  |     |     |     |     |     |     | C2  | C2  | C2  | C2  | C2  | C2  | C2  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | C4  | B8  | B8  | B8  | B8  | B8  |     |     |
| f7  |     |     |     |     |     |     |     | B6  | B6  | B6  | B6  | B6  | B6  | B6  | C8  | C8  | C8  | C8  | C8  | C8  | C8  | C8  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  | A1  |     |
| PF  | X   | X   | X   | X   |     | X   | X   | X   |     |     | X   | X   | X   | X   | X   | X   | X   | X   | X   |     |     | X   | X   | X   | X   | X   | X   |     | X   | X   |     |     |     |
24

Segunda chance

|     | B2  | B4  | A1  | A3  | A1  | C1  | C2  | B6  | B2  | B4  | A2  | A4  | A1  | C4  | C8  | B1  | B8  | C6  | C1  | C4  | C1   | A5  | A1  | A4  | B3  | B1  | B8  | C   | A7  | A9  | A4  | B   | A   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2  | B2* | B2* | B2  | B2  | B2  | B2  | B2  | B1  | B1> | B1  | B1  | B1  | B1   | B1  | B1  | A4> | A4  | A4  | A4  | A4  | A4  | A4  | A4> |     |     |
| f2  |     | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4  | B4* | B4  | B4  | B4  | B4  | B4  | B4  | B8  | B8> | B8  | B8  | B8   | B8  | B8  | B8  | B3> | B3  | B3  | B3  | B3  | B3  | B3  |     |     |
| f3  |     |     | A1  | A1  | A1* | A1* | A1* | A1* | A1* | A1* | A1  | A1  | A1* | A1* | A1* | A1* | A1* | A1* | A1  | A1  | A1   | A1  | A1* | A1* | A1* | A1  | A1  | A1  | A1  | A1  | A1  |     |     |
| f4  |     |     |     | A3  | A3  | A3  | A3  | A3  | A3  | A3  | A2  | A2  | A2  | A2  | A2  | A2  | A2  | C6> | C6  | C6  | C6   | C6  | C6  | C6  | C6  | B1> | B1  | B1  | B1  | B1  | B1  |     |     |
| f5  |     |     |     |     |     | C1  | C1  | C1  | C1  | C1  | C1  | A4  | A4> | A4> | A4  | A4  | A4  | A4  | C1> | C1> | C1*> | C1* | C1* | C1* | C1* | C1* | C1  |     | A7  | A7  | A7  |     |     |
| f6  |     |     |     |     |     |     | C2  | C2  | C2  | C2  | C2  | C2  | C2  | C4  | C4> | C4  | C4  | C4  | C4  | C4* | C4*  | C4  | C4  | C4  | C4  | C4  | B8> | B8> | B8> | B8  | B8  |     |     |
| f7  |     |     |     |     |     |     |     | B6  | B6  | B6  | B6  | B6  | B6  | B6  | C8  | C8> | C8  | C8  | C8  | C8  | C8   | A5> | A5> | A5  | A5  | A5  | A5  | A5  | A5  | A9> | A9  |     |     |
| PF  | X   | X   | X   | X   |     | X   | X   | X   |     |     | X   | X   |     | X   | X   | X   | X   | X   | X   |     |      | X   |     | X   | X   | X   | X   |     | X   | X   |     |     |     |
22

b)
A
LRU

|     | 1   | 3   | 1   | 2   | 4   | 1   | 5   | 1   | 4   | 7   | 9   | 4   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 1   | 9   | 9   |
| f2  |     | 3   | 3   | 3   | 4   | 4   | 4   | 4   | 4   | 4   | 4   | 4   |
| f3  |     |     |     | 2   | 2   | 2   | 5   | 5   | 5   | 7   | 7   | 7   |
| PF  | X   | X   |     | X   | X   |     | X   |     |     | X   | X   |     |
7
Scond chance

|     | 1   | 3   | 1   | 2   | 4   | 1   | 5   | 1   | 4   | 7   | 9   | 4   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1*  | 1*  | 1   | 1*  | 1*  | 1*  | 1*  | 1   | 9   | 9   |
| f2  |     | 3   | 3   | 3   | 4   | 4   | 4   | 4   | 4*  | 4   | 4   | 4*  |
| f3  |     |     |     | 2   | 2   | 2   | 5   | 5   | 5   | 7   | 7   | 7   |
| PF  | X   | X   |     | X   | X   |     | X   |     |     | X   | X   |     |
7

B

|     | 2   | 4   | 6   | 2   | 4   | 1   | 8   | 3   | 1   | 8   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 2   | 4   | 2   | 2   | 2   | 2   | 8   | 8   | 8   | 8   |
| f2  |     | 2   | 4   | 4   | 4   | 4   | 4   | 3   | 3   | 3   |
| f3  |     |     | 6   | 6   | 6   | 1   | 1   | 1   | 1   | 1   |
| PF  | X   | X   | X   |     |     | X   | X   | X   |     |     |
6

|     | 2   | 4   | 6   | 2   | 4   | 1   | 8   | 3   | 1   | 8   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 2   | 4   | 2   | 2*  | 2*  | 2   | 8>  | 8   | 8   | 8*  |
| f2  |     | 2   | 4   | 4   | 4*  | 4   | 4   | 3>  | 3>  | 3>  |
| f3  |     |     | 6   | 6   | 6   | 1>  | 1   | 1   | 1*  | 1*  |
| PF  | X   | X   | X   |     |     | X   | X   | X   |     |     |
6
C

|     | 1   | 2   | 4   | 8   | 6   | 1   | 4   | 1   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 8   | 8   | 8   | 4   | 4   |
| f2  |     | 2   | 2   | 2   | 6   | 6   | 6   | 6   |
| f3  |     |     | 4   | 4   | 4   | 1   | 1   | 1   |
| PF  | X   | X   | X   | X   | X   | X   | X   |     |
7

|     | 1   | 2   | 4   | 8   | 6   | 1   | 4   | 1   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f1  | 1   | 1   | 1   | 8>  | 8   | 8   | 4>  | 4   |
| f2  |     | 2   | 2   | 2   | 6>  | 6   | 6   | 6   |
| f3  |     |     | 4   | 4   | 4   | 1>  | 1   | 1*  |
| PF  | X   | X   | X   | X   | X   | X   | X   |     |
7
12. 

![[Pasted image 20261116003129.png]]

13 
    - **_Seek Time_ (Tiempo de posicionamiento):** Es el tiempo que tarda el brazo mecánico en desplazar las cabezas de lectura/escritura hasta ubicarlas sobre el cilindro (pista) donde se encuentra el dato buscado.
    - **_Latency Time_ (Latencia rotacional):** Es el tiempo que transcurre desde que la cabeza ya está posicionada sobre la pista correcta hasta que el plato gira y el sector deseado pasa exactamente por debajo de ella. _(Si no se conoce el valor exacto, se estima como el tiempo que tarda el disco en dar **media vuelta**)_.
    - **_Transfer Time_ (Tiempo de transferencia):** Es el tiempo efectivo que demora leer o escribir los bytes del sector (o bloque) y transferirlos entre el disco y la memoria principal.
14
a) Capacidad = Cantidad de caras X Cilindros (pistas) X Sectores por pista X Tamaño del sector 2x1100x300x512 = 3.717.120.000 bytes
b)
![[Pasted image 20261116012206.png]]
3x 1024 x 1024 = 3.145.728 / 512 = 6144
15)
A) 1020 cilindros, 16 cabezas, 63 sectores, cant tota sectores = 16x1020x63 = 1028160
![[Pasted image 20261116013614.png]]
i. (3, 2, 1) A = ((3x16+2)x63+(1-1)) = 3150
ii. (0, 0, 1) A = ((0x16+0)x63+(1-1)) = 0
iii. (1019, 15, 63) A = ((1019x16+15)x63+(63-1)) = 1028159
iv. (500, 8, 44)A = ((500x16+8)x63+(44-1)) = 504547
B) 
i. 1 =  
c = 1 DIV (16x63) = 0
h = (1 mod(16x63))/63 = 0
s = (1 mod (16x63)) mod 63 + 1 = 2 
ii. 100 
c = 100 div (16x63) = 0
H = (100 mod (16x63))/63 = 1
S = (100 mod (16x63)) mod 63+ 1 = 38
iii. 14890 
C = 14890 div (16x63) = 14
H = (14890 mod (16x63))/63 = 12
S = (14890 mod (16x63)) mod 63 + 1 = 23
iv. 45687
C = 45687 DIV (16x63) = 45
H =(45687 MOD (16x63)) / 63 = 5 
S = (45687 MOD (16x63)) mod 63 + 1 = 13
## 26)
a-i)  sector = 512 bytes, referenciare = 32 bits, 32/8 = 4 bytes, 512/4 = 128
a-ii) 
directos + indirectos simples + indirectos dobles = cantidad de sectores 
10 + 128 + 2*(128^2) = 32906 sectores
cantidad tamanio todos los sectores = 32906x512 = 16847872 BYTES si quiero Mib /1024/1024
a-iii) 
A = 55 KiB * 1024 = 56320 / 512 = 110 sectores
10 directos 1 indice indirecto simple 2 indirecto doble
110 - 10 directos = 100
100 - 128 = 1 indice indirecto simple
110 + 1 indice indirecto simple = <font color="#7030a0">111 sectores </font>
B = 12 KiB * 1024 = 12288 / 512 = 24 sectores
24 - 10 = 14 
14 - 128 = 114
<font color="#7030a0">25 sectores </font>= 25 * 512 = 12800 bytes ocupa total
C = 1075 KiB * 1024 = 1100800 / 512 = 2150 sectores
2150 - 10 = 2140 10 bloques
2140 - 128 = 2012 1 indice indirecto simple
2012/128 = 16 indices indirectos doble + 1 simple
2150 sectores + 18 sectores = <font color="#7030a0">2168</font> <font color="#7030a0">sectores</font> x 512 = 1.110.016 bytes
a-iv) 
A = 111 x 0,5 = 55,5 KiB - 55 KiB = 0,5 KiB desperdicio
B = 25 x 0,5 = 12,5 - 12 = 0,5 KiB
C = 2168 x 0,5 = 1084 - 1075 = 9 KiB 
b-i) 
2 x 1024 = 2048 bytes
32 / 8 = 4 bytes
2048 / 4 = 512 direcciones x cluster
b-ii) 
10 + 512 + 2(512^2) = 524810
524810 * 512 = 268.702.720 bytes 
b-iii)
A = 55KiB * 1024 = 56320 bytes, 56320/ 2048 = 27,5 ~ 28
28 - 10 = 18 
18 - 512 = 1 indice indirecto simple 
28 + 1 = 29 clusters
B = 12 KiB * 1024 = 12888 bytes, 12888 / 2048 = 6 
6 - 10 =  -4 ocupa 6 clusters
C = 1075 * 1024 = 1100800 / 2048 537,5 ~ 538
538 - 10 = 528 
528 - 512 = 16 1 indice indirecto simple
16/ 512 = 0,03 sectores ~  1 indice indirecto doble 
541 clusters
b-iv) 
A= 29 x 2 = 56kiB - 55 KiB = 1 KiB
B = 6 x 2 = 12 Kib - 12 KiB = 0 
c = 541 x 2 = 1082KiB - 1075 KiB = 7 KiB
## 27 
Sectores: 
7200 RPM = 60000 ms / 7200 = 8,3 1 vuelta, media = 4,16
146 MiB seg = 153.092.096 Bytes en 1000 ms 
(512 Bytes x 1000) / 153.092.096 = 0,003 ms x sector
A = (0,003 + 4,16 + 10,5) x 111 = 1627,63 ms 
B = (0,003 + 4,16 + 10,5) x 25 = 366,5 ms
C = (0,003 + 4,16 + 10,5) x 2168 = 31789,38 ms 
Clusters: 
(2048 x 1000) / 153.092.096 = 0,013377568
A = (0,013377568 + 4,16 + 10,5) x 111 = 1628,744
B = (0,013377568 + 4,16 + 10,5) x 25 = 366,834
C = (0,013377568 + 4,16 + 10,5) x 2168 = 31811,88257
## 28
nro bloque = ((nro de inodo -1)/nro. de inodos por bloque) + bloque de comienzo de la lista de inodos. 
Desplazamiento del inodo en el bloque = ((nro de inodo - 1) módulo (número de inodos por bloque)) * medida de inodo del disco.
a) 
nro bloque = ((8-1)/8)+2 = 2
nro bloque = ((9-1)/8)+2 = 3
## 29
a) el kernel encuentra el bloque 45, esta BUSY, el P1 se bloquea hasta que se libere el buffer, cuando se livera despierta n procesos en espera y repite busqueda, No E/S
b)El kernel lo busca no lo encuenta en la free list, selecciona el primer bloque libre el 9, esta en DW, lo pasa a W y lo mismo con el 152, pasa al 102 y lo toma para P1, saca el header 102, pone el 113 en la hash queue 3. Cuando terminan W 9 y 152 vuelven al comienzo freelist
C) El proceso lo busca en la queue 2,  lo encuentra en la freelist. lo marca como busy y se lo da a P1. Se reacomoda la Freelist
D) el Kernel busca y encuentra en queue 4, esta marcado como DW Lo marca como busy y reacomoda la freeList

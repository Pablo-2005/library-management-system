-- Bases de Datos
-- Grupo 02
-- Fecha de entrega: 25 DE MARZO DE 2026
-- Alumnos:
-- Hernández Martínez Pamela Itzel
-- Lopez Uribe Israel Kevin
-- Pablo Hernández Luis 
-- Velazco Cancino Juan Antonio
-- Tema 6.3. DQL
-- Ejercicio 11 DQL
-- Generacion del DQL de Préstamo de Libros


-- Pr�stamo de Libros

CREATE TABLE libro(
codLibro CHAR(4)PRIMARY KEY, 
isbn CHAR(10) NOT NULL,
titulo  VARCHAR2(20) NOT NULL,
numPag NUMBER(4),
editorial VARCHAR2(20) NOT NULL,
CONSTRAINT AkIsbn UNIQUE(isbn)
);

CREATE TABLE autor(
codAutor CHAR(4) PRIMARY KEY,
nomAutor VARCHAR2(20) NOT NULL,
patAutor VARCHAR2(20) NOT NULL,
matAutor VARCHAR2(20)
);

CREATE TABLE libroAutor(
codLibro CHAR(4),
codAutor CHAR(4),
CONSTRAINT FkCodLib FOREIGN KEY (codLibro) 
REFERENCES libro ON DELETE CASCADE,
CONSTRAINT FkCodAutor FOREIGN KEY (codAutor) 
REFERENCES autor ON DELETE CASCADE,
CONSTRAINT PkLibAut PRIMARY KEY(codLibro,codAutor)
);

CREATE TABLE libroEjem(
codLibro CHAR(4),
numEjem CHAR(4),
edoConserv VARCHAR2(20) NOT NULL,
CONSTRAINT FkLibroEjem FOREIGN KEY (codLibro) 
REFERENCES libro ON DELETE CASCADE,
CONSTRAINT PkCodLibEjem PRIMARY KEY(codLibro,numEjem)
);

CREATE TABLE usuario(
CodUsu CHAR(4) PRIMARY KEY,
nomUsu VARCHAR2(20) NOT NULL,
patUsu VARCHAR2(20) NOT NULL,
matUsu VARCHAR2(20),
domUsu VARCHAR2(100) NOT NULL,
telUsu CHAR(10) NOT NULL
);

CREATE TABLE prestamo(
codLibro CHAR(4),
numEjem CHAR(4),
codUsu CHAR(4),
fechaPrest DATE DEFAULT SYSDATE NOT NULL,
fechadev DATE DEFAULT SYSDATE+5 NOT NULL,
CONSTRAINT FkPresLibro FOREIGN KEY (codLibro,numEjem) 
REFERENCES libroEjem,
CONSTRAINT FkUsuPres FOREIGN KEY (codUsu) 
REFERENCES usuario,
CONSTRAINT PkPrestamo 
PRIMARY KEY (codUsu,codLibro,numEjem,fechaPrest)
);



















INSERT INTO libro VALUES('L1','061906269X','Sistemas de BD',838,'Thompson');
INSERT INTO libro VALUES('L2','9789701513','Oracle 10g',693,'AlfaOmega');
INSERT INTO libro VALUES('L3','6789253681','Oracle 11g',234,'AlfaOmega');
INSERT INTO libro VALUES('L4','5848698720','Fundamentos VD',239,'McGrawHill');

INSERT INTO libroEjem VALUES('L1','Ej1','Bueno');
INSERT INTO libroEjem VALUES('L1','Ej2','Maltratado');
INSERT INTO libroEjem VALUES('L1','Ej3','Bueno');
INSERT INTO libroEjem VALUES('L2','Ej1','Excelente');
INSERT INTO libroEjem VALUES('L2','Ej2','Bueno');
INSERT INTO libroEjem VALUES('L3','Ej1','Maltratado');
INSERT INTO libroEjem VALUES('L3','Ej2','Regular'); 
INSERT INTO libroEjem VALUES('L4','Ej1','Mutilado');

INSERT INTO usuario VALUES('U1','Jose','Ramos','Martinez','Granaditas 25, Col. Centro','54953844');
INSERT INTO usuario VALUES('U2','Ricardo','Gomez','Velazquez','Anacahuita 35 Col. Santo Domingo','55786985');
INSERT INTO usuario VALUES('U3','Julieta','Enriquez','Rico','Delfin Madrigal 18 Col. Copilco','53278459'); 

SQL> DESCRIBE LIBRO;
 Nombre                                    �Nulo?   Tipo
 ----------------------------------------- -------- ----------------------------
 CODLIBRO                                  NOT NULL CHAR(10)
 ISBN                                               CHAR(13)
 TITULO                                    NOT NULL VARCHAR2(50)
 NUMPAG                                             NUMBER(4)
 EDITORIAL                                 NOT NULL VARCHAR2(30)

SQL> INSERT INTO LIBRO (codLibro, isbn, titulo, numPag, editorial)
  2  VALUES ('L1', '061906269X', 'Sistemas de BD', 838, 'Thompson');

1 fila creada.

SQL> INSERT INTO LIBRO (codLibro, isbn, titulo, numPag, editorial)
  2  VALUES ('L2', '978901513', 'Oracle 10g', 693, 'Alfa Omega');

1 fila creada.

SQL> INSERT INTO LIBRO (codLibro, isbn, titulo, numPag, editorial)
  2  VALUES ('L3', '6789253681', 'Oracle 11g', 234, 'Alfa Omega');

1 fila creada.

SQL> INSERT INTO LIBRO (codLibro, isbn, titulo, numPag, editorial)
  2  VALUES ('L4', '5848698720', 'Fundamentos BD', 239, 'McGrawHill');

1 fila creada.

SQL> SELECT * FROM LIBRO;

CODLIBRO   ISBN          TITULO                                                 
---------- ------------- --------------------------------------------------     
    NUMPAG EDITORIAL                                                            
---------- ------------------------------                                       
L1         061906269X    Sistemas de BD                                         
       838 Thompson                                                             
                                                                                
L2         978901513     Oracle 10g                                             
       693 Alfa Omega                                                           
                                                                                
L3         6789253681    Oracle 11g                                             
       234 Alfa Omega                                                           
                                                                                

CODLIBRO   ISBN          TITULO                                                 
---------- ------------- --------------------------------------------------     
    NUMPAG EDITORIAL                                                            
---------- ------------------------------                                       
L4         5848698720    Fundamentos BD                                         
       239 McGrawHill                                                           
                                                                                

SQL> INSERT INTO LIBROEJEMPLAR (codLibro, numEjem, edoConserv)
  2  VALUES ('L1', 'EJ1', 'BUENO');
INSERT INTO LIBROEJEMPLAR (codLibro, numEjem, edoConserv)
            *
ERROR en l�nea 1:
ORA-00942: la tabla o vista no existe 


SQL> DESCRIBE LIBROEJEM
 Nombre                                    �Nulo?   Tipo
 ----------------------------------------- -------- ----------------------------
 CODLIBRO                                  NOT NULL CHAR(10)
 NUMEJEM                                   NOT NULL CHAR(10)
 EDOCONSER                                 NOT NULL VARCHAR2(15)

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConserv)
  2  VALUES ('L1', 'EJ1', 'BUENO');
INSERT INTO LIBROEJEM (codLibro, numEjem, edoConserv)
                                          *
ERROR en l�nea 1:
ORA-00904: "EDOCONSERV": identificador no v�lido 


SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L1', 'EJ1', 'BUENO');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L1', 'EJ2', 'MALO');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L1', 'EJ3', 'BUENO');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L2', 'EJ1', 'EXCELENTE');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L2', 'EJ2', 'BUENO');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L3', 'EJ1', 'MALO');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L3', 'EJ2', 'REGULAR');

1 fila creada.

SQL> INSERT INTO LIBROEJEM (codLibro, numEjem, edoConser)
  2  VALUES ('L4', 'EJ1', 'MUTILADO');

1 fila creada.

SQL> SELECT * FROM LIBROEJEM;

CODLIBRO   NUMEJEM    EDOCONSER                                                 
---------- ---------- ---------------                                           
L1         EJ1        BUENO                                                     
L1         EJ2        MALO                                                      
L1         EJ3        BUENO                                                     
L2         EJ1        EXCELENTE                                                 
L2         EJ2        BUENO                                                     
L3         EJ1        MALO                                                      
L3         EJ2        REGULAR                                                   
L4         EJ1        MUTILADO                                                  

8 filas seleccionadas.

SQL> DESCRIBE USUARIO;
 Nombre                                    �Nulo?   Tipo
 ----------------------------------------- -------- ----------------------------
 CODUSU                                    NOT NULL CHAR(10)
 NOMUSU                                    NOT NULL VARCHAR2(15)
 PATUSU                                    NOT NULL VARCHAR2(15)
 MATUSU                                             VARCHAR2(15)

SQL> ALTER TABLE USUARIO ADD domUsu VARCHAR2(25), telUsu VARCHAR2(8);
ALTER TABLE USUARIO ADD domUsu VARCHAR2(25), telUsu VARCHAR2(8)
                                           *
ERROR en l�nea 1:
ORA-01735: opci�n ALTER TABLE no v�lida 


SQL> ALTER TABLE USUARIO ADD (domUsu VARCHAR2(25), telUsu VARCHAR2(8));

Tabla modificada.

SQL> INSERT INTO USUARIO (codUSU, nomUsu, patUsu, matUsu, domUsu, telUsu)
  2  VALUES ('U1', 'JOSE', 'RAMOS', 'MARTINEZ', 'GRANADITAS 25', '54953844');

1 fila creada.

SQL> INSERT INTO USUARIO (codUSU, nomUsu, patUsu, matUsu, domUsu, telUsu)
  2  VALUES ('U2', 'RICARDO', 'GOMEZ', 'VELAZQUEZ', 'ANACAHUITA 35', '55786985');

1 fila creada.

SQL> INSERT INTO USUARIO (codUSU, nomUsu, patUsu, matUsu, domUsu, telUsu)
  2  VALUES ('U2', 'JULIETA', 'ENRIQUEZ', 'RICO', 'DELFIN MADRIGAL 18', '53278459');
INSERT INTO USUARIO (codUSU, nomUsu, patUsu, matUsu, domUsu, telUsu)
*
ERROR en l�nea 1:
ORA-00001: restricci�n �nica (SYSTEM.PKUSU) violada 


SQL> INSERT INTO USUARIO (codUSU, nomUsu, patUsu, matUsu, domUsu, telUsu)
  2  VALUES ('U3', 'JULIETA', 'ENRIQUEZ', 'RICO', 'DELFIN MADRIGAL 18', '53278459');

1 fila creada.

SQL> SELECT * FROM USUARIO
  2  ;

CODUSU     NOMUSU          PATUSU          MATUSU                               
---------- --------------- --------------- ---------------                      
DOMUSU                    TELUSU                                                
------------------------- --------                                              
U1         JOSE            RAMOS           MARTINEZ                             
GRANADITAS 25             54953844                                              
                                                                                
U2         RICARDO         GOMEZ           VELAZQUEZ                            
ANACAHUITA 35             55786985                                              
                                                                                
U3         JULIETA         ENRIQUEZ        RICO                                 
DELFIN MADRIGAL 18        53278459                                              
                                                                                

SQL> COMMIT;

Confirmaci�n terminada.

SQL> SELECT * from USUARIO;

CODUSU     NOMUSU          PATUSU          MATUSU                               
---------- --------------- --------------- ---------------                      
DOMUSU                    TELUSU                                                
------------------------- --------                                              
U1         JOSE            RAMOS           MARTINEZ                             
GRANADITAS 25             54953844                                              
                                                                                
U2         RICARDO         GOMEZ           VELAZQUEZ                            
ANACAHUITA 35             55786985                                              
                                                                                
U3         JULIETA         ENRIQUEZ        RICO                                 
DELFIN MADRIGAL 18        53278459                                              
                                                                                

SQL> SET TRANSACTION NAME 'Ejercicio_DML';

Transacci�n definida.

SQL> DESCRIBE PRESTAMO;
 Nombre                                    �Nulo?   Tipo
 ----------------------------------------- -------- ----------------------------
 CODLIBRO                                  NOT NULL CHAR(10)
 NUMEJEM                                   NOT NULL CHAR(10)
 CODUSU                                    NOT NULL CHAR(10)
 FECHAPREST                                NOT NULL DATE
 FECHADEV                                           DATE

SQL> ALTER TABLE PRESTAMO ADD (fechaEntrega DATE SYSTEM);
ALTER TABLE PRESTAMO ADD (fechaEntrega DATE SYSTEM)
                                            *
ERROR en l�nea 1:
ORA-00907: falta el par�ntesis derecho 


SQL> ALTER TABLE PRESTAMO ADD (fechaEntrega DATE SYSDATE);
ALTER TABLE PRESTAMO ADD (fechaEntrega DATE SYSDATE)
                                            *
ERROR en l�nea 1:
ORA-00907: falta el par�ntesis derecho 


SQL> ALTER TABLE PRESTAMO ADD (fechaEntrega SYSDATE);
ALTER TABLE PRESTAMO ADD (fechaEntrega SYSDATE)
                                       *
ERROR en l�nea 1:
ORA-00902: tipo de dato no v�lido 


SQL> ALTER TABLE PRESTAMO ADD (fechaEntrega DATE);

Tabla modificada.

SQL> DESCRIBE PRESTAMO;
 Nombre                                    �Nulo?   Tipo
 ----------------------------------------- -------- ----------------------------
 CODLIBRO                                  NOT NULL CHAR(10)
 NUMEJEM                                   NOT NULL CHAR(10)
 CODUSU                                    NOT NULL CHAR(10)
 FECHAPREST                                NOT NULL DATE
 FECHADEV                                           DATE
 FECHAENTREGA                                       DATE

SQL> INSERT INTO PRESTAMO (codLibro, numEjem, fechaDev, codUsu)
  2  VALUES ('L1', 'EJ1', SYSDATE+5, 'U2');

1 fila creada.

SQL> INSERT INTO PRESTAMO (codLibro, numEjem, fechaDev, codUsu)
  2  VALUES ('L1', 'EJ3', SYSDATE+5, 'U3');

1 fila creada.

SQL> INSERT INTO PRESTAMO (codLibro, numEjem, fechaDev, codUsu)
  2  VALUES ('L2', 'EJ2', SYSDATE+5, 'U2');

1 fila creada.

SQL> INSERT INTO PRESTAMO (codLibro, numEjem, fechaDev, codUsu)
  2  VALUES ('L3', 'EJ1', SYSDATE+5, 'U1');

1 fila creada.

SQL> -- Actualización de un dato para el usuario JOSE
SQL> UPDATE PRESTAMO
  2  SET fechaEntrega = SYSDATE
  3  WHERE codUsu =
  4  (SELECT codUsu
  5  FROM USUARIO
  6  WHERE nomUsu = 'JOSE'
  7  AND patUsu = 'RAMOS'
  8  AND matUsu = 'MARTINEZ');

1 fila actualizada.

SQL> SAVEPOINT insercion_prestamo;

Punto de grabaci�n creado.

SQL> UPDATE USUARIO
  2  SET domUsu = 'AVENIDA LAS TORRES 1548',
  3  telUsu = '54742228'
  4  WHERE nomUsu = 'JOSE'
  5  AND patUsu = 'RAMOS'
  6  AND matUsu = 'MARTINEZ';

1 fila actualizada.

SQL> SELECT * FROM USUARIO;

CODUSU     NOMUSU          PATUSU          MATUSU                               
---------- --------------- --------------- ---------------                      
DOMUSU                    TELUSU                                                
------------------------- --------                                              
U1         JOSE            RAMOS           MARTINEZ                             
AVENIDA LAS TORRES 1548   54742228                                              
                                                                                
U2         RICARDO         GOMEZ           VELAZQUEZ                            
ANACAHUITA 35             55786985                                              
                                                                                
U3         JULIETA         ENRIQUEZ        RICO                                 
DELFIN MADRIGAL 18        53278459                                              
                                                                                

SQL> -- Cambiar el estado de LIBRO
SQL> UPDATE LIBROEJEM
  2  SET edoConser = 'MUTILADO'
  3  WHERE codLibro = (SELECT codLibro
  4  FROM LIBRO
  5  WHERE TITULO = 'SISTEMAS DE BD')
  6  AND numEjem = 'EJ2';

0 filas actualizadas.

SQL> SELECT * FROM LIBROEJEM;

CODLIBRO   NUMEJEM    EDOCONSER                                                 
---------- ---------- ---------------                                           
L1         EJ1        BUENO                                                     
L1         EJ2        MALO                                                      
L1         EJ3        BUENO                                                     
L2         EJ1        EXCELENTE                                                 
L2         EJ2        BUENO                                                     
L3         EJ1        MALO                                                      
L3         EJ2        REGULAR                                                   
L4         EJ1        MUTILADO                                                  

8 filas seleccionadas.

SQL> UPDATE LIBROEJEM
  2  SET edoConser = 'MUTILADO'
  3  WHERE codLibro = (SELECT codLibro
  4  FROM LIBRO
  5  WHERE TITULO = 'Sistemas de BD')
  6  AND numEjem = 'EJ2';

1 fila actualizada.

SQL> -- Cero filas actualizadas fue por escribir en mayus el titulo del libro
SQL> SELECT * FROM LIBROEJEM;

CODLIBRO   NUMEJEM    EDOCONSER                                                 
---------- ---------- ---------------                                           
L1         EJ1        BUENO                                                     
L1         EJ2        MUTILADO                                                  
L1         EJ3        BUENO                                                     
L2         EJ1        EXCELENTE                                                 
L2         EJ2        BUENO                                                     
L3         EJ1        MALO                                                      
L3         EJ2        REGULAR                                                   
L4         EJ1        MUTILADO                                                  

8 filas seleccionadas.

SQL> SAVEPOINT actualizacion;

Punto de grabaci�n creado.

SQL> -- Eliminar el libro Fundamentos BD hay borrado en cascada
SQL> DELETE FROM LIBRO
  2  WHERE titulo = 'Fundamentos BD';

1 fila suprimida.

SQL> SELECT * FROM LIBRO;

CODLIBRO   ISBN          TITULO                                                 
---------- ------------- --------------------------------------------------     
    NUMPAG EDITORIAL                                                            
---------- ------------------------------                                       
L1         061906269X    Sistemas de BD                                         
       838 Thompson                                                             
                                                                                
L2         978901513     Oracle 10g                                             
       693 Alfa Omega                                                           
                                                                                
L3         6789253681    Oracle 11g                                             
       234 Alfa Omega                                                           
                                                                                

SQL> SELECT * FROM LIBROEJEM;

CODLIBRO   NUMEJEM    EDOCONSER                                                 
---------- ---------- ---------------                                           
L1         EJ1        BUENO                                                     
L1         EJ2        MUTILADO                                                  
L1         EJ3        BUENO                                                     
L2         EJ1        EXCELENTE                                                 
L2         EJ2        BUENO                                                     
L3         EJ1        MALO                                                      
L3         EJ2        REGULAR                                                   

7 filas seleccionadas.

SQL> -- Se borra el contenido de la tabla PRESTAMO
SQL> DELETE FROM PRESTAMO;

4 filas suprimidas.

SQL> SELECT * FROM PRESTAMO;

ninguna fila seleccionada

SQL> SAVEPOINT eliminacion;

Punto de grabaci�n creado.

SQL> SELECT * FROM PRESTAMO;

ninguna fila seleccionada

SQL> ROLLBACK TO actualizacion;

Rollback terminado.

SQL> SELECT * FROM PRESTAMO;

CODLIBRO   NUMEJEM    CODUSU     FECHAPRE FECHADEV FECHAENT                     
---------- ---------- ---------- -------- -------- --------                     
L1         EJ1        U2         25/03/26 30/03/26                              
L1         EJ3        U3         25/03/26 30/03/26                              
L2         EJ2        U2         25/03/26 30/03/26                              
L3         EJ1        U1         25/03/26 30/03/26 25/03/26                     

SQL> SELECT * FROM LIBRO;

CODLIBRO   ISBN          TITULO                                                 
---------- ------------- --------------------------------------------------     
    NUMPAG EDITORIAL                                                            
---------- ------------------------------                                       
L1         061906269X    Sistemas de BD                                         
       838 Thompson                                                             
                                                                                
L2         978901513     Oracle 10g                                             
       693 Alfa Omega                                                           
                                                                                
L3         6789253681    Oracle 11g                                             
       234 Alfa Omega                                                           
                                                                                

CODLIBRO   ISBN          TITULO                                                 
---------- ------------- --------------------------------------------------     
    NUMPAG EDITORIAL                                                            
---------- ------------------------------                                       
L4         5848698720    Fundamentos BD                                         
       239 McGrawHill                                                           
                                                                                

SQL> SELECT * FROM LIBROEJEM;

CODLIBRO   NUMEJEM    EDOCONSER                                                 
---------- ---------- ---------------                                           
L1         EJ1        BUENO                                                     
L1         EJ2        MUTILADO                                                  
L1         EJ3        BUENO                                                     
L2         EJ1        EXCELENTE                                                 
L2         EJ2        BUENO                                                     
L3         EJ1        MALO                                                      
L3         EJ2        REGULAR                                                   
L4         EJ1        MUTILADO                                                  

8 filas seleccionadas.

SQL> ROLLBACK TO insercion_prestamo;

Rollback terminado.

SQL> SELECT * FROM USUARIO;

CODUSU     NOMUSU          PATUSU          MATUSU                               
---------- --------------- --------------- ---------------                      
DOMUSU                    TELUSU                                                
------------------------- --------                                              
U1         JOSE            RAMOS           MARTINEZ                             
GRANADITAS 25             54953844                                              
                                                                                
U2         RICARDO         GOMEZ           VELAZQUEZ                            
ANACAHUITA 35             55786985                                              
                                                                                
U3         JULIETA         ENRIQUEZ        RICO                                 
DELFIN MADRIGAL 18        53278459                                              
                                                                                

SQL> ROLLBACK;

Rollback terminado.

SQL> SELECT * FROM PRESTAMO;

ninguna fila seleccionada

SQL> spool off

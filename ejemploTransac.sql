SQL> -- CreaciÃ³n de la tabla TRABAJO
SQL> CREATE TABLE trabajo(
  2  idTrab CHAR(4) PRIMARY KEY,
  3  titulo VARCHAR2(35),
  4  minSal NUMBER(9,2),
  5  maxSal NUMBER(9,2)
  6  );

Tabla creada.

SQL> -- InserciÃ³n de datos
SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('PRES', 'Presidente', 20000, 40000);

1 fila creada.

SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('VP', 'Vice Presidente', 15000, 30000);

1 fila creada.

SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('AST', 'Asistente', 3000, 6000);

1 fila creada.

SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('MGT', 'Administrador Financiero', 8200, 16000);

1 fila creada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Presidente                               20000      40000                  
VP   Vice Presidente                          15000      30000                  
AST  Asistente                                 3000       6000                  
MGT  Administrador Financiero                  8200      16000                  

SQL> COMMIT;

Confirmación terminada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Presidente                               20000      40000                  
VP   Vice Presidente                          15000      30000                  
AST  Asistente                                 3000       6000                  
MGT  Administrador Financiero                  8200      16000                  

SQL> SET TRANSACTION NAME 'transaccion_1';

Transacción definida.

SQL> UPDATE trabajo
  2  SET titulo='Gerente'
  3  WHERE idTrab='PRES';

1 fila actualizada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
AST  Asistente                                 3000       6000                  
MGT  Administrador Financiero                  8200      16000                  

SQL> SAVEPOINT update_1;J
  2  ;
SAVEPOINT update_1;J
                  *
ERROR en línea 1:
ORA-00933: comando SQL no terminado correctamente 


SQL> SAVEPOINT update_1;

Punto de grabación creado.

SQL> INSERT INTO trabajo
  2  VALUES('ABD', 'Administrador de Bases de Datos', 20000, 50000);

1 fila creada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
AST  Asistente                                 3000       6000                  
MGT  Administrador Financiero                  8200      16000                  
ABD  Administrador de Bases de Datos          20000      50000                  

SQL> DELETE FROM trabajo
  2  WHERE idTrab='AST';

1 fila suprimida.

SQL> SAVEPOINT delete_1;

Punto de grabación creado.

SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('CPUB', 'Contador Publico', 4200, 9000)
  3  
SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('REP', 'Representante de ventas', 6000, 12000);

1 fila creada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
MGT  Administrador Financiero                  8200      16000                  
ABD  Administrador de Bases de Datos          20000      50000                  
REP  Representante de ventas                   6000      12000                  

SQL> INSERT INTO TRABAJO (idTrab, titulo, minSal, maxSal)
  2  VALUES ('CPUB', 'Contador Publico', 4200, 9000)
  3  ;

1 fila creada.

SQL> SAVEPOINT insert_1;

Punto de grabación creado.

SQL> UPDATE trabajo SET minSal=6000
  2  WHERE titulo='Contador Publico';

1 fila actualizada.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
MGT  Administrador Financiero                  8200      16000                  
ABD  Administrador de Bases de Datos          20000      50000                  
REP  Representante de ventas                   6000      12000                  
CPUB Contador Publico                          6000       9000                  

6 filas seleccionadas.

SQL> ROLLBACK TO insert_1;

Rollback terminado.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
MGT  Administrador Financiero                  8200      16000                  
ABD  Administrador de Bases de Datos          20000      50000                  
REP  Representante de ventas                   6000      12000                  
CPUB Contador Publico                          4200       9000                  

6 filas seleccionadas.

SQL> ROLLBACK TO delete_1;

Rollback terminado.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Gerente                                  20000      40000                  
VP   Vice Presidente                          15000      30000                  
MGT  Administrador Financiero                  8200      16000                  
ABD  Administrador de Bases de Datos          20000      50000                  

SQL> ROLLBACK;

Rollback terminado.

SQL> SELECT * FROM TRABAJO;

IDTR TITULO                                  MINSAL     MAXSAL                  
---- ----------------------------------- ---------- ----------                  
PRES Presidente                               20000      40000                  
VP   Vice Presidente                          15000      30000                  
AST  Asistente                                 3000       6000                  
MGT  Administrador Financiero                  8200      16000                  

SQL> spool off

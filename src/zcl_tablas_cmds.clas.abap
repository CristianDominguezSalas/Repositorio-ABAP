CLASS zcl_tablas_cmds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_tablas_cmds IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
   " 1. Instanciar una tabla interna basándose en la tabla física del diccionario
   DATA lt_presupuestos TYPE TABLE of zdict_try_cmds.
   DATA ls_presupuesto TYPE zdict_try_cmds.

   " 2. Preparar el registro con datos ficticios.
   ls_presupuesto-client = sy-mandt.
   ls_presupuesto-budget_id = 'PRJ-003'.
   ls_presupuesto-descripcion = 'Presupuesto Inicial de reforma en casa'.
   ls_presupuesto-total_amount = 1500.
   ls_presupuesto-currency_code = 'EUR'.

*   APPEND ls_presupuesto TO lt_presupuestos.
*
*   " 3. Insertar a nivel de base de datos. (Uso de @ obligatorio para host variables).
*   INSERT zdict_try_cmds FROM TABLE @lt_presupuestos.

   " 4. Validar la operación.
    IF sy-subrc = 0.
        out->write( 'El presupuesto ha sido insertado correctamente' ).
    ELSE.
        out->write( 'El presupuesto no ha podido ser insertado' ).
    ENDIF.

    " 5. Leer la base de datos para confirmar
    SELECT * FROM zdict_try_cmds INTO TABLE @DATA(lt_verificacion).

    " 6. Imprimir el resultado iterando la tabla en memoria
    out->write( '---- CONTENIDO DE LA BASE DE DATOS ---- ' ).

    " Usamos ls_row (local structure row) para evitar colisiones con variables anteriores
    LOOP AT lt_verificacion INTO DATA(ls_row).

      out->write( |ID: { ls_row-budget_id } - { ls_row-descripcion } -> { ls_row-total_amount } { ls_row-currency_code }| ).

    ENDLOOP.


*  DATA number TYPE i VALUE 1234.
*  DATA numbers TYPE TABLE OF i.
*
*  APPEND 4711 TO numbers.
*  APPEND number TO numbers.
*  APPEND 2 * number TO numbers.
*
*  out->write( numbers ).
*  CLEAR numbers.
*  out->write( numbers ).

  ENDMETHOD.
ENDCLASS.

CLASS zcl_clase_cmds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_clase_cmds IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_clase TYPE TABLE OF ZDICT_CLASE_CMDS.
    DATA ls_alumno TYPE ZDICT_CLASE_CMDS.

    SELECT COUNT( * ) FROM zdict_clase_cmds INTO @DATA(lv_num_registros).

    ls_alumno-client = sy-mandt.
    ls_alumno-id = lv_num_registros + 1.
    ls_alumno-nombre = 'Cristian Manuel'.
    APPEND ls_alumno TO lt_clase.

    INSERT ZDICT_CLASE_CMDS FROM TABLE @lt_clase.

    SELECT * FROM ZDICT_CLASE_CMDS INTO TABLE @DATA(lt_verificacion).
    LOOP AT lt_verificacion INTO DATA(ls_row).
      out->write( |ID: { ls_row-id } - NOMBRE: { ls_row-nombre }| ).
    ENDLOOP.

    SELECT COUNT( * ) FROM zdict_clase_cmds INTO @DATA(lv_total_filas).
    out->write( lv_total_filas ).
  ENDMETHOD.

ENDCLASS.

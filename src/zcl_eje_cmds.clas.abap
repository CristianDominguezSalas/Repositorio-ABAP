CLASS zcl_eje_cmds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_eje_cmds IMPLEMENTATION.



  METHOD if_oo_adt_classrun~main.

    DATA lv_edad type i VALUE 25.

    out->write( lv_edad ).

    lv_edad = 20.

    out->write( lv_edad ).



  ENDMETHOD.

ENDCLASS.

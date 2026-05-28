CLASS zcl_if_cmds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_if_cmds IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  data lv_edad type i VALUE 78.
  data lv_descuento TYPE i VALUE 0.
  out->write( lv_edad ).

 IF lv_edad >= 1 AND lv_edad <= 12.
    out->write( 'Tienes un descuento del 10%' ).
    lv_descuento = 10.
 ELSEIF lv_edad >= 12 AND lv_edad <= 18.
    out->write( 'Tienes un descuento del 5%' ).
    lv_descuento = 5.
 ELSEIF lv_edad >= 18 AND lv_edad <= 68.
    out->write( 'Tiene precio normal' ).
    lv_descuento = 0.
 ELSEIF
    out->write( 'Tienes un descuento del 5% por persona mayor' ).
    lv_descuento = 5.
 ENDIF.
  ENDMETHOD.
ENDCLASS.

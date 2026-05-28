CLASS zcl_calculador_costes_cmds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_calculador_costes_cmds IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_peso type p length 8 decimals 2.
    DATA lv_zona type string VALUE 'A'. "A, B, C
    DATA lv_tipo_cliente TYPE string VALUE 'Normal'. "Normal, Premium
    DATA lv_urgente type abap_bool.
    DATA lv_peligroso type abap_bool.

    DATA ev_coste type p decimals 2.
    DATA ev_codigo type string VALUE 'OK'.
    DATA lv_coste_extra type i.
    DATA lv_descuento TYPE p LENGTH 8 DECIMALS 2.

    lv_peso = 60.
    lv_zona = 'C'.
    lv_tipo_cliente = 'Normal'.
    lv_urgente = abap_true.
    lv_peligroso = abap_false.


    IF lv_peso <= 0.
        ev_codigo = 'PESO INVALIDO'.
        ev_coste = 0.
        out->write( ev_codigo ).
    ELSE.
        IF lv_peso <= 5.
            ev_coste = 5.
        ELSEIF lv_peso > 5 AND lv_peso <= 20.
            ev_coste = 12.
        ELSEIF lv_peso > 20 AND lv_peso < 50.
            ev_coste = 25.
        ELSE.
            lv_coste_extra = lv_peso - 50.
            ev_coste = 25 + lv_coste_extra.

            out->write( 'Coste extra: ' ).
            out->write( lv_coste_extra ).

            out->write( 'Coste total: ' ).
            out->write( ev_coste ).
        ENDIF.
    ENDIF.

    IF lv_zona <> 'A' AND lv_zona <> 'B' AND lv_zona <> 'C' .
        ev_codigo = 'ZONA INVALIDA'.
        ev_coste = 0.
        out->write( ev_codigo ).
    ELSE.
        IF lv_zona = 'A'.
            ev_coste += 0.
        ELSEIF lv_zona = 'B'.
            ev_coste += 8.
        ELSEIF lv_zona = 'C'.
            ev_coste += 15.
        ENDIF.
    ENDIF.


    IF lv_urgente = abap_true AND ( lv_zona = 'A' or lv_zona = 'B' ).
        ev_coste = ev_coste * '1.5'.
    ELSEIF lv_urgente = abap_true AND lv_zona = 'C'.
        ev_coste = ev_coste + 30.
        ev_codigo = 'URGENCIA LIMITADA'.
        out->write( ev_codigo ).
    ENDIF.

    IF lv_tipo_cliente = 'Premium' AND lv_peligroso = abap_false AND ev_coste < 200.
        lv_descuento = ev_coste * '0.2'.
        ev_coste = ev_coste - lv_descuento.

    ENDIF.

    IF lv_peligroso = abap_true AND lv_zona = 'C'.
        ev_codigo = 'PELIGROSO_ZONA_C'.
        ev_coste  = 0.
        out->write( ev_codigo ).
    ELSEIF lv_peligroso = abap_true.
        ev_coste += ev_coste * '0.4'.
    ENDIF.


    IF ev_coste < 10.
        ev_codigo = 'Error. El precio no puede ser inferior a 10.'.
        ev_coste = 10.
        out->write( ev_codigo ).
        out->write( ev_coste ).
    ELSE.
        out->write( ev_coste ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.

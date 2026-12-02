CLASS zcl_11_kap_6_program_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    SELECT SINGLE
*      FROM /dmo/flight
*      FIELDS CAST( 20121111 AS dats ) as dateinfo
*      INTO @DATA(result).
*    out->write( result ).


  ENDMETHOD.
ENDCLASS.

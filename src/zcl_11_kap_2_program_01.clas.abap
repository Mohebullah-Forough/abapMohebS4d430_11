CLASS zcl_11_kap_2_program_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_2_program_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA price TYPE /dmo/flight_price.
    price  = '123456789012345.66'.
    out->write( price ).








  ENDMETHOD.
ENDCLASS.

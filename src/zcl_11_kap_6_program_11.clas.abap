CLASS zcl_11_kap_6_program_11 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_11 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  INNER JOIN EXAMPLE
    SELECT
        FROM /dmo/carrier as a
            INNER JOIN /dmo/connection as c
            on a~carrier_id = c~carrier_id
        FIELDS
            a~carrier_id,
            connection_id as carrierName,
            name,
            airport_from_id,
            airport_to_id

        into table @DATA(result).

     out->write( result ).





  ENDMETHOD.
ENDCLASS.

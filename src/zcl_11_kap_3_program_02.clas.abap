CLASS zcl_11_kap_3_program_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_3_program_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA person TYPE z11_s_person.
  person-first_name = 'Mohebullah'.
  person-last_name = 'Forough'.
  person-address-city = 'Heidelberg'.
  person-address-postal_code = '69434'.
  person-address-street = 'Hauptstrasse'.

  out->write( person ).



  ENDMETHOD.
ENDCLASS.

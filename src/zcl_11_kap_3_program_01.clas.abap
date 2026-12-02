CLASS zcl_11_kap_3_program_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_3_program_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  accessing the global structure
    DATA details TYPE Z11_st_details.
    details-name = 'Mohebullah'.
    details-lastnam = 'Forough'.

*    accessing the global strcutre ADDRESS
    DATA addressDetails TYPE z11_st_address.
    addressDetails-street = 'Hainbrunner Str'.
    addressDetails-postalcode = '69434'.
    addressDetails-city = 'Heildelberg'.
    addressDetails-country = 'DE'.



    out->write( details ).
    out->write( addressDetails ).


  ENDMETHOD.
ENDCLASS.

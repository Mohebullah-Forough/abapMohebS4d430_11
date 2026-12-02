CLASS zcl_11_kap_6_program_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  SELECT
  FROM /dmo/customer
  FIELDS customer_id, last_name, first_name, street && '  ' && postal_code && ' ' && city as Address_Details,

        concat( street, concat_with_space( ',' ,
                                concat_with_space( postal_code ,
                                    upper( city ) , 1 ), 1 ) )  as address_func
      into table @Data(result).
      out->write( result ).


  ENDMETHOD.
ENDCLASS.

CLASS zcl_11_kap_1_program_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_1_program_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA var1 TYPE /lrn/s4d430_ind.
    DATA var2 TYPE /LRN/S4D430_IND_CDS_View.
    DATA var3 TYPE /lrn/s4d430_ind_delem.
    DATA var4 TYPE /lrn/s4d430_ind_struct.
    DATA var5 TYPE /lrn/s4d430_ind_struct.
    DATA var6 TYPE /lrn/s4d430_ind_ttype.

*    SELECT
*        FROM /lrn/s4d430_ind
*        FIELDS *
*        INTO table @DATA(result).
*        out->write( result ).

    SELECT
        FROM /LRN/S4D430_IND_CDS_View
        FIELDS *
        INTO table @DATA(result).
        out->write( result ).









  ENDMETHOD.
ENDCLASS.

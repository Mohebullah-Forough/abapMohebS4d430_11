CLASS zcl_11_kap_6_program_08 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_08 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



*           ORDER BY

*  SELECT
*    FROM /dmo/customer
*    FIELDS customer_id,
*            LAST_name,
*            first_name
*       order BY FIRST_name
*    into table @DATA(result).
*    out->write( result ).




*           DISTINICT

*     SELECT
*    FROM /dmo/customer
*    FIELDS DISTINCT
*            customer_id,
*            LAST_name,
*            first_name
*       order BY FIRST_name
*    into table @DATA(result).
*    out->write( result ).



*     aggration function
*     SELECT
*    FROM /dmo/connection
*    FIELDS
*        max( distance ) as MaximumDistance,
*        min( distance ) as MinimumDistance,
*        sum( distance ) as TotalDistance,
*        count( * ) as countAll,
*        count( DISTINCT airport_from_id ) as count_distance,
*        avg( distance ) as Average
*   into table @Data(result).
*
*   out->write( result ).



*        GROUP BY

  SELECT
    FROM /dmo/connection
    FIELDS carrier_id,
        max( distance ) as MaximumDistance,
        min( distance ) as MinimumDistance,
        sum( distance ) as TotalDistance,
        count( * ) as countAll,
        count( DISTINCT airport_from_id ) as count_distance,
        avg( distance ) as Average
      group by carrier_id
   into table @Data(result).

   out->write( result ).




  ENDMETHOD.
ENDCLASS.

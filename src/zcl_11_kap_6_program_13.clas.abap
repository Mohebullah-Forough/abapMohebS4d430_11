CLASS zcl_11_kap_6_program_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.




**  SELECT
**    FROM /dmo/i_carrier
**    FIELDS
**            'Airline'  as Type,
**            airlineId as ID,
**            NAME
***        WHERE city = 'London'
**       into table @DATA(result).
**
**     out->write( result ).
*
*
*
*
*SELECT
*    FROM /dmo/i_airport
*    FIELDS
*            'Airport'  as Type,
*            airportid as airportId,
*            NAME as AirportName
**        WHERE city = 'London'
*       into table @DATA(result).




 SELECT
    FROM /dmo/i_carrier as c
    FIELDS
            'Airline'  as Type,
            airlineId as ID,
            name as carrierName
union all
SELECT
    FROM /dmo/i_airport
    FIELDS
            'Airport'  as Type,
            airportid as airportId,
            NAME as AirportName
        WHERE city = 'London'
       into table @DATA(result).

     out->write( result ).




  ENDMETHOD.
ENDCLASS.

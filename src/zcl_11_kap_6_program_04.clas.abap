CLASS zcl_11_kap_6_program_04 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_kap_6_program_04 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  SELECT
    from /dmo/travel
    FIELDS customer_id, begin_date, end_date,
            is_valid( begin_date ) as Valid,
            add_days( begin_date , 3 ) as adding_some_days,
            days_between( begin_date , end_date ) as duration,
            extract_month( begin_date ) as Month,
            weekday( begin_date ) as WeekDay
        INTO TABLE @DATA(valueList).

        out->write( valueList ).




  ENDMETHOD.
ENDCLASS.

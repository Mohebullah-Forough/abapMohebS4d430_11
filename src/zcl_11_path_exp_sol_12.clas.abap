CLASS zcl_11_path_exp_sol_12 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PATH_EXP_SOL_12 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    SELECT
*    FROM /lrn/c_employee_ann
*    FIELDS employeeid,
*           firstname,
*           lastname,
*           departmentid
*    INTO TABLE @DATA(result).
*
*    out->write( result ).

    SELECT
    FROM z11_c_employe_sol_12
    FIELDS employeeid,
           firstname,
           lastname,
           departmentid,
           DepartmentDescription,
           AssitantName,
           \_Department\_Head-LastName as headname

    INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.

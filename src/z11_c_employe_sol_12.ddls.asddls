@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Solution 12'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_c_employe_sol_12 as select from Z11_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
//    BirthDate,
//    EntryDate,
    DepartmentId,
//    AnnualSalary,
//    CurrencyCode,
//    CreatedBy,
//    CreatedAt,
//    LocalLastChangedBy,
//    LocalLastChangedAt,
//    LastChangedAt,
    /* Associations */
    _Department.Description as DepartmentDescription,
    _Department._Assistent.LastName as AssitantName,
    _Department
}

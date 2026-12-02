@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Solution 12'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_EMPLOYE_SOL_13 as select from Z11_R_EMPLOYEE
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
    _Department,
   
   
   @EndUserText.label: 'Employee Role'
    case EmployeeId
        when _Department.HeadId then 'H'
        when _Department.AssistantId then 'A'
        else ' '
    end as EmployeeRole,
    
    @EndUserText.label: 'Monthly Salary'
    @Semantics.amount.currencyCode: 'CurrencyCode'
    cast ( AnnualSalary as abap.fltp ) / 12.0 as MonthlySalary,
    CurrencyCode
    
    
    
    
    
}

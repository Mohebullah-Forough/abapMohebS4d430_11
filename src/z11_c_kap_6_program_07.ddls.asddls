@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View Input Paramters'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_c_kap_6_program_07
        with parameters
            p_target_curr : /dmo/currency_code,
            p_date : abap.dats
            
        
 as select from Z11_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
//    BirthDate,
//    EntryDate,
    DepartmentId,
//    AnnualSalary,
    CurrencyCode,
//    CreatedBy,
//    CreatedAt,
//    LocalLastChangedBy,
//    LocalLastChangedAt,
//    LastChangedAt,
    /* Associations */
    
    _Department.Description as DepartmentDescription,
//    _Department._Assistent.LastName as AssitantName, 

    _Department,
    $parameters.p_target_curr as currencyCodeParameter,
    $parameters.p_date as inputDateParameter,
  
    
    
    //    TASK 1 using String function
    concat_with_space(_Department._Assistent.FirstName, _Department._Assistent.LastName, 1) as assistantName,
    
    
//    TASK 2 using the date function 
      dats_days_between( EntryDate, $session.system_date ) as CompanyAffiliation, 
      division ( dats_days_between ( EntryDate, $session.system_date ), 365 , 1 ) as CompanyAffliation,
      
      
//      TASK 3  CURRENCY CONVERSION
        cast ( 'USD' as /dmo/currency_code) as CurrencyCodeUSD, 
        
        @EndUserText.label: 'Annual Income'
        @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
        currency_conversion( amount => AnnualSalary, 
                             source_currency  => CurrencyCode,
                             target_currency => $projection.currencyCodeParameter,
                             exchange_rate_date => $parameters.p_date , error_handling => 'SET_TO_NULL'
                          ) as SalaryCoverted,
                          
         @EndUserText.label: 'Monthly Income'
         @Semantics.amount.currencyCode: 'CurrencyCode'
        cast( $projection.SalaryCoverted as abap.fltp) / 12.0 as MonthlyIncome 
}

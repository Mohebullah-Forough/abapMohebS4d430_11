@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS using Built in function'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_EMPLOYE_SOL_15 

//     TASK 1 DEFINING INPUT PARAMETERS IN EXERCISE 15
    with parameters
        p_target_curr : /dmo/currency_code,
        @EndUserText.label: 'Date of Evalutaion'
        p_date : abap.dats

as select from Z11_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
//    BirthDate,
    EntryDate,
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
    _Department._Assistent.LastName as AssitantName,
    _Department,


    
    

    concat_with_space(_Department._Assistent.FirstName, _Department._Assistent.LastName, 1) as assistantName,
    
    
 
      dats_days_between( EntryDate, $session.system_date ) as CompanyAffiliation, 
//      TASK 5 IN EXERCISE 15
//      division ( dats_days_between ( EntryDate, $session.system_date ), 365 , 1 ) as CompanyAffliation,
        division ( dats_days_between ( EntryDate, $parameters.p_date ), 365 , 1 ) as CompanyAffliation,
      
      
    
//        cast ( 'USD' as /dmo/currency_code) as CurrencyCodeUSD, 

//        TASK 2 IN EXERCISE 15
        $parameters.p_target_curr as CurrencyCodeUSD,
        
        @EndUserText.label: 'Annual Income'
        @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
        currency_conversion( amount => AnnualSalary, 
                             source_currency  => CurrencyCode,
                             target_currency => $projection.CurrencyCodeUSD,
//           TASK 3 IN EXCERCISE 15
//                             exchange_rate_date => $session.system_date, error_handling => 'SET_TO_NULL'
                             exchange_rate_date => $parameters.p_date , error_handling => 'SET_TO_NULL'
                          ) as SalaryCoverted,
                          
         @EndUserText.label: 'Monthly Income'
         @Semantics.amount.currencyCode: 'CurrencyCode'
        cast( $projection.SalaryCoverted as abap.fltp) / 12.0 as MonthlyIncome 
   
    
}

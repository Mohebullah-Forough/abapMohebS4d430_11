@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS using Built in function'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_EMPLOYE_SOL_16 
        
//            TASK 1 EXERCISE 16
            as select  from  Z11_R_EMPLOYEE
{
//    key EmployeeId,
//    FirstName,
//    LastName,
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
//    _Department,
//    
    

    concat_with_space(_Department._Assistent.FirstName, _Department._Assistent.LastName, 1) as assistantName,
    
    

      dats_days_between( EntryDate, $session.system_date ) as CompanyAffiliation, 
      division ( dats_days_between ( EntryDate, $session.system_date ), 365 , 1 ) as CompanyAffliation,
      

      
      

        cast ( 'USD' as /dmo/currency_code) as CurrencyCodeUSD, 
        
        @EndUserText.label: 'Annual Income'
        @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
        currency_conversion( amount => AnnualSalary, 
                             source_currency  => CurrencyCode,
                             target_currency => $projection.CurrencyCodeUSD,
                             exchange_rate_date => $session.system_date, error_handling => 'SET_TO_NULL'
                          ) as SalaryCoverted,
                          
         @EndUserText.label: 'Monthly Income'
         @Semantics.amount.currencyCode: 'CurrencyCode'
        cast( $projection.SalaryCoverted as abap.fltp) / 12.0 as MonthlyIncome 
        
       //      TASK 2.1 EXERCISE 16
//      avg( CompanyAffliation  as abap.dec(11,1) ) as AverageAffliation, 
      
//      TASK 2.2 EXERCISE 16
//       @Semantics.amount.currencyCode: 'CurrencyCode'
//      sum( SalaryCoverted ) as TotalSalary,
//      CurrencyCodeUSD
   
    
} 
 

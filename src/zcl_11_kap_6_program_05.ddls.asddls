@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for zcl_11_kap_6_program_04'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcl_11_kap_6_program_05 as select from /dmo/travel
{
    key travel_id as TravelId,
    agency_id as AgencyId,
    customer_id as CustomerId,
    begin_date as BeginDate,
    end_date as EndDate,
//    booking_fee as BookingFee,
//    total_price as TotalPrice,
//    currency_code as CurrencyCode,
//    description as Description,
//    status as Status,
//    createdby as Createdby,
//    createdat as Createdat,
//    lastchangedby as Lastchangedby,
//    lastchangedat as Lastchangedat


//    is_valid( begin_date ) as Valid,
      dats_is_valid(begin_date) as validDate,
      
//    add_days( begin_date , 3 ) as adding_some_days,
      dats_add_days( begin_date , 3, 'FAIL' ) as adding_some_days,
      
//      days_between( begin_date , end_date ) as duration,
        dats_days_between( begin_date , end_date ) as duration, 
        
//        extract_month( begin_date ) as Month,
//        dats_extract_month( begin_date ) as Month,
        
        substring(begin_date, 5 , 2 ) as MonthUsingSubString

}

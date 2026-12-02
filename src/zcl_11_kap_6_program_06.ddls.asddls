@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view to work with currency'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcl_11_kap_6_program_06 as select from /dmo/travel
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

    cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    currency_conversion( amount => total_price,
                         source_currency => currency_code,
                         target_currency => $projection.CurrencyCodeUSD , 
                         exchange_rate_date => $session.system_date, error_handling => 'SET_TO_NULL') as totalPriceEur,
      currency_code as CurrencyCode



}

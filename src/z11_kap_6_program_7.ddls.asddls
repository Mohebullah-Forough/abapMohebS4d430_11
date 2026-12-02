@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Session variables'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_kap_6_program_7 as select from /DMO/I_Flight
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    @Semantics.amount.currencyCode : 'CurrencyCode'
    Price,
    CurrencyCode,
    PlaneType,
    MaximumSeats,
    OccupiedSeats,
    
    _Currency._Text[ 1: Language = $session.system_language].CurrencyName,
    
    
    /* Associations */
    _Airline,
    _Connection,
    _Currency
}

where /DMO/I_Flight.FlightDate > $session.system_date

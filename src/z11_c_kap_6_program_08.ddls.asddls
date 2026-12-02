@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view input paramters'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_c_kap_6_program_08
  with parameters
//    DemoCurrency      : /dmo/currency_code,
    freeOccupiedSeats : abap.char( 1 )
//    language          : spras,
//    firstFlightDate   : /dmo/flight_date

  as select from /DMO/I_Flight
{
  key AirlineID,
  key ConnectionID,
  key FlightDate,
      MaximumSeats,
      OccupiedSeats,

//      $parameters.DemoCurrency      as demoCurrParameter,
      $parameters.freeOccupiedSeats as freeOccParameter,
//      $parameters.language          as languageParameter,
//      $parameters.firstFlightDate   as firstFlightDateParameter,
      
      
      
      case $parameters.freeOccupiedSeats
        when 'X' then MaximumSeats - OccupiedSeats
        end as FreeSeats 
        
        
      
      

}

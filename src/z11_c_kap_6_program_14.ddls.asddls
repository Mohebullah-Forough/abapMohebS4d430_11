@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Union in CDS'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_c_kap_6_program_14 as select from /DMO/I_Carrier
{
    @EndUserText.label: 'Category'
    key 'Airline' as type, 
    key AirlineID as id, 
        Name
        
}
where CurrencyCode = 'GBP'

union all
 
 select from /DMO/I_Airport
 {
    key 'AirportName' as type,
    key AirportID as id, 
    Name
    
 }
 where City = 'London'

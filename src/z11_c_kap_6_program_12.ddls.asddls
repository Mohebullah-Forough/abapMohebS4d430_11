@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Join in CDS'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_c_kap_6_program_12 as select from /dmo/carrier as a
                                           inner join /dmo/connection as c 
                                                    on a.carrier_id = c.carrier_id

{
    key c.carrier_id as CarrierId,
    key c.connection_id,
        a.name as CarrierName, 
        c.airport_from_id as DepartureAirport, 
        c.airport_to_id as ArrivalAirport
         
//    currency_code as CurrencyCode,
//    local_created_by as LocalCreatedBy,
//    local_created_at as LocalCreatedAt,
//    local_last_changed_by as LocalLastChangedBy,
//    local_last_changed_at as LocalLastChangedAt,
//    last_changed_at as LastChangedAt
}

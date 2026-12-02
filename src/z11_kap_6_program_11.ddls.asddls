@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aggregation function'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_KAP_6_PROGRAM_11 as select from /dmo/connection
{
    key carrier_id as CarrierId,
//    key connection_id as ConnectionId,
//    airport_from_id as AirportFromId,
//    airport_to_id as AirportToId,
//    departure_time as DepartureTime,
//    arrival_time as ArrivalTime,
//    distance as Distance,
//    distance_unit as DistanceUnit,
     max( distance ) as MaximumDistance,
        min( distance ) as MinimumDistance,
        sum( distance ) as TotalDistance,
        count( * ) as countAll,
        count( distinct airport_from_id ) as count_distance,
        avg( distance as abap.fltp ) as Average
}
group by
    carrier_id


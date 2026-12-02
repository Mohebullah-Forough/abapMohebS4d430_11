@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcl_11_kap_6_program_03 as select from /dmo/customer
{
    key customer_id as CustomerId,
    first_name as FirstName,
    last_name as LastName,
    title as Title,
    street as Street,
    postal_code as PostalCode,
    city as City,
//    country_code as CountryCode,
//    phone_number as PhoneNumber,
//    email_address as EmailAddress,
//    local_created_by as LocalCreatedBy,
//    local_created_at as LocalCreatedAt,
//    local_last_changed_by as LocalLastChangedBy,
//    local_last_changed_at as LocalLastChangedAt,
//    last_changed_at as LastChangedAt

    concat( street, concat_with_space( ',' ,
                                concat_with_space( postal_code ,
                                    upper( city ) , 1 ), 1 ) )  as address_details
}

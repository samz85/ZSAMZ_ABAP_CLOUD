@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unmanaged Agency - Basic View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSAM_00_I_U_AGENCY
  as select from /dmo/agency
  association to I_Country as _Country on $projection.CountryCode = _Country.Country
{
  key agency_id     as AgencyId,
      name          as Name,
      street        as Street,
      postal_code   as PostalCode,
      city          as City,
      country_code  as CountryCode,
      phone_number  as PhoneNumber,
      email_address as EmailAddress,
      web_address   as WebAddress,
      _Country
}

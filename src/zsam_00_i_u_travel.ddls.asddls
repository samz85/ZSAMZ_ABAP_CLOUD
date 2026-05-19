@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unmanaged Travel - Consumption'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSAM_00_I_U_TRAVEL
  as select from /dmo/travel
  association to ZSAM_00_I_U_AGENCY   as _Agency   on $projection.AgencyId = _Agency.AgencyId
  association to ZSAM_00_I_U_CUSTOMER as _Customer on $projection.CustomerId = _Customer.CustomerId
  association to I_Currency           as _Currency on $projection.CurrencyCode = _Currency.Currency
{
  key travel_id     as TravelId,
      agency_id     as AgencyId,
      customer_id   as CustomerId,
      begin_date    as BeginDate,
      end_date      as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee   as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price   as TotalPrice,
      currency_code as CurrencyCode,
      description   as Description,
      status        as Status,
      _Agency,
      _Currency,
      _Customer
}

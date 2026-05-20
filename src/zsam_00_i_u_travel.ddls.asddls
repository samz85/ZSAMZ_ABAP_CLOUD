@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unmanaged Travel - Consumption'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo:{ typeName: 'Individual Travel',
                 typeNamePlural: 'Travel List' ,
                 title.value: 'TravelId',
                 description.label: 'Travel Information',
                 typeImageUrl: 'sap-icon://travel-itinerary'
                 }
define view entity ZSAM_00_I_U_TRAVEL
  as select from /dmo/travel
  association to ZSAM_00_I_U_AGENCY   as _Agency   on $projection.AgencyId = _Agency.AgencyId
  association to ZSAM_00_I_U_CUSTOMER as _Customer on $projection.CustomerId = _Customer.CustomerId
  association to I_Currency           as _Currency on $projection.CurrencyCode = _Currency.Currency
{
      @UI.selectionField: [{position: 10}]
      @UI.lineItem: [{ position: 10,
                       label: 'Travel No'
                        }]
      // Normal Facet in Tabs
      @UI.facet: [{ purpose: #STANDARD,
                    position: 10,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Travel Detail'},
      // Display Header Information in Object Page
                    { purpose: #HEADER,
                      id: 'FacetHeader',
                      label: 'Header',
                      type: #FIELDGROUP_REFERENCE,
                      targetQualifier: 'ControlHeader'} ]
      @UI.identification: [{ position: 10 }]
  key travel_id     as TravelId,
      @UI.selectionField: [{position: 20}]
      @EndUserText.label: 'Agency No'
      @UI.lineItem: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
      @UI.fieldGroup: [{ position: 10,
                         qualifier: 'ControlHeader',
                         label: 'Agency Number' }]
      agency_id     as AgencyId,
      @UI.selectionField: [{position: 30}]
      @EndUserText.label: 'Customer Number'
      @UI.lineItem: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      customer_id   as CustomerId,
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      begin_date    as BeginDate,
      @UI.lineItem: [{ position: 50 }]
      @UI.identification: [{ position: 50 }]
      end_date      as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @UI.lineItem: [{ position: 60 }]
      @UI.identification: [{ position: 70 }]
      booking_fee   as BookingFee,
      @UI.lineItem: [{ position: 70 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @UI.identification: [{ position: 80 }]
      total_price   as TotalPrice,
      @UI.identification: [{ position: 90 }]
      @UI.lineItem: [{ position: 80 }]
      currency_code as CurrencyCode,
      @UI.identification: [{ position: 91 }]
      @UI.lineItem: [{ position: 90 }]
      description   as Description,
      @UI.identification: [{ position: 92 }]
      @UI.lineItem: [{ position: 91 }]
      status        as Status,
      _Agency,
      _Currency,
      _Customer
}

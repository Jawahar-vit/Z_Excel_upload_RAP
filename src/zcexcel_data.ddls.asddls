@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection/Consumption view for Excel data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZCEXCEL_DATA as projection on ZIEXCEL_DATA
{
    key EndUser,
  key FileId,
  key LineId,
  key LineNumber,
      PoNumber,
      PoItem,
      GrQuantity,
      UnitOfMeasure,
      SiteId,
      HeaderText,
      /* Associations */
      _XLUser: redirected to parent ZCEXCEL_USER
}

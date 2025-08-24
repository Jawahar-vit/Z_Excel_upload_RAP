@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection/Consumption view for Excel user'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCEXCEL_USER 
provider contract transactional_query
 as projection on ZIEXCEL_USER
{
   key EndUser,
    key FileId,
    FileStatus,
      @Semantics.largeObject:
            { mimeType: 'Mimetype',
            fileName: 'Filename',
            acceptableMimeTypes: [ 'application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' ],
            contentDispositionPreference: #INLINE } 
    Attachment,
    Mimetype,
    Filename,
    LocalCreatedBy,
    LocalCreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt,
    /* Associations */
    _XLData: redirected to composition child ZCEXCEL_DATA
}

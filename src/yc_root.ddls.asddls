@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test'
@Metadata.ignorePropagatedAnnotations: true
define root view entity yc_root as projection on YI_ROOT
{
    key TravelId,
    BeginDate,
    EndDate,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt
}

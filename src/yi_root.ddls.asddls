@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity YI_ROOT
  as select from ztravel_tech_m

{
  key travel_id       as TravelId,
      begin_date      as BeginDate,
      end_date        as EndDate,


      @Semantics.user.createdBy: true //자동으로 값 들어가게
      created_by      as CreatedBy,
      @Semantics.systemDateTime.createdAt: true //자동으로 값 들어가게
      created_at      as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true //자동으로 값 들어가게
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true //etag을 쓰려면 이렇게 함
      last_changed_at as LastChangedAt
}

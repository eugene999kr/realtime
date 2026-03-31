@EndUserText.label: 'Reservation detail'
define table function yr_res_tf
//  with parameters iv_rsnum : rsnum
returns
{
  mandt : abap.clnt;
  rsnum : rsnum;
  matnr : matnr;
  maktx : maktx;

}
implemented by method
  YCL_PROD_ORD=>GET_RESV_DET;
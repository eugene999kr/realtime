@EndUserText.label: 'Status of Prod Order'
define table function yr_order_status_tf
  //with parameters parameter_name : parameter_type
returns
{
  mandt        : abap.clnt;
  objnr        : j_objnr;
  status       : abap.sstring( 650 );
  techo_closed : abap.char( 1 );
  deleted      : abap.char( 1 );

}
implemented by method
  YCL_PROD_ORD=>get_status;
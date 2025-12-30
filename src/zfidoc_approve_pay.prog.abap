*&---------------------------------------------------------------------*
*& Report  ZCMOD1
*& DEVELOPED BY JYOTSNA
*&---------------------------------------------------------------------*
*&**HDFC format added on 27.2.25- Jyotsna
*&
*&---------------------------------------------------------------------*

report  zcmod1 no standard page heading line-size 300.
tables : yterrallc,
         ysd_cus_div_dis,
         hrp1000,
         hrp1001,
         bsik,
         lfa1,
         lfbk,
         bnka,
         bkpf,
         zpayment,
         lfb1.

type-pools:  slis.

data: g_repid      like sy-repid,
      fieldcat     type slis_t_fieldcat_alv,
      wa_fieldcat  like line of fieldcat,
      sort         type slis_t_sortinfo_alv,
      wa_sort      like line of sort,
      layout       type slis_layout_alv,
      fieldcat1    type slis_t_fieldcat_alv,
      wa_fieldcat1 like line of fieldcat,
      layout1      type slis_layout_alv,
      fieldcat2    type slis_t_fieldcat_alv,
      wa_fieldcat2 like line of fieldcat,
      layout2      type slis_layout_alv.


data : mesg(40) type c.

data : begin of itab1 occurs 0,
         objid like hrp1000-objid,
         short like hrp1000-short,
       end of itab1.

data : w_objid like hrp1000-objid,
       w_plans like pa0001-plans.

*TYPES : BEGIN OF itab1,
*  sobid TYPE hrp1001-sobid,
**  objid TYPE hrp1001-objid,
**  relat TYPE hrp1001-relat,
**  rsign TYPE hrp1001-rsign,
*  END OF itab1.

data :   email(27)   type c.

types : begin of itab2,
          belnr        type bkpf-belnr,
          gjahr        type bkpf-gjahr,
          lifnr        type bsik-lifnr,
          dmbtr        type p decimals 2,
          name1        type lfa1-name1,
          ort01        type lfa1-ort01,
          bankl        type lfbk-bankl,
*  bankn type lfbk-bankn,
          bankn(21)    type c,
          banka        type bnka-banka,
          brnch        type bnka-brnch,
          typ(4)       type c,
          sdate        type sy-datum,
          acct_no(16)  type c,
          acct_no1(16) type c,
          ind(3)       type c,
          email(27)    type c,
          comp1(9)     type c,
          comp2(6)     type c,
          comp3(6)     type c,
          ref1(12)     type c,
          ref2         type sy-datum,
          ref3(3)      type c,
          ref4         type bnka-banka,
          chk1         type char5,
          sdate1(10)   type c,
          sdate2(10)   type c,

          a1(3)        type c,
          a2(30)       type c,
          a3(3)        type c,
          a4(3)        type c,
          a5(3)        type c,
          a6(3)        type c,
          a7(3)        type c,
          a8(3)        type c,
          a9(3)        type c,
          a10(3)       type c,
          a11(3)       type c,
          a12(3)       type c,
          a13(3)       type c,
          a14(3)       type c,
          a15(3)       type c,
          a16(3)       type c,
          a17(3)       type c,
          a18(3)       type c,
          a19(3)       type c,
          a20(3)       type c,
          a21(3)       type c,
          a22(3)       type c,
          a23(3)       type c,
          a24(3)       type c,
          a25(3)       type c,
          a26(3)       type c,
          a27(3)       type c,
          a28(3)       type c,
          loc(5)       type c,
          ploc(5)      type c,
          inst1(5)     type c,
          addr1(5)     type c,
          addr2(5)     type c,
          addr3(5)     type c,
          addr4(5)     type c,
          count(10)    type c,
          sgtxt        type bseg-sgtxt,

        end of itab2.



types : begin of itab5,
          lifnr type lfa1-lifnr,
        end of itab5.

types : begin of itab6,
          sobid1 type hrp1001-sobid,
          sobid  type hrp1001-sobid,
          spart  type yterrallc-spart,
          bzirk  type yterrallc-bzirk,
          lifnr  type lfa1-lifnr,
          percnt type ysd_cus_div_dis-percnt,
        end of itab6.

types : begin of itab7,
*  sobid1 TYPE hrp1001-sobid,

*  spart TYPE yterrallc-spart,
*  bzirk TYPE YTERRALLC-BZIRK,
          lifnr type lfa1-lifnr,
          sobid type hrp1001-sobid,
*  percnt TYPE ysd_cus_div_dis-percnt,
        end of itab7.

types : begin of itab8,
          chk1      type char5,
          sobid     type hrp1001-sobid,
          lifnr     type bsik-lifnr,
          name1     type lfa1-name1,
          ort01     type lfa1-ort01,
          dmbtr     type bsik-dmbtr,
          belnr     type bsik-belnr,
          gjahr     type bsik-gjahr,
          budat     type bsik-budat,
          bldat     type bsik-bldat,
          xblnr     type bsik-xblnr,
          blart     type bsik-blart,
          shkzg     type bsik-shkzg,
          zuonr     type bsik-zuonr,
          sgtxt     type bsik-sgtxt,
          bankl     type lfbk-bankl,
*          bankn    type lfbk-bankn,
          bankn(20) type c,
          banka     type bnka-banka,
          brnch     type bnka-brnch,
          stras     type bnka-stras,
          ort01_b   type bnka-ort01,
          gsber     type bsik-gsber,
          mwskz     type bsik-mwskz,
          zfbdt     type bsik-zfbdt,
          zbd1t     type bsik-zbd1t,
          due_date  type bsik-zfbdt,
          swift     type bnka-swift,
          usnam     type bkpf-usnam,
          kunnr     type lfa1-kunnr,
          mindk     type lfb1-mindk,
        end of itab8.

types : begin of itab1,
          belnr type bsik-belnr,
          gjahr type bsik-gjahr,
          lifnr type bsik-lifnr,
          dmbtr type bsik-dmbtr,
        end of itab1.

types:begin of input_1,
        sno       type i,
        bldat(10) type c,
        blart     type blart,
        bukrs     type bukrs,
        budat(10) type c,
        waers     type waers,
        xblnr     type xblnr1,
        bktxt     type bktxt,
        augxt     type  augtx_f05a,
        newbs     type newbs,
        newko     type newko,
        wrbtr     type wrbtr,
        valut(10) type c,
        gsber     type gsber,
        agkon     type agkon,
        sel01     type selxx_f05a,
        sel02     type rf05a-sel02,
      end of input_1.

types: begin of ty_output,
         sno  type i,
         text type natxt,
       end of ty_output.

data : it_tab1    type table of itab1,
       wa_tab1    type itab1,
       it_tab2    type table of itab2,
       wa_tab2    type itab2,
       it_tab5    type table of itab5,
       wa_tab5    type itab5,
       it_tab7    type table of itab7,
       wa_tab7    type itab7,
       it_tab8    type table of itab8,
       wa_tab8    type itab8,
       it_tab9    type table of itab8,
       wa_tab9    type itab8,
       it_input   type table of input_1,
       wa_input   type input_1,
       it_input_1 type table of input_1,
       wa_input_1 type input_1,
       it_input_2 type table of input_1,
       wa_input_2 type input_1.
data: it_output type table of ty_output,
      wa_output type ty_output.

data: it_bdcdata  type table of bdcdata,
      wa_bdcdata  type bdcdata,
      it_messages type table of bdcmsgcoll,
      wa_messages type bdcmsgcoll,
      it_xl_dat   type table of alsmex_tabline,
      wa_xl_dat   type alsmex_tabline.

data : lv_ind   type numc2 value 0,
       lv_fname type char20,
       lv_fval  type char20.

data : wa_update type ctu_params-updmode,
       wa_index  type i,
       wa_line   type i,
       wa_row    type i value 1,
       lv_s      type char15.
data : p_mode type ctu_params-dismode,
       gv_msg type string.
* DEFAULT 'N',

data : it_hrp1001  type table of hrp1001,
       wa_hrp1001  type hrp1001,
       it_bsik     type table of bsik,
       wa_bsik     type bsik,
       it_zpayment type table of zpayment,
       wa_zpayment type zpayment,
       it_lfa1     type table of lfa1,
       wa_lfa1     type lfa1,
       it_bsid     type table of bsid,
       wa_bsid     type bsid.


data : doc1(16) type c,
       doc2(21) type c.
data :d1(2)     type c,
      d2(2)     type c,
      d3(2)     type c,
      d4(4)     type c,
      count(4)  type n,
      date1(10) type c.
data: bdcval type p decimals 2.
data : due_date type sy-datum.
data : zpayment_wa type zpayment.

selection-screen begin of block b2 with frame title text-001.
parameters : f1 radiobutton group f1,
             f2 radiobutton group f1,
             f3 radiobutton group f1.
selection-screen end of block b2.

selection-screen begin of block b1 with frame title text-001.
parameters : r1 radiobutton group r1.
*parameters : org like hrp1000-objid obligatory matchcode object zmhelp.
select-options : vendor for lfa1-lifnr.
*SELECT-OPTIONS : DOC FOR BSIK-BELNR.
select-options : bus for bsik-gsber.
select-options : appr_dt for zpayment-appr_dt.
select-options : login for zpayment-aprusnam.
parameter : p1 as checkbox.
parameters : p2 as checkbox.
parameters : doctype like bkpf-blart obligatory default 'K2'.
parameters r2 radiobutton group r1.
selection-screen end of block b1.

g_repid = sy-repid.

start-of-selection.

  if r2 eq 'X'.
    call transaction 'ZF51'.
  else.
    perform form1.
  endif.

*&---------------------------------------------------------------------*
*&      Form  TOP
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form top.

  data: comment    type slis_t_listheader,
        wa_comment like line of comment.

  wa_comment-typ = 'A'.
  wa_comment-info+0(30) = 'SELECT FOR PAYMENT'.
*  WA_COMMENT-INFO+32(2) = DUE_DT+6(2).
*  WA_COMMENT-INFO+34(1) = '.'.
*  WA_COMMENT-INFO+35(2) = DUE_DT+4(2).
*  WA_COMMENT-INFO+37(1) = '.'.
*  WA_COMMENT-INFO+38(4) = DUE_DT+0(4).
  append wa_comment to comment.
  if p2 eq 'X'.
    wa_comment-typ = 'A'.
    wa_comment-info = 'GENERATE PAYMENT DOCUMENT is selected for auto payment entry'.
    append wa_comment to comment.
  endif.

  call function 'REUSE_ALV_COMMENTARY_WRITE'
    exporting
      it_list_commentary = comment
*     I_LOGO             = 'ENJOYSAP_LOGO'
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .

  clear comment.

endform.                    "TOP

*&---------------------------------------------------------------------*
*&      Form  TOP1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form top1.

  data: comment    type slis_t_listheader,
        wa_comment like line of comment.

  wa_comment-typ = 'A'.
  if f2 eq 'X'.
    wa_comment-info+0(30) = 'HDFC DIRECT BANK LETTER'.
  elseif f3 eq 'X'.
    wa_comment-info+0(30) = 'HDFC NEFT BANK LETTER'.
  else.
    wa_comment-info+0(30) = 'BANK LETTER'.
  endif.
*  WA_COMMENT-INFO+32(2) = DUE_DT+6(2).
*  WA_COMMENT-INFO+34(1) = '.'.
*  WA_COMMENT-INFO+35(2) = DUE_DT+4(2).
*  WA_COMMENT-INFO+37(1) = '.'.
*  WA_COMMENT-INFO+38(4) = DUE_DT+0(4).
  append wa_comment to comment.

  call function 'REUSE_ALV_COMMENTARY_WRITE'
    exporting
      it_list_commentary = comment
*     I_LOGO             = 'ENJOYSAP_LOGO'
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .

  clear comment.

endform.                    "TOP

form top2.

  data: comment    type slis_t_listheader,
        wa_comment like line of comment.

  wa_comment-typ = 'A'.
  wa_comment-info+0(30) = 'Excel file for tcode ZF51'.
*  WA_COMMENT-INFO+32(2) = DUE_DT+6(2).
*  WA_COMMENT-INFO+34(1) = '.'.
*  WA_COMMENT-INFO+35(2) = DUE_DT+4(2).
*  WA_COMMENT-INFO+37(1) = '.'.
*  WA_COMMENT-INFO+38(4) = DUE_DT+0(4).
  append wa_comment to comment.

  call function 'REUSE_ALV_COMMENTARY_WRITE'
    exporting
      it_list_commentary = comment
*     I_LOGO             = 'ENJOYSAP_LOGO'
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .

  clear comment.

endform.                    "TOP



*&---------------------------------------------------------------------*
*&      Form  USER_COMM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->UCOMM      text
*      -->SELFIELD   text
*----------------------------------------------------------------------*
form user_comm using ucomm like sy-ucomm selfield type slis_selfield.
  case sy-ucomm.
    when '&DATA_SAVE'.
      perform save.
    when others.
      leave to screen 0.
  endcase.


endform.                    "USER_COMM

*&---------------------------------------------------------------------*
*&      Form  USER_COMM1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->UCOMM      text
*      -->SELFIELD   text
*----------------------------------------------------------------------*
form user_comm1 using ucomm like sy-ucomm selfield type slis_selfield.
  case sy-ucomm.
    when '&DATA_SAVE'.
      perform save1.
    when 'BACK'.
*      CALL   TRANSACTION 'ZPAYDOC'.
      leave to screen 0.
      exit.
    when others.
*      CALL   TRANSACTION 'ZPAYDOC'.
      leave to screen 0.
      exit.
  endcase.


endform.                    "USER_COMM

form user_comm12 using ucomm like sy-ucomm selfield type slis_selfield.
  case sy-ucomm.
    when '&DATA_SAVE'.
      call   transaction 'ZPAYDOC'.
      exit.
    when 'BACK'.
*      CALL   TRANSACTION 'ZPAYDOC'.
      leave to screen 0.
      exit.
    when others.
*      CALL   TRANSACTION 'ZPAYDOC'.
      leave to screen 0.
      exit.
  endcase.


endform.                    "USER_COMM

*&---------------------------------------------------------------------*
*&      Form  SAVE1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form save1.
  message 'TAKE A PRINTOUT' type 'I'.
  message 'DATA SAVED' type 'I'.
*  break-point.
  if p2 eq 'X'.
    perform bdc.
  else.
    perform genfile.
  endif.

  loop at it_tab2 into wa_tab2 .
*    WHERE CHK1 EQ 'X'.
    loop at it_tab9 into wa_tab9 where lifnr eq wa_tab2-lifnr.
      select single * from zpayment where bukrs eq '1000' and belnr eq wa_tab9-belnr and gjahr eq wa_tab9-gjahr and paid ne 'X'.
      if sy-subrc eq 0.
        zpayment_wa-bukrs = '1000'.
        zpayment_wa-belnr = zpayment-belnr.
        zpayment_wa-gjahr = zpayment-gjahr.
        zpayment_wa-appr_dt = zpayment-appr_dt.
        zpayment_wa-aprusnam = zpayment-aprusnam.
        zpayment_wa-pusnam = sy-uname.
        zpayment_wa-paid = 'X'.
        zpayment_wa-sdate = sy-datum.
        modify zpayment from zpayment_wa.
        clear zpayment_wa.
      endif.
    endloop.
  endloop.

  wa_fieldcat2-fieldname = 'SNO'.
  wa_fieldcat2-seltext_l = 'S.no'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'BLDAT'.
  wa_fieldcat2-seltext_l = 'Doc Date'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'BLART'.
  wa_fieldcat2-seltext_l = 'Document type'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'BUKRS'.
  wa_fieldcat2-seltext_l = 'Company code'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'BUDAT'.
  wa_fieldcat2-seltext_l = 'Posting Date'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'WAERS'.
  wa_fieldcat2-seltext_l = 'Currenncy'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'XBLNR'.
  wa_fieldcat2-seltext_l = 'Reference'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'BKTXT'.
  wa_fieldcat2-seltext_l = 'Document header text'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'AUGXT'.
  wa_fieldcat2-seltext_l = 'Item header Text'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'NEWBS'.
  wa_fieldcat2-seltext_l = 'Posting Key'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'NEWKO'.
  wa_fieldcat2-seltext_l = 'Account (Bank)'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'WRBTR'.
  wa_fieldcat2-seltext_l = ' Total Amount'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'VALUT'.
  wa_fieldcat2-seltext_l = 'Value date'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'GSBER'.
  wa_fieldcat2-seltext_l = 'Bussiness area'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'AGKON'.
  wa_fieldcat2-seltext_l = 'Vendor Code'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'SEL01'.
  wa_fieldcat2-seltext_l = 'Document From'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.

  wa_fieldcat2-fieldname = 'SEL02'.
  wa_fieldcat2-seltext_l = 'Document To'.
  append wa_fieldcat2 to fieldcat2.
  clear wa_fieldcat2.







  layout1-zebra = 'X'.
  layout1-colwidth_optimize = 'X'.
  layout1-window_titlebar  = 'SAVE TO UPDATE THE DATA'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM2'
      i_callback_top_of_page  = 'TOP2'
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = layout2
      it_fieldcat             = fieldcat2
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
*     IT_SORT                 =
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
*     IS_VARIANT              =
*     IT_EVENTS               =
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    tables
      t_outtab                = it_input
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  clear : fieldcat2, layout2.

*  MESSAGE 'TAKE A PRINTOUT & SAVE DATA' TYPE 'I'.
  leave to screen 0.


*  message 'APPROVED DATA SAVED' type 'I'.
*LEAVE TO SCREEN 0.

*  call transaction 'ZPAYDOC'.
*  EXIT.
*  LEAVE TO SCREEN 0.
endform.                    "SAVE1

*&---------------------------------------------------------------------*
*&      Form  SAVE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form save.
  clear : it_tab1,it_tab2,fieldcat1,wa_fieldcat1,layout1.
  message 'TAKE A PRINTOUT & SAVE THE DATA' type 'I'.
*  break-point .
  loop at it_tab8 into wa_tab8 where chk1 eq 'X'.
    move-corresponding wa_tab8 to wa_tab9.
    collect wa_tab9 into it_tab9.
    clear wa_tab9.
  endloop.

  loop at it_tab8 into wa_tab8 where chk1 eq 'X'.
    wa_tab1-belnr = wa_tab8-belnr.
    wa_tab1-gjahr = wa_tab8-gjahr.
    wa_tab1-lifnr = wa_tab8-lifnr.
    wa_tab1-dmbtr = wa_tab8-dmbtr.

    collect wa_tab1 into it_tab1.
    clear wa_tab1.
  endloop.
  count = 1.

  clear : email.
  if sy-uname eq 'FIBOM02'.
    email = 'vinayak.b@bluecrosslabs.com'.  "2.5.22
  elseif sy-uname ge 'FINSK01' and sy-uname le 'FINSK10'.
    email = 's.sharma@bluecrosslabs.com'.
  elseif sy-uname ge 'FIGOA01' and sy-uname le 'FIGOA10'.
    email = 'viplav@bluecrosslabs.com'.
  elseif sy-uname ge 'FIBOM01' and sy-uname le 'FIBOM10'.
    email = 'mahesh@bluecrosslabs.com'.
  endif.

  if f1 eq 'X'.
    perform format1.
  elseif f2 eq 'X'.
    perform format2.
  elseif f3 eq 'X'.
    perform format3.
  endif.


endform.                    "SAVE
*&---------------------------------------------------------------------*
*&      Form  BDC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form bdc .
  clear : bdcval.
  loop at it_tab2 into wa_tab2 .
*    wa_bdc1-lifnr = wa_tab2-lifnr.
*    wa_bdc1-gsber = wa_tab2-gsber.
    bdcval = bdcval +  wa_tab2-dmbtr.
  endloop.

  sort it_tab2 by lifnr.


  count = 1.
*  date1 = '01.09.2022'.
  date1+0(2) = sy-datum+6(2).
  date1+2(1) = '.'.
  date1+3(2) = sy-datum+4(2).
  date1+5(1) = '.'.
  date1+6(4) = sy-datum+0(4).

  loop at it_tab2 into wa_tab2.
    if count eq 1.
      wa_input-bldat = date1.
      wa_input-blart = doctype.
      wa_input-bukrs  = '1000'.
      wa_input-budat = date1.
      wa_input-waers = 'INR'.
      wa_input-xblnr = 'PAYMENT CLEARING'.
      wa_input-bktxt = 'Payment clearing'.
      wa_input-augxt = 'Payment clearing via. ZPAYDOC'.
      wa_input-newbs = '50'.
      wa_input-newko = '13140'.
      wa_input-wrbtr = bdcval.
      wa_input-valut = date1.
      read table it_tab8 into wa_tab8 with key belnr = wa_tab2-belnr gjahr = wa_tab2-gjahr.
      if sy-subrc eq 0.
        wa_input-gsber = wa_tab8-gsber.
      endif.
    endif.
    wa_input-sno = 1.
    wa_input-agkon = wa_tab2-lifnr.
    wa_input-sel01 = wa_tab2-belnr.
    wa_input-sel02 = wa_tab2-belnr.
    collect wa_input into it_input.
    clear wa_input.
    count = count + 1.
  endloop.


  data:lv_date2 type char10,
       lv_date3 type char8,
       lv_year  type char4,
       lv_day   type char2,
       lv_month type char2.
  data:lv_date4  type char10,
       lv_date5  type char8,
       lv_year1  type char4,
       lv_day1   type char2,
       lv_month1 type char2.
  data:lv_date0  type char10,
       lv_date6  type char10,
       lv_year3  type char4,
       lv_day3   type char2,
       lv_month3 type char2,
       lv_lines  type i,
       lv_idx    type i.

  refresh:it_input_1[],it_input_2[].
  it_input_1[] = it_input[].
  it_input_2[] = it_input[].

*  break-point.
  delete it_input_1[] where bukrs = ' '.
  loop at  it_input_1 into wa_input_1.
    refresh:it_bdcdata , it_messages,it_input_2[].
    it_input_2[] = it_input[].
    perform bdc_dynpro      using 'SAPMF05A' '0122'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'RF05A-NEWKO'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '/00'.
    if wa_input_1-bldat is not initial.
      call function 'KCD_EXCEL_DATE_CONVERT'
        exporting
          excel_date  = wa_input_1-bldat
          date_format = 'TMJ'
        importing
          sap_date    = lv_date3.

      lv_year    = lv_date3+0(4).
      lv_day     = lv_date3+6(2).
      lv_month   = lv_date3+4(2).
      concatenate lv_day lv_month lv_year into lv_date2 separated by '.'.
    endif.
    wa_input_1-bldat = lv_date2.
    perform bdc_field       using 'BKPF-BLDAT'
                                  wa_input_1-bldat.
    perform bdc_field       using 'BKPF-BLART'
                                  wa_input_1-blart.
    perform bdc_field       using 'BKPF-BUKRS'
                                  wa_input_1-bukrs.
    if wa_input_1-budat is not initial.
      call function 'KCD_EXCEL_DATE_CONVERT'
        exporting
          excel_date  = wa_input_1-budat
          date_format = 'TMJ'
        importing
          sap_date    = lv_date0.

      lv_year3    = lv_date0+0(4).
      lv_day3     = lv_date0+6(2).
      lv_month3   = lv_date0+4(2).
      concatenate lv_day3 lv_month3 lv_year3 into lv_date6 separated by '.'.
      wa_input_1-budat = lv_date6.
      perform bdc_field       using 'BKPF-BUDAT'
                                     wa_input_1-budat.
    endif.
    perform bdc_field       using 'BKPF-MONAT'
                                  '5'.
    perform bdc_field       using 'BKPF-WAERS'
                                  wa_input_1-waers.
    perform bdc_field       using 'BKPF-XBLNR'
                                   wa_input_1-xblnr.
    perform bdc_field       using 'BKPF-BKTXT'
                                   wa_input_1-bktxt.
    perform bdc_field       using 'RF05A-AUGTX'
                                   wa_input_1-augxt.
    perform bdc_field       using 'FS006-DOCID'
                                  '*'.
    perform bdc_field       using 'RF05A-NEWBS'
                                   wa_input_1-newbs.
    perform bdc_field       using 'RF05A-NEWKO'
                                   wa_input_1-newko.
    perform bdc_dynpro      using 'SAPMF05A' '0300'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'BSEG-VALUT'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '=PA'.
    perform bdc_field       using 'BSEG-WRBTR'
                                   wa_input_1-wrbtr.
    if wa_input_1-valut is not initial.
      call function 'KCD_EXCEL_DATE_CONVERT'
        exporting
          excel_date  = wa_input_1-valut
          date_format = 'TMJ'
        importing
          sap_date    = lv_date3.

      lv_year    = lv_date3+0(4).
      lv_day     = lv_date3+6(2).
      lv_month   = lv_date3+4(2).
      concatenate lv_day lv_month lv_year into lv_date2 separated by '.'.
      wa_input_1-valut = lv_date2.
      perform bdc_field       using 'BSEG-VALUT'
                                    wa_input_1-valut.
    endif.
    perform bdc_dynpro      using 'SAPLKACB' '0002'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'COBL-GSBER'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '=ENTE'.
    perform bdc_field       using 'COBL-GSBER'
*                                  'nsk'.
                                  wa_input_1-gsber.
    clear lv_lines.
    delete it_input_2[] where sno <> wa_input_1-sno.
    describe table it_input_2[] lines lv_lines.
    if lv_lines > 1.
      read table it_input_2 into wa_input_2 with key sno = wa_input_1-sno.
      if sy-subrc eq 0.
        loop at it_input_2 into wa_input_2 where sno = wa_input_1-sno.
          clear lv_idx.
          lv_idx = sy-tabix.
          perform bdc_dynpro      using 'SAPMF05A' '0710'.
          perform bdc_field       using 'BDC_CURSOR'
                                        'RF05A-XPOS1(03)'.
          perform bdc_field       using 'BDC_OKCODE'
                                        '/00'.
          perform bdc_field       using 'RF05A-AGBUK'
                                          'BCLL'.
          perform bdc_field       using 'RF05A-AGKON'
                                         wa_input_2-agkon.
          perform bdc_field       using 'RF05A-AGKOA'
                                        'K'.
          perform bdc_field       using 'RF05A-XNOPS'
                                        'X'.
          perform bdc_field       using 'RF05A-XPOS1(01)'
                                        ''.
          perform bdc_field       using 'RF05A-XPOS1(03)'
                                        'X'.
          perform bdc_dynpro      using 'SAPMF05A' '0731'.
          perform bdc_field       using 'BDC_CURSOR'
                                        'RF05A-SEL02(01)'.
          if lv_lines <> lv_idx.
            perform bdc_field       using 'BDC_OKCODE'
                                          '=SLK'.
          else.
            perform bdc_field       using 'BDC_OKCODE'
                                          '=BS'.
          endif.
          perform bdc_field       using 'RF05A-SEL01(01)'
                                         wa_input_2-sel01.
          perform bdc_field       using 'RF05A-SEL02(01)'
                                          wa_input_2-sel02.
        endloop.
      endif.
    else.
      read table it_input_2 into wa_input_2 with key sno = wa_input_1-sno.
      perform bdc_dynpro      using 'SAPMF05A' '0710'.
      perform bdc_field       using 'BDC_CURSOR'
                                    'RF05A-XPOS1(03)'.
      perform bdc_field       using 'BDC_OKCODE'
                                    '/00'.
      perform bdc_field       using 'RF05A-AGBUK'
                                      'BCLL'.
      perform bdc_field       using 'RF05A-AGKON'
                                    wa_input_2-agkon.
      perform bdc_field       using 'RF05A-AGKOA'
                                    'K'.
      perform bdc_field       using 'RF05A-XNOPS'
                                    'X'.
      perform bdc_field       using 'RF05A-XPOS1(01)'
                                    ''.
      perform bdc_field       using 'RF05A-XPOS1(03)'
                                    'X'.
      perform bdc_dynpro      using 'SAPMF05A' '0731'.
      perform bdc_field       using 'BDC_CURSOR'
                                    'RF05A-SEL02(01)'.
      perform bdc_field       using 'BDC_OKCODE'
                                    '=SLK'.
      perform bdc_field       using 'RF05A-SEL01(01)'
                                    wa_input_2-sel01.
      perform bdc_field       using 'RF05A-SEL02(01)'
                                    wa_input_2-sel02.
    endif.
    perform bdc_dynpro      using 'SAPMF05A' '0700'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'RF05A-NEWBS'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '=BU'.
    perform bdc_field       using 'BKPF-XBLNR'
                                   wa_input_1-xblnr.
    perform bdc_field       using 'BKPF-BKTXT'
                                   wa_input_1-bktxt.
    call transaction 'F-51' using it_bdcdata
                             mode p_mode
                           update 'A'
                    messages into it_messages.
    read table it_messages into wa_messages with key  msgtyp =  'S'
                                                      msgid  = 'F5'
                                                      msgnr  = '312'.
    if sy-subrc = 0.
      call function 'FORMAT_MESSAGE'
        exporting
          id        = wa_messages-msgid
          lang      = sy-langu
          no        = wa_messages-msgnr
          v1        = wa_messages-msgv1
          v2        = wa_messages-msgv2
          v3        = wa_messages-msgv3
          v4        = wa_messages-msgv4
        importing
          msg       = gv_msg
        exceptions
          not_found = 1
          others    = 2.
      if sy-subrc <> 0.
* Implement suitable error handling here
      else.
        wa_output-sno = wa_input_1-sno.
        wa_output-text = gv_msg.
        append wa_output to it_output.
        clear wa_output.
      endif.
    else.
      loop at it_messages into wa_messages where msgtyp = 'E'.
        call function 'FORMAT_MESSAGE'
          exporting
            id        = wa_messages-msgid
            lang      = sy-langu
            no        = wa_messages-msgnr
            v1        = wa_messages-msgv1
            v2        = wa_messages-msgv2
            v3        = wa_messages-msgv3
            v4        = wa_messages-msgv4
          importing
            msg       = gv_msg
          exceptions
            not_found = 1
            others    = 2.
        if sy-subrc <> 0.
* Implement suitable error handling here
        else.
          wa_output-sno = wa_input_1-sno.
          wa_output-text = gv_msg.
          append wa_output to it_output.
          clear wa_output.
        endif.
*        IF  gv_msg is not INITIAL.
*           exit.
*          wa_output-sno = wa_input_1-sno.
*          wa_output-text = gv_msg.
*          APPEND wa_output TO it_output.
*          CLEAR wa_output.
*        ENDIF.
      endloop.
    endif.
*   endif.
  endloop.
  format color 3.
  write : / 'PAYMENT CLEARING DOCUMENT'.
  loop at it_output into wa_output.
    write : / wa_output-sno,wa_output-text.
  endloop.
*  break-point.
endform.
*&---------------------------------------------------------------------*
*&      Form  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_3341   text
*      -->P_3342   text
*----------------------------------------------------------------------*
form bdc_dynpro  using    value(p_0189)
                          value(p_0190).

  wa_bdcdata-program  = p_0189.
  wa_bdcdata-dynpro   = p_0190.
  wa_bdcdata-dynbegin = 'X'.
  append wa_bdcdata to it_bdcdata.
  clear wa_bdcdata.
endform.
*&---------------------------------------------------------------------*
*&      Form  BDC_FIELD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_3346   text
*      -->P_3347   text
*----------------------------------------------------------------------*
form bdc_field  using    value(p_0304)
                         value(p_0305).
  clear wa_bdcdata.
  wa_bdcdata-fnam = p_0304.
  wa_bdcdata-fval = p_0305.
  if  wa_bdcdata-fnam = 'BSEG-WRBTR'.
    condense wa_bdcdata-fval.
  endif.
  append wa_bdcdata to it_bdcdata.
  clear wa_bdcdata.
endform.
*&---------------------------------------------------------------------*
*&      Form  GENFILE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form genfile .
  clear : bdcval.
  loop at it_tab2 into wa_tab2 .
*    wa_bdc1-lifnr = wa_tab2-lifnr.
*    wa_bdc1-gsber = wa_tab2-gsber.
    bdcval = bdcval +  wa_tab2-dmbtr.
  endloop.

  sort it_tab2 by lifnr.


  count = 1.
*  date1 = '01.09.2022'.
  date1+0(2) = sy-datum+6(2).
  date1+2(1) = '.'.
  date1+3(2) = sy-datum+4(2).
  date1+5(1) = '.'.
  date1+6(4) = sy-datum+0(4).

  loop at it_tab2 into wa_tab2.
    if count eq 1.
      wa_input-bldat = date1.
      wa_input-blart = doctype.
      wa_input-bukrs  = '1000'.
      wa_input-budat = date1.
      wa_input-waers = 'INR'.
      wa_input-xblnr = 'PAYMENT CLEARING'.
      wa_input-bktxt = 'Payment clearing'.
      wa_input-augxt = 'Payment clearing via. ZPAYDOC'.
      wa_input-newbs = '50'.
      wa_input-newko = '13140'.
      wa_input-wrbtr = bdcval.
      wa_input-valut = date1.
      read table it_tab8 into wa_tab8 with key belnr = wa_tab2-belnr gjahr = wa_tab2-gjahr.
      if sy-subrc eq 0.
        wa_input-gsber = wa_tab8-gsber.
      endif.
    endif.
    wa_input-sno = 1.
    wa_input-agkon = wa_tab2-lifnr.
    wa_input-sel01 = wa_tab2-belnr.
    wa_input-sel02 = wa_tab2-belnr.
    collect wa_input into it_input.
    clear wa_input.
    count = count + 1.
  endloop.
  write : / 'f-51 excel file'.

  loop at it_input into wa_input.

    write : / wa_input-sno,wa_input-bldat,wa_input-blart,wa_input-bukrs,wa_input-budat,wa_input-waers,wa_input-xblnr,wa_input-bktxt,wa_input-augxt,
    wa_input-newbs,wa_input-newko,wa_input-wrbtr,wa_input-valut,wa_input-gsber,wa_input-agkon,wa_input-sel01,wa_input-sel02.
  endloop.
endform.
*&---------------------------------------------------------------------*
*&      Form  FORM1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form form1 .


  if p2 eq 'X'.
    if doctype is initial.
      message 'ENTER PAYMENT DOCUMNT TYPE' type 'E'.
    endif.
  endif.
  p_mode = 'N'.
  clear : it_zpayment,it_bsik,it_tab8.

  select * from zpayment into table it_zpayment where bukrs eq '1000' and appr_dt in appr_dt and aprusnam in login and paid ne 'X'.
  if sy-subrc ne 0.
    message 'NO APPROVED DATA FOUND' type 'E'.
  endif.
  if it_zpayment is not initial.
    select * from bsik into table it_bsik for all entries in it_zpayment where bukrs eq '1000' and lifnr in vendor and gjahr eq it_zpayment-gjahr
      and belnr eq it_zpayment-belnr and gsber in bus.
    if sy-subrc eq 0.
      select * from lfa1 into table it_lfa1 for all entries in it_bsik where lifnr eq it_bsik-lifnr.
      if sy-subrc eq 0.
        select * from bsid into table it_bsid for all entries in it_zpayment where bukrs eq '1000' and
          gjahr eq it_zpayment-gjahr  and belnr eq it_zpayment-belnr.
      endif.
    endif.
  endif.

  loop at it_bsik into wa_bsik.
    clear due_date.
    if wa_bsik-shkzg eq 'S'.
      wa_bsik-dmbtr = wa_bsik-dmbtr * ( - 1 ).
    endif.
    wa_tab8-lifnr = wa_bsik-lifnr.
    wa_tab8-dmbtr = wa_bsik-dmbtr.
    wa_tab8-belnr = wa_bsik-belnr.
    wa_tab8-gjahr = wa_bsik-gjahr.
    wa_tab8-budat = wa_bsik-budat.
    wa_tab8-bldat = wa_bsik-bldat.
    wa_tab8-xblnr = wa_bsik-xblnr.
    wa_tab8-blart = wa_bsik-blart.
    wa_tab8-shkzg = wa_bsik-shkzg.
    wa_tab8-zuonr = wa_bsik-zuonr.
    wa_tab8-sgtxt = wa_bsik-sgtxt.
    wa_tab8-gsber = wa_bsik-gsber.
    wa_tab8-mwskz = wa_bsik-mwskz.
    wa_tab8-zfbdt = wa_bsik-zfbdt.
    wa_tab8-zbd1t = wa_bsik-zbd1t.
    if wa_bsik-blart eq 'KE' or wa_bsik-blart eq 'KD' or wa_bsik-blart eq 'KG'.
      due_date = wa_bsik-zfbdt.
    else.
      due_date = wa_bsik-zfbdt + wa_bsik-zbd1t.
    endif.
    wa_tab8-due_date = due_date.
    select single * from lfa1 where lifnr eq wa_bsik-lifnr.
    if sy-subrc eq 0.
      wa_tab8-name1 = lfa1-name1.
      wa_tab8-ort01 = lfa1-ort01.
    endif.
    select single * from lfbk where lifnr  eq wa_bsik-lifnr.
    if sy-subrc eq 0.
      wa_tab8-bankl = lfbk-bankl.
      if wa_bsik-lifnr eq '0000014184'. "21.5.21
        if lfbk-bankn+0(18) = lfbk-koinh+0(18).
          wa_tab8-bankn = lfbk-koinh.
        else.
          wa_tab8-bankn = lfbk-bankn.
        endif.
      else.
        wa_tab8-bankn = lfbk-bankn.
      endif.
      select single * from bnka where banks eq 'IN' and bankl eq lfbk-bankl.
      if sy-subrc eq 0.
        wa_tab8-banka = bnka-banka.
        wa_tab8-brnch = bnka-brnch.
        wa_tab8-stras = bnka-stras.
        wa_tab8-ort01_b = bnka-ort01.
        wa_tab8-swift = bnka-swift.
      endif.
    endif.
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_bsik-belnr and gjahr = wa_bsik-gjahr.
    if sy-subrc eq 0.
      wa_tab8-usnam = bkpf-usnam.
    endif.
    select single * from lfb1 where lifnr eq wa_tab8-lifnr and bukrs eq '1000'.
    if sy-subrc eq 0.
      wa_tab8-mindk = lfb1-mindk.
    endif.
    if p1 eq 'X'.
      wa_tab8-chk1 = 'X'.
    endif.
    append wa_tab8 to it_tab8.
    clear wa_tab8.
  endloop.

*************CUSTOMER ***********************
  loop at it_bsid into wa_bsid.
    clear due_date.
    read table it_lfa1 into wa_lfa1 with key kunnr = wa_bsid-kunnr.
    if sy-subrc eq 0.
      if wa_bsid-shkzg eq 'S'.
        wa_bsid-dmbtr = wa_bsid-dmbtr * ( - 1 ).
      endif.
      wa_tab8-lifnr = wa_lfa1-lifnr.
      wa_tab8-kunnr = wa_bsid-kunnr.
      wa_tab8-dmbtr = wa_bsid-dmbtr.
      wa_tab8-belnr = wa_bsid-belnr.
      wa_tab8-gjahr = wa_bsid-gjahr.
      wa_tab8-budat = wa_bsid-budat.
      wa_tab8-bldat = wa_bsid-bldat.
      wa_tab8-xblnr = wa_bsid-xblnr.
      wa_tab8-blart = wa_bsid-blart.
      wa_tab8-shkzg = wa_bsid-shkzg.
      wa_tab8-zuonr = wa_bsid-zuonr.
      wa_tab8-sgtxt = wa_bsid-sgtxt.
      wa_tab8-gsber = wa_bsid-gsber.
      wa_tab8-mwskz = wa_bsid-mwskz.
      wa_tab8-zfbdt = wa_bsid-zfbdt.
      wa_tab8-zbd1t = wa_bsid-zbd1t.
      if wa_bsid-blart eq 'KE' or wa_bsid-blart eq 'KD' or wa_bsid-blart eq 'KG'.
        due_date = wa_bsid-zfbdt.
      else.
        due_date = wa_bsid-zfbdt + wa_bsid-zbd1t.
      endif.
      wa_tab8-due_date = due_date.
      select single * from lfa1 where lifnr eq wa_tab8-lifnr.
      if sy-subrc eq 0.
        wa_tab8-name1 = lfa1-name1.
        wa_tab8-ort01 = lfa1-ort01.
      endif.
      select single * from lfbk where lifnr  eq wa_tab8-lifnr.
      if sy-subrc eq 0.
        wa_tab8-bankl = lfbk-bankl.
        wa_tab8-bankn = lfbk-bankn.
        select single * from bnka where banks eq 'IN' and bankl eq lfbk-bankl.
        if sy-subrc eq 0.
          wa_tab8-banka = bnka-banka.
          wa_tab8-brnch = bnka-brnch.
          wa_tab8-stras = bnka-stras.
          wa_tab8-ort01_b = bnka-ort01.
          wa_tab8-swift = bnka-swift.
        endif.
      endif.
      select single * from bkpf where bukrs eq '1000' and belnr eq wa_bsid-belnr and gjahr = wa_bsid-gjahr.
      if sy-subrc eq 0.
        wa_tab8-usnam = bkpf-usnam.
      endif.
      select single * from lfb1 where lifnr eq wa_tab8-lifnr and bukrs eq '1000'.
      if sy-subrc eq 0.
        wa_tab8-mindk = lfb1-mindk.
      endif.
      if p1 eq 'X'.
        wa_tab8-chk1 = 'X'.
      endif.
      append wa_tab8 to it_tab8.
      clear wa_tab8.
    endif.
  endloop.

  loop at it_tab8 into wa_tab8.
    if f2 eq 'X'.
      if wa_tab8-bankl+0(4) eq 'HDFC'.
      else.
        delete it_tab8 where bankl eq wa_tab8-bankl.
      endif.
    elseif f3 eq 'X'.
      if wa_tab8-bankl+0(4) eq 'HDFC'.
        delete it_tab8 where bankl eq wa_tab8-bankl.
      endif.
    endif.
  endloop.
*******************************************

  wa_fieldcat-fieldname = 'CHK1'.
  wa_fieldcat-seltext_l = 'APPROVE'.
  wa_fieldcat-checkbox = 'X'.
  wa_fieldcat-edit = 'X'.
  append wa_fieldcat to fieldcat.
  clear wa_fieldcat.

  wa_fieldcat-fieldname = 'BELNR'.
  wa_fieldcat-seltext_l = 'DOC_NO'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'GJAHR'.
  wa_fieldcat-seltext_l = 'YEAR'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DUE_DATE'.
  wa_fieldcat-seltext_l = 'DUE DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DMBTR'.
  wa_fieldcat-seltext_l = 'AMOUNT'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'MINDK'.
  wa_fieldcat-seltext_l = 'MSME'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'LIFNR'.
  wa_fieldcat-seltext_l = 'VENDOR CODE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'NAME1'.
  wa_fieldcat-seltext_l = 'VENDOR NAME'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ORT01'.
  wa_fieldcat-seltext_l = 'LOCATION'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'KUNNR'.
  wa_fieldcat-seltext_l = 'CUSTOMER CODE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BANKL'.
  wa_fieldcat-seltext_l = 'BANK KEY'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BANKN'.
  wa_fieldcat-seltext_l = 'BANK ACCOUNT'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'SWIFT'.
  wa_fieldcat-seltext_l = 'BANK RTGS/SWIFT CODE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BANKA'.
  wa_fieldcat-seltext_l = 'BANK NAME'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BRNCH'.
  wa_fieldcat-seltext_l = 'BANK BRANCH'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'STRAS'.
  wa_fieldcat-seltext_l = 'BANK STREET'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ORT01_B'.
  wa_fieldcat-seltext_l = 'BANK CITY'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'GSBER'.
  wa_fieldcat-seltext_l = 'BUS AREA'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'USNAM'.
  wa_fieldcat-seltext_l = 'USER'.
  append wa_fieldcat to fieldcat.





*  WA_FIELDCAT-fieldname = ''.
*  WA_FIELDCAT-seltext_L = 'DOC_NO'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

  wa_fieldcat-fieldname = 'ZBD1T'.
  wa_fieldcat-seltext_l = 'PAY TERM'.
  append wa_fieldcat to fieldcat.



  wa_fieldcat-fieldname = 'MWSKZ'.
  wa_fieldcat-seltext_l = 'TAX CODE'.
  append wa_fieldcat to fieldcat.

*  WA_FIELDCAT-fieldname = 'SHKZG'.
*  WA_FIELDCAT-seltext_L = 'TYPE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

  wa_fieldcat-fieldname = 'BUDAT'.
  wa_fieldcat-seltext_l = 'POSTING DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BLDAT'.
  wa_fieldcat-seltext_l = 'DOC DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'XBLNR'.
  wa_fieldcat-seltext_l = 'DOC'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BLART'.
  wa_fieldcat-seltext_l = 'TYPE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ZUONR'.
  wa_fieldcat-seltext_l = 'TYPE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'SGTXT'.
  wa_fieldcat-seltext_l = 'TEXT'.
  append wa_fieldcat to fieldcat.

  layout-zebra = 'X'.
  layout-colwidth_optimize = 'X'.
  layout-window_titlebar  = 'VENDOR DUES'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM'
      i_callback_top_of_page  = 'TOP'
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = layout
      it_fieldcat             = fieldcat
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
*     IT_SORT                 =
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
*     IS_VARIANT              =
*     IT_EVENTS               =
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    tables
      t_outtab                = it_tab8
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  clear : fieldcat,wa_fieldcat, layout.

endform.
*&---------------------------------------------------------------------*
*&      Form  FORMAT1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form format1 .
  loop at it_tab1 into wa_tab1.
    clear: doc1,doc2.
*    WRITE : / wa_tab1-lifnr,wa_tab1-dmbtr.
    wa_tab2-lifnr = wa_tab1-lifnr.
    wa_tab2-belnr = wa_tab1-belnr.
    wa_tab2-gjahr = wa_tab1-gjahr.
    wa_tab2-dmbtr = wa_tab1-dmbtr.
    if wa_tab1-dmbtr gt 200000.
      wa_tab2-typ = 'RTGS'.
    else.
      wa_tab2-typ = 'NEFT'.
    endif.

*    concatenate '''' '06382080000012' into doc1..
    wa_tab2-acct_no = '''06382080000012'.
*    wa_tab2-acct_no = doc1.
    wa_tab2-ind = 'M'.
    wa_tab2-comp1 = 'BLUECROSS'.
    wa_tab2-comp2 = 'CMSPAY'.
    d1 = sy-datum+6(2).
    d2 = sy-datum+4(2).
    d3 = sy-datum+2(2).
    d4 = sy-datum+0(4).
    write : / 'DATE',d1,d2,d3.
    concatenate d1 d2 d3 '21' count into wa_tab2-ref1.
    concatenate d1 '/' d2 '/' d4 into wa_tab2-sdate1.
    concatenate d1 '/' d2 '/' d4 into wa_tab2-sdate2.

    wa_tab2-ref2 = wa_tab2-sdate.
    wa_tab2-ref3 = '  '.

    wa_tab2-chk1 = 'X'.

    read table it_tab8 into wa_tab8 with key lifnr = wa_tab1-lifnr.
    if sy-subrc eq 0.

*      IF wa_tab8-swift NE '           '.
*        wa_tab2-bankl = wa_tab8-swift.
*      ELSE.
*        wa_tab2-bankl = wa_tab8-bankl.  "bank key
*      ENDIF.

      wa_tab2-bankl = wa_tab8-bankl.  "bank key  "17.6.22
      if wa_tab2-bankl+0(4) eq 'KKBK'.
        wa_tab2-typ = 'IFT'.
      endif.

*      WA_TAB2-REFDATE1 = SY-DATUM.

      select single * from bnka where banks eq 'IN' and bankl eq wa_tab2-bankl.
      if sy-subrc eq 0.
        wa_tab2-ref4 = bnka-banka.
      endif.
      concatenate '''' wa_tab8-bankn into doc2.
      wa_tab2-bankn = doc2.
      wa_tab2-name1 = wa_tab8-name1.
      wa_tab2-ort01 = wa_tab8-ort01.
*      WA_TAB2-EMAIL = 's.sharma@bluecrosslabs.com'.
      wa_tab2-email = email.
      wa_tab2-loc = '   '.
      wa_tab2-ploc = '   '.
      wa_tab2-inst1 = '   '.
      wa_tab2-addr1 = '   '.
      wa_tab2-addr2 = '   '.
      wa_tab2-addr3 = '   '.
      wa_tab2-addr4 = '   '.

      wa_tab2-a1 = '  '.
      wa_tab2-a2 = ' '.
      wa_tab2-a3 = '  '.
      wa_tab2-a4 = '  '.
      wa_tab2-a5 = '  '.
      wa_tab2-a6 = '  '.
      wa_tab2-a7 = '  '.
      wa_tab2-a8 = '  '.
      wa_tab2-a9 = '  '.
      wa_tab2-a10 = '  '.
      wa_tab2-a11 = '  '.
      wa_tab2-a12 = '  '.
      wa_tab2-a13 = '  '.
      wa_tab2-a14 = '  '.
      wa_tab2-a15 = '  '.
      wa_tab2-a16 = '  '.
      wa_tab2-a17 = '  '.
      wa_tab2-a18 = '  '.
      wa_tab2-a19 = '  '.
      wa_tab2-a20 = '  '.
      wa_tab2-a21 = '  '.
      wa_tab2-a22 = '  '.
      wa_tab2-a23 = '  '.
      wa_tab2-a24 = '  '.
      wa_tab2-a25 = '  '.
      wa_tab2-a26 = '  '.
      wa_tab2-a27 = '  '.
      wa_tab2-a28 = '  '.

    endif.

    collect wa_tab2 into it_tab2.
    clear wa_tab2.
    count = count + 1.
  endloop.

*  WA_FIELDCAT1-FIELDNAME = 'CHK1'.
*  WA_FIELDCAT1-SELTEXT_L = 'APPROVE'.
*  WA_FIELDCAT1-CHECKBOX = 'X'.
*  WA_FIELDCAT1-EDIT = 'X'.
*  APPEND WA_FIELDCAT1 TO FIELDCAT1.
*  CLEAR WA_FIELDCAT1.



  wa_fieldcat1-fieldname = 'COMP1'.
  wa_fieldcat1-seltext_l = 'Client_Code'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'COMP2'.
  wa_fieldcat1-seltext_l = 'Product_Code'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'TYP'.
  wa_fieldcat1-seltext_l = 'Payment_Type'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'REF1'.
  wa_fieldcat1-seltext_l = 'Payment_Ref_No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'SDATE1'.
  wa_fieldcat1-seltext_l = 'Payment_Date'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'SDATE2'.
  wa_fieldcat1-seltext_l = 'Instrument_Date'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ACCT_NO'.
  wa_fieldcat1-seltext_l = 'Dr_Ac_No'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'DMBTR'.
  wa_fieldcat1-seltext_l = 'Amount'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'IND'.
  wa_fieldcat1-seltext_l = 'Bank_Code_Indicator'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'REF3'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Code'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'NAME1'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Name'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'REF4'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Bank'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BANKL'.
  wa_fieldcat1-seltext_l = 'IFSC_CODE'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BANKN'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Acc_No'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'LOC'.
  wa_fieldcat1-seltext_l = 'Location'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'PLOC'.
  wa_fieldcat1-seltext_l = 'print_Location'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'INST1'.
  wa_fieldcat1-seltext_l = 'Instrument_Number'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ADDR1'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Address_1'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ADDR2'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Address_2'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ADDR3'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Address_3'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ADDR4'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Address_4'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.



  wa_fieldcat1-fieldname = 'EMAIL'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Email'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A1'.
  wa_fieldcat1-seltext_l = 'Beneficiary_Mobile'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A2'.
  wa_fieldcat1-seltext_l = 'Debit_Narration'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A3'.
  wa_fieldcat1-seltext_l = 'Credit_Narration'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

*  WA_FIELDCAT1-FIELDNAME = 'A4'.
*  WA_FIELDCAT1-SELTEXT_L = 'Credit_Narration'.
*  APPEND WA_FIELDCAT1 TO FIELDCAT1.
*  CLEAR WA_FIELDCAT1.

  wa_fieldcat1-fieldname = 'A5'.
  wa_fieldcat1-seltext_l = 'Payment Details 1'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A6'.
  wa_fieldcat1-seltext_l = 'Payment Details 2'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A7'.
  wa_fieldcat1-seltext_l = 'Payment Details 3'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A8'.
  wa_fieldcat1-seltext_l = 'Payment Details 4'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A9'.
  wa_fieldcat1-seltext_l = 'Enrichment_1'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A10'.
  wa_fieldcat1-seltext_l = 'Enrichment_2'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A11'.
  wa_fieldcat1-seltext_l = 'Enrichment_3'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A12'.
  wa_fieldcat1-seltext_l = 'Enrichment_4'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A13'.
  wa_fieldcat1-seltext_l = 'Enrichment_5'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A14'.
  wa_fieldcat1-seltext_l = 'Enrichment_6'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A15'.
  wa_fieldcat1-seltext_l = 'Enrichment_7'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A16'.
  wa_fieldcat1-seltext_l = 'Enrichment_8'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A17'.
  wa_fieldcat1-seltext_l = 'Enrichment_9'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A18'.
  wa_fieldcat1-seltext_l = 'Enrichment_10'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A19'.
  wa_fieldcat1-seltext_l = 'Enrichment_11'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A20'.
  wa_fieldcat1-seltext_l = 'Enrichment_12'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A21'.
  wa_fieldcat1-seltext_l = 'Enrichment_13'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A22'.
  wa_fieldcat1-seltext_l = 'Enrichment_14'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A23'.
  wa_fieldcat1-seltext_l = 'Enrichment_15'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A24'.
  wa_fieldcat1-seltext_l = 'Enrichment_16'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A25'.
  wa_fieldcat1-seltext_l = 'Enrichment_17'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A26'.
  wa_fieldcat1-seltext_l = 'Enrichment_18'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A27'.
  wa_fieldcat1-seltext_l = 'Enrichment_19'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A28'.
  wa_fieldcat1-seltext_l = 'Enrichment_20'.
  wa_fieldcat1-edit = 'X'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.



  layout1-zebra = 'X'.
  layout1-colwidth_optimize = 'X'.
  layout1-window_titlebar  = 'SAVE TO UPDATE THE DATA'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM1'
      i_callback_top_of_page  = 'TOP1'
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = layout1
      it_fieldcat             = fieldcat1
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
*     IT_SORT                 =
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
*     IS_VARIANT              =
*     IT_EVENTS               =
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    tables
      t_outtab                = it_tab2
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  clear : fieldcat1, layout1.

*  MESSAGE 'TAKE A PRINTOUT & SAVE DATA' TYPE 'I'.
  leave to screen 0.
endform.
*&---------------------------------------------------------------------*
*&      Form  FORMAT2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form format2 .
  loop at it_tab1 into wa_tab1.
    read table it_tab8 into wa_tab8 with key lifnr = wa_tab1-lifnr.
    if sy-subrc eq 0.
      wa_tab2-lifnr = wa_tab1-lifnr.
      wa_tab2-bankl = wa_tab8-bankl.  "bank key  "17.6.22

      if wa_tab2-bankl+0(4) eq 'HDFC'.
        clear: doc1,doc2.
*    WRITE : / wa_tab1-lifnr,wa_tab1-dmbtr.
*        wa_tab2-sgtxt = wa_tab8-sgtxt.
        select single * from bkpf where bukrs eq '1000' and belnr = wa_tab1-belnr and gjahr = wa_tab1-gjahr.
        if sy-subrc eq 0.
          wa_tab2-sgtxt = bkpf-bktxt.
        endif.
        wa_tab2-lifnr = wa_tab1-lifnr.
        wa_tab2-belnr = wa_tab1-belnr.
        wa_tab2-gjahr = wa_tab1-gjahr.
        wa_tab2-dmbtr = wa_tab1-dmbtr.
        if wa_tab1-dmbtr gt 200000.
          wa_tab2-typ = 'RTGS'.
        else.
          wa_tab2-typ = 'NEFT'.
        endif.

*    concatenate '''' '06382080000012' into doc1..
        wa_tab2-acct_no = '''06382080000012'.
*    wa_tab2-acct_no = doc1.
        wa_tab2-ind = 'M'.
        wa_tab2-comp1 = 'BLUECROSS'.
        wa_tab2-comp2 = 'CMSPAY'.
        d1 = sy-datum+6(2).
        d2 = sy-datum+4(2).
        d3 = sy-datum+2(2).
        d4 = sy-datum+0(4).
        write : / 'DATE',d1,d2,d3.
*        concatenate d1 d2 d3 '21' count into wa_tab2-ref1.
        concatenate d1 '/' d2 '/' d4 into wa_tab2-sdate1.
        concatenate d1 '/' d2 '/' d4 into wa_tab2-sdate2.

        wa_tab2-ref2 = wa_tab2-sdate.
        wa_tab2-ref3 = '  '.

        wa_tab2-chk1 = 'X'.

*    read table it_tab8 into wa_tab8 with key lifnr = wa_tab1-lifnr.
*    if sy-subrc eq 0.
*      wa_tab2-bankl = wa_tab8-bankl.  "bank key  "17.6.22
*        if wa_tab2-bankl+0(4) eq 'KKBK'.
*          wa_tab2-typ = 'IFT'.
*        endif.

*      WA_TAB2-REFDATE1 = SY-DATUM.

        select single * from bnka where banks eq 'IN' and bankl eq wa_tab2-bankl.
        if sy-subrc eq 0.
          wa_tab2-ref4 = bnka-banka.
        endif.
        concatenate '''' wa_tab8-bankn into doc2.
        wa_tab2-bankn = doc2.
        wa_tab2-name1 = wa_tab8-name1.
        wa_tab2-ort01 = wa_tab8-ort01.
*      WA_TAB2-EMAIL = 's.sharma@bluecrosslabs.com'.
        wa_tab2-email = email.



        collect wa_tab2 into it_tab2.
        clear wa_tab2.
        count = count + 1.
      endif.
    endif.
  endloop.

*  WA_FIELDCAT1-FIELDNAME = 'CHK1'.
*  WA_FIELDCAT1-SELTEXT_L = 'APPROVE'.
*  WA_FIELDCAT1-CHECKBOX = 'X'.
*  WA_FIELDCAT1-EDIT = 'X'.
*  APPEND WA_FIELDCAT1 TO FIELDCAT1.
*  CLEAR WA_FIELDCAT1.



*  wa_fieldcat1-fieldname = 'COMP1'.
*  wa_fieldcat1-seltext_l = 'Client_Code'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'COMP2'.
*  wa_fieldcat1-seltext_l = 'Product_Code'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'TYP'.
*  wa_fieldcat1-seltext_l = 'Payment_Type'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*

*
*  wa_fieldcat1-fieldname = 'SDATE1'.
*  wa_fieldcat1-seltext_l = 'Payment_Date'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'SDATE2'.
*  wa_fieldcat1-seltext_l = 'Instrument_Date'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'ACCT_NO'.
*  wa_fieldcat1-seltext_l = 'Dr_Ac_No'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'NAME1'.
  wa_fieldcat1-seltext_l = 'NAME'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BANKN'.
  wa_fieldcat1-seltext_l = 'Credit ACCOUNT NO'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'DMBTR'.
  wa_fieldcat1-seltext_l = 'AMOUNT'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'REF1'.
  wa_fieldcat1-seltext_l = 'Ref_No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'LIFNR'.
  wa_fieldcat1-seltext_l = 'Vendor Code'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BELNR'.
  wa_fieldcat1-seltext_l = 'Doc No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'SGTXT'.
  wa_fieldcat1-seltext_l = 'Narration'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'A2'.
  wa_fieldcat1-seltext_l = 'UTR No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'IND'.
*  wa_fieldcat1-seltext_l = 'Bank_Code_Indicator'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'REF3'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Code'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.



*  wa_fieldcat1-fieldname = 'REF4'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Bank'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'BANKL'.
*  wa_fieldcat1-seltext_l = 'IFSC_CODE'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*
*
*  wa_fieldcat1-fieldname = 'LOC'.
*  wa_fieldcat1-seltext_l = 'Location'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'PLOC'.
*  wa_fieldcat1-seltext_l = 'print_Location'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'INST1'.
*  wa_fieldcat1-seltext_l = 'Instrument_Number'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR1'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_1'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR2'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_2'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR3'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_3'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR4'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_4'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'EMAIL'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Email'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'A1'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Mobile'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'A2'.
*  wa_fieldcat1-seltext_l = 'Debit_Narration'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'A3'.
*  wa_fieldcat1-seltext_l = 'Credit_Narration'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.








  layout1-zebra = 'X'.
  layout1-colwidth_optimize = 'X'.
  layout1-window_titlebar  = 'SAVE TO UPDATE THE DATA'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM1'
      i_callback_top_of_page  = 'TOP1'
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = layout1
      it_fieldcat             = fieldcat1
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
*     IT_SORT                 =
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
*     IS_VARIANT              =
*     IT_EVENTS               =
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    tables
      t_outtab                = it_tab2
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  clear : fieldcat1, layout1.

*  MESSAGE 'TAKE A PRINTOUT & SAVE DATA' TYPE 'I'.
  leave to screen 0.
endform.
*&---------------------------------------------------------------------*
*&      Form  FORMAT3
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form format3 .
  clear : count.
  count = 1.
  loop at it_tab1 into wa_tab1.
    read table it_tab8 into wa_tab8 with key lifnr = wa_tab1-lifnr.
    if sy-subrc eq 0.
      wa_tab2-count = count.
      pack wa_tab2-count to wa_tab2-count.
      condense  wa_tab2-count.
      wa_tab2-lifnr = wa_tab1-lifnr.
      wa_tab2-bankl = wa_tab8-bankl.  "bank key  "17.6.22

      if wa_tab2-bankl+0(4) ne 'HDFC'.
        clear: doc1,doc2.
*    WRITE : / wa_tab1-lifnr,wa_tab1-dmbtr.
        wa_tab2-lifnr = wa_tab1-lifnr.
        wa_tab2-belnr = wa_tab1-belnr.
        wa_tab2-gjahr = wa_tab1-gjahr.
        wa_tab2-dmbtr = wa_tab1-dmbtr.
        if wa_tab1-dmbtr gt 200000.
          wa_tab2-typ = 'RTGS'.
        else.
          wa_tab2-typ = 'NEFT'.
        endif.
*        wa_tab2-sgtxt = wa_tab8-sgtxt.
        select single * from bkpf where bukrs eq '1000' and belnr eq wa_tab1-belnr and gjahr eq wa_tab1-gjahr.
        if sy-subrc eq 0.
          wa_tab2-sgtxt = bkpf-bktxt.
        endif.
*    concatenate '''' '06382080000012' into doc1..
        wa_tab2-acct_no = '''00052320001591'.
        wa_tab2-acct_no1 = '''00052320001591'.
*    wa_tab2-acct_no = doc1.
        wa_tab2-ind = '2'.
        wa_tab2-comp1 = '''0005'.
        wa_tab2-comp2 = '''11'.
        wa_tab2-comp3 = '''11'.
        d1 = sy-datum+6(2).
        d2 = sy-datum+4(2).
        d3 = sy-datum+2(2).
        d4 = sy-datum+0(4).
        write : / 'DATE',d1,d2,d3.
        concatenate d1 d2 d3 '21' count into wa_tab2-ref1.
        concatenate d1 '-' d2 '-' d4 into wa_tab2-sdate1.
        concatenate d1 '/' d2 '/' d4 into wa_tab2-sdate2.

        wa_tab2-ref2 = wa_tab2-sdate.
        wa_tab2-ref3 = '  '.

        wa_tab2-chk1 = 'X'.

*    read table it_tab8 into wa_tab8 with key lifnr = wa_tab1-lifnr.
*    if sy-subrc eq 0.
*      wa_tab2-bankl = wa_tab8-bankl.  "bank key  "17.6.22
*        if wa_tab2-bankl+0(4) eq 'KKBK'.
*          wa_tab2-typ = 'IFT'.
*        endif.

*      WA_TAB2-REFDATE1 = SY-DATUM.

*        select single * from bnka where banks eq 'IN' and bankl eq wa_tab2-bankl.
*        if sy-subrc eq 0.
*          wa_tab2-ref4 = bnka-banka.
*        endif.
        wa_tab2-ref4 = 'BLUECROSS LABORATORIES PVT LTD'.
        concatenate '''' wa_tab8-bankn into doc2.
        wa_tab2-bankn = doc2.
        wa_tab2-name1 = wa_tab8-name1.
        wa_tab2-ort01 = wa_tab8-ort01.
*      WA_TAB2-EMAIL = 's.sharma@bluecrosslabs.com'.
        wa_tab2-email = email.



        collect wa_tab2 into it_tab2.
        clear wa_tab2.
        count = count + 1.
      endif.
    endif.
  endloop.

*  WA_FIELDCAT1-FIELDNAME = 'CHK1'.
*  WA_FIELDCAT1-SELTEXT_L = 'APPROVE'.
*  WA_FIELDCAT1-CHECKBOX = 'X'.
*  WA_FIELDCAT1-EDIT = 'X'.
*  APPEND WA_FIELDCAT1 TO FIELDCAT1.
*  CLEAR WA_FIELDCAT1.




*

*
*  wa_fieldcat1-fieldname = 'TYP'.
*  wa_fieldcat1-seltext_l = 'Payment_Type'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'REF1'.
*  wa_fieldcat1-seltext_l = 'Payment_Ref_No.'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'SDATE1'.
*  wa_fieldcat1-seltext_l = 'Payment_Date'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'SDATE2'.
*  wa_fieldcat1-seltext_l = 'Instrument_Date'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.



  wa_fieldcat1-fieldname = 'COUNT'.
  wa_fieldcat1-seltext_l = 'Sr. No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'DMBTR'.
  wa_fieldcat1-seltext_l = 'Amt'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'SDATE1'.
  wa_fieldcat1-seltext_l = 'Date'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'COMP1'.
  wa_fieldcat1-seltext_l = 'Br. Code'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'COMP2'.
  wa_fieldcat1-seltext_l = '11'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ACCT_NO'.
  wa_fieldcat1-seltext_l = 'Debit A/c No'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'REF4'.
  wa_fieldcat1-seltext_l = 'Debit A/c Name'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BANKL'.
  wa_fieldcat1-seltext_l = 'IFSC_CODE'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'ACCT_NO1'.
  wa_fieldcat1-seltext_l = 'Debit A/c No.'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'COMP3'.
  wa_fieldcat1-seltext_l = '11'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BANKN'.
  wa_fieldcat1-seltext_l = 'Credit A/c No'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'NAME1'.
  wa_fieldcat1-seltext_l = 'Credit A/c Name'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'BANKN'.
*  wa_fieldcat1-seltext_l = 'Credit ACCOUNT NO'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'DMBTR'.
*  wa_fieldcat1-seltext_l = 'AMOUNT'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'LIFNR'.
  wa_fieldcat1-seltext_l = 'Payment'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'IND'.
  wa_fieldcat1-seltext_l = '2'.
  wa_fieldcat1-edit = 'X'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'BELNR'.
  wa_fieldcat1-seltext_l = 'Doc No.'.
  wa_fieldcat1-edit = 'X'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.

  wa_fieldcat1-fieldname = 'SGTXT'.
  wa_fieldcat1-seltext_l = 'Narration'.
*  wa_fieldcat1-edit = 'X'.
  append wa_fieldcat1 to fieldcat1.
  clear wa_fieldcat1.



*
*
*
*
*
*  wa_fieldcat1-fieldname = 'LOC'.
*  wa_fieldcat1-seltext_l = 'Location'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'PLOC'.
*  wa_fieldcat1-seltext_l = 'print_Location'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'INST1'.
*  wa_fieldcat1-seltext_l = 'Instrument_Number'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR1'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_1'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR2'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_2'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR3'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_3'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'ADDR4'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Address_4'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'EMAIL'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Email'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.

*  wa_fieldcat1-fieldname = 'A1'.
*  wa_fieldcat1-seltext_l = 'Beneficiary_Mobile'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'A2'.
*  wa_fieldcat1-seltext_l = 'Debit_Narration'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.
*
*  wa_fieldcat1-fieldname = 'A3'.
*  wa_fieldcat1-seltext_l = 'Credit_Narration'.
*  append wa_fieldcat1 to fieldcat1.
*  clear wa_fieldcat1.








  layout1-zebra = 'X'.
  layout1-colwidth_optimize = 'X'.
  layout1-window_titlebar  = 'SAVE TO UPDATE THE DATA'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM1'
      i_callback_top_of_page  = 'TOP1'
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = layout1
      it_fieldcat             = fieldcat1
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
*     IT_SORT                 =
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
*     IS_VARIANT              =
*     IT_EVENTS               =
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    tables
      t_outtab                = it_tab2
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  clear : fieldcat1, layout1.

*  MESSAGE 'TAKE A PRINTOUT & SAVE DATA' TYPE 'I'.
  leave to screen 0.
endform.

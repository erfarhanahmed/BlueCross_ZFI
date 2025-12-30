*&---------------------------------------------------------------------*
*& Include          ZBCLL_R0001_TOP
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
* Program Name         : ZBCLL_R0001                                   *
* Technical Consultant : Shahin Anjum                                  *
* Functional Consultant: Christina Fernandes                           *
* Date of Creation     : 21-Sept-2022                                  *
* Transport Request No : BCDK931705                                    *
*  Description         : Vendor Invoice Upload                         *
*&---------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 08-Nov-2022                                *
*  Change Request Number  : BCDK931939                                 *
*  Reason of Modification : Business Area & Business Place Mapping     *
*                           Validation & TDS Roundoff Changes          *
*----------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&  Include           ZBCLL_R0001_TOP
*&---------------------------------------------------------------------*

REPORT zbcll_r0001.

"Declaration of Str - 1
TYPES: BEGIN OF st_data,
         ser_no              TYPE i,
         inv_date            TYPE sy-datum,
         post_date           TYPE sy-datum,
         doc_type            TYPE blart,
         ref                 TYPE xblnr1,
         post_key            TYPE bschl,
         vend_code           TYPE lifnr,
         bill_amt            TYPE WRBTR,
         cal_tax             TYPE xmwst,
         bus_place           TYPE bupla,
         sec_code            TYPE secco,
         text                TYPE sgtxt,
         gl_code             TYPE hkont,
         pay_terms           TYPE dzterm,
         disc_base           TYPE skfbt,
         with_tax_code       TYPE wt_withcd,
         with_tax_base_value TYPE wt_bs1,
         amount              TYPE WRBTR,
         tax_code            TYPE mwskz,
         bus_area            TYPE gsber,
         bus_place2          TYPE bupla,
         cost_center         TYPE kostl,
         qty                 TYPE menge_d,
         uom                 TYPE meins,
         hsn                 TYPE j_1ig_hsn_sac,
         assignment          TYPE dzuonr,
         text2               TYPE sgtxt,
       END OF st_data,
       tt_data TYPE TABLE OF st_data WITH EMPTY KEY.

"Declaration of Str - 2
TYPES: BEGIN OF st_excel,
         col1  TYPE char50,
         col2  TYPE char50,
         col3  TYPE char50,
         col4  TYPE char50,
         col5  TYPE char50,
         col6  TYPE char50,
         col7  TYPE char50,
         col8  TYPE char50,
         col9  TYPE char50,
         col10 TYPE char50,
         col11 TYPE char50,
         col12 TYPE char50,
         col13 TYPE char50,
         col14 TYPE char50,
         col15 TYPE char50,
         col16 TYPE char50,
         col17 TYPE char50,
         col18 TYPE char50,
         col19 TYPE char50,
         col20 TYPE char50,
         col21 TYPE char50,
         col22 TYPE char50,
         col23 TYPE char50,
         col24 TYPE char50,
         col25 TYPE char50,
         col26 TYPE char50,
         col27 TYPE char50,
       END OF st_excel.

"Declaration of Str - 3
TYPES: BEGIN OF st_msg,
         icon                TYPE c LENGTH 4,
         ser_no              TYPE i,
         inv_date            TYPE sy-datum,
         post_date           TYPE sy-datum,
         doc_type            TYPE blart,
         ref                 TYPE xblnr1,
         post_key            TYPE bschl,
         vend_code           TYPE newko,
         bill_amt            TYPE bapiaccr09-amt_doccur,
         cal_tax             TYPE xmwst,
         bus_place           TYPE bupla,
         sec_code            TYPE secco,
         text                TYPE sgtxt,
         gl_code             TYPE hkont,
         pay_terms           TYPE dzterm,
         disc_base           TYPE skfbt,
         with_tax_code       TYPE wt_withcd,
         with_tax_base_value TYPE wt_bs1,
         amount              TYPE bapiaccr09-amt_doccur,
         tax_code            TYPE mwskz,
         bus_area            TYPE gsber,
         bus_place2          TYPE bupla,
         cost_center         TYPE kostl,
         qty                 TYPE menge_d,
         uom                 TYPE meins,
         hsn                 TYPE j_1ig_hsn_sac,
         assignment          TYPE dzuonr,
         text2               TYPE sgtxt,
         msg                 TYPE c LENGTH 100,
         msg_typ             TYPE c,
         doc_no              TYPE bkpf-belnr,
       END OF st_msg.
"===========================================================================
"Declaration for With TAX.
TYPES: BEGIN OF ty_lfbw,
         lifnr     TYPE lifnr,
         bukrs     TYPE bukrs,
         witht     TYPE witht,
         wt_withcd TYPE wt_withcd,
       END OF ty_lfbw,
       tt_lfbw TYPE TABLE OF ty_lfbw WITH EMPTY KEY.

DATA : gt_lfbw  TYPE TABLE OF ty_lfbw,
       lv_count TYPE char1.

DATA : fnam TYPE fnam_____4.

DATA: lv_mode type c,
      lv_update type c,
      lv_datei type c LENGTH 10,
      lv_datep type c LENGTH 10,
      lv_amount type c LENGTH 23,
      lv_index1 type sy-tabix.
"============================================================================


"Data Declarations
DATA: gt_data         TYPE TABLE OF st_data,
      gt_data_c       TYPE TABLE OF st_data,
      gs_data_c       TYPE  st_data,
      gt_excel        TYPE TABLE OF st_excel,
      gt_tab          TYPE TABLE OF alsmex_tabline,
      gt_tax          TYPE TABLE OF rtax1u15,
      gt_gst          TYPE TABLE OF j_1it030k,
      gt_msg          TYPE TABLE OF st_msg,
      gt_export       TYPE TABLE OF st_msg,
      gs_data         TYPE          st_data,
      gs_variant      TYPE          disvariant,
      gs_tax          TYPE          rtax1u15,
      net_amt         TYPE          bapiaccr09-amt_doccur,
      tds_amt         TYPE          bapiaccr09-amt_doccur,
      tds_amt2        TYPE p DECIMALS 2,
      gs_msg          TYPE          st_msg,
      gt_fcat         TYPE TABLE OF slis_fieldcat_alv,
      gs_fcat         TYPE slis_fieldcat_alv,
      heading         TYPE slis_t_listheader WITH HEADER LINE,
      gv_taxamt       TYPE tb_limit_amount,
      "Added on 08-Nov-2022 by Shahin
      gv_ntds_amt     TYPE j_1itaxvar-j_1itaxam1,
      gv_tds_amt      TYPE j_1itaxvar-j_1itaxam1,
      gv_rem_amt      TYPE tb_limit_amount,
      "Added on 25-Nov-2022 by Shahin
      gv_sr_count     TYPE i,
      gv_flag         TYPE xfeld,
      gt_bdcdata      LIKE TABLE OF bdcdata,
      gs_bdcdata      LIKE LINE OF gt_bdcdata,
      gv_doc_date     TYPE dats,
      gv_post_date    TYPE dats,
      gv_vend_amt(18) TYPE c,
      gv_wtax_amt(18) TYPE c,
      gv_quan(6)      TYPE c,
      gv_custamt(18)  TYPE c,
      gt_message      TYPE TABLE OF bdcmsgcoll,
*      gt_message  LIKE bdcmsgcoll OCCURS 0 WITH HEADER LINE,
      it_lfbw         TYPE TABLE OF lfbw,
      wa_lfbw         TYPE lfbw,
      gt_with_item    TYPE TABLE OF with_item,
      gs_with_item    TYPE with_item,
      gt_bseg         TYPE TABLE OF bseg,
      gs_bseg         TYPE bseg.


"BAPI Data Declarations
DATA: documentheader    TYPE bapiache09 OCCURS 0 WITH HEADER LINE,
      obj_type          TYPE bapiache09-obj_type,
      obj_key           TYPE bapiache09-obj_key,
      obj_sys           TYPE bapiache09-obj_sys,
      gt_currencyamount TYPE STANDARD TABLE OF bapiaccr09,
      gs_currencyamount TYPE                   bapiaccr09,
      gt_accountpayable TYPE STANDARD TABLE OF bapiacap09,
      gs_accountpayable TYPE                   bapiacap09,
      gt_accountgl      TYPE STANDARD TABLE OF bapiacgl09,
      gs_accountgl      TYPE                   bapiacgl09,
      gt_accounttax     TYPE STANDARD TABLE OF bapiactx09,
      gs_accounttax     TYPE                   bapiactx09,
      gt_criteria       TYPE STANDARD TABLE OF bapiackec9,
      gs_criteria       TYPE                   bapiackec9,
      gt_extension2     TYPE STANDARD TABLE OF bapiparex,
      gs_extension2     TYPE                   bapiparex,
      gt_return         LIKE bapiret2 OCCURS 0 WITH HEADER LINE,
      gs_return         LIKE bapiret2,
      gs_return_e       LIKE bapiret2,
      gv_msg            TYPE c LENGTH 100,
      gv_count          TYPE i,
      extension1        TYPE TABLE OF bapiacextc WITH HEADER LINE,
      extension2        TYPE TABLE OF bapiacextc WITH HEADER LINE,
      gt_accountwt      TYPE TABLE OF bapiacwt09,
      gs_accountwt      TYPE          bapiacwt09,
      gv_bukrs          TYPE bukrs,
      gv_belnr          TYPE belnr_d,
      gv_gjahr          TYPE gjahr.

"Declaration of Constants
CONSTANTS: cs_bcll TYPE bukrs VALUE '1000',
           cs_inr  TYPE waers VALUE 'INR',
           cs_in   TYPE land1 VALUE 'IN',
           cs_100  TYPE tb_bzbetr VALUE '100',
           cs_5c   TYPE char4 VALUE '@5C@',
           cs_5b   TYPE char4 VALUE '@5B@',
           cs_jic  TYPE ktosl VALUE 'JIC',
           cs_jis  TYPE ktosl VALUE 'JIS',
           cs_jrc  TYPE ktosl VALUE 'JRC',
           cs_jrs  TYPE ktosl VALUE 'JRS',
           cs_jii  TYPE ktosl VALUE 'JII',
           cs_jiu  TYPE ktosl VALUE 'JIU',
           "Added on 31-Oct-2022 by Shahin
           cs_hc   TYPE mwskz VALUE 'HC',
           cs_hd   TYPE mwskz VALUE 'HD',
           cs_he   TYPE mwskz VALUE 'HE',
           cs_hf   TYPE mwskz VALUE 'HF',
           cs_hg   TYPE mwskz VALUE 'HG',
           cs_hh   TYPE mwskz VALUE 'HH',
           cs_hi   TYPE mwskz VALUE 'HI',
           cs_hj   TYPE mwskz VALUE 'HJ',
           cs_i5   TYPE mwskz VALUE 'HC',
           cs_ie   TYPE mwskz VALUE 'IE',
           cs_k1   TYPE mwskz VALUE 'K1',
           cs_k2   TYPE mwskz VALUE 'K2',
           cs_k3   TYPE mwskz VALUE 'K3',
           cs_k4   TYPE mwskz VALUE 'K4',
           cs_k5   TYPE mwskz VALUE 'K5',
           cs_k6   TYPE mwskz VALUE 'K6',
           cs_k7   TYPE mwskz VALUE 'K7',
           cs_k8   TYPE mwskz VALUE 'K8',
           cs_k9   TYPE mwskz VALUE 'K9',
           cs_l1   TYPE mwskz VALUE 'L1',
           cs_l2   TYPE mwskz VALUE 'L2',
           cs_l3   TYPE mwskz VALUE 'L3',
           cs_l4   TYPE mwskz VALUE 'L4',
           cs_l5   TYPE mwskz VALUE 'L5',
           cs_l6   TYPE mwskz VALUE 'L6',
           cs_l7   TYPE mwskz VALUE 'L7',
           cs_l8   TYPE mwskz VALUE 'L8',
           cs_l9   TYPE mwskz VALUE 'L9',
           cs_m1   TYPE mwskz VALUE 'M1',
           cs_m6   TYPE mwskz VALUE 'M6',
           cs_m7   TYPE mwskz VALUE 'M7',
           cs_m8   TYPE mwskz VALUE 'M8',
           cs_m9   TYPE mwskz VALUE 'M9',
           cs_n2   TYPE mwskz VALUE 'N2',
           cs_n3   TYPE mwskz VALUE 'N3',
           cs_n4   TYPE mwskz VALUE 'N4',
           cs_n5   TYPE mwskz VALUE 'N5',
           cs_n6   TYPE mwskz VALUE 'N6',
           cs_n7   TYPE mwskz VALUE 'N7',
           cs_n8   TYPE mwskz VALUE 'N8',
           cs_n9   TYPE mwskz VALUE 'N8',
           cs_o1   TYPE mwskz VALUE 'O1',
           cs_o2   TYPE mwskz VALUE 'O2',
           cs_o3   TYPE mwskz VALUE 'O3',
           cs_o4   TYPE mwskz VALUE 'O4',
           cs_o5   TYPE mwskz VALUE 'O5',
           cs_o6   TYPE mwskz VALUE 'O6',
           cs_o7   TYPE mwskz VALUE 'O7',
           cs_o8   TYPE mwskz VALUE 'O8',
           cs_o9   TYPE mwskz VALUE 'O9',
           cs_oa   TYPE mwskz VALUE 'OA',
           cs_ob   TYPE mwskz VALUE 'OB',
           cs_oc   TYPE mwskz VALUE 'OC',
           cs_od   TYPE mwskz VALUE 'OD',
           cs_oe   TYPE mwskz VALUE 'OE',
           cs_of   TYPE mwskz VALUE 'OF',
           cs_og   TYPE mwskz VALUE 'OG',
           cs_oh   TYPE mwskz VALUE 'OH',
           cs_oi   TYPE mwskz VALUE 'OI',
           cs_oj   TYPE mwskz VALUE 'OJ',
           cs_ok   TYPE mwskz VALUE 'OK',
           cs_ol   TYPE mwskz VALUE 'OL',
           cs_om   TYPE mwskz VALUE 'OM',
           cs_on   TYPE mwskz VALUE 'ON',
           cs_op   TYPE mwskz VALUE 'OP',
           cs_oq   TYPE mwskz VALUE 'OQ',
           cs_or   TYPE mwskz VALUE 'OR',
           cs_os   TYPE mwskz VALUE 'OS',
           cs_p1   TYPE mwskz VALUE 'P1',
           cs_p2   TYPE mwskz VALUE 'P2',
           cs_p3   TYPE mwskz VALUE 'P3',
           cs_p4   TYPE mwskz VALUE 'P4',
           cs_p5   TYPE mwskz VALUE 'P5',
           cs_p6   TYPE mwskz VALUE 'P6',
           cs_p7   TYPE mwskz VALUE 'P7',
           cs_p8   TYPE mwskz VALUE 'P8',
           "Added on 08-Nov-2022 by Shahin
           cs_10   TYPE spart VALUE '10',
           cs_1000 TYPE werks_d VALUE '1000',
           cs_3000 TYPE werks_d VALUE '3000'.

"Declaration of Field-Symbols
FIELD-SYMBOLS: <fs_data>   TYPE st_data,
               <fs_return> TYPE bapiret2.

"Added on 08-Nov-2022 by Shahin
"Declaration of ranges
RANGES: rt_ba FOR t134g-gsber.

"<----Added on 13-Dec-2022 by Shahin
TYPES: BEGIN OF ty_error,
         include TYPE st_data,
         msg     TYPE string,
       END OF ty_error.
DATA: gt_error TYPE STANDARD TABLE OF ty_error,
      gs_error LIKE LINE OF gt_error,
      gt_succ  TYPE STANDARD TABLE OF ty_error,
      gs_succ  LIKE LINE OF gt_error.
"End of Changes by Shahin-->


"Selection Screen
SELECTION-SCREEN: BEGIN OF BLOCK b1 WITH FRAME TITLE t1.
PARAMETERS: p_file TYPE ibipparms-path,
            p_test AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN: END OF BLOCK b1.

SELECTION-SCREEN: SKIP 2,
BEGIN OF BLOCK b2 WITH FRAME TITLE text-001 NO INTERVALS,
PUSHBUTTON 2(10) text-002 USER-COMMAND btn,
END OF BLOCK b2.

SELECTION-SCREEN: BEGIN OF BLOCK b3 WITH FRAME TITLE text-003.
PARAMETERS: p_layout TYPE slis_vari.
SELECTION-SCREEN: END OF BLOCK b3.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  "FM to get file name
  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      program_name  = syst-cprog
      dynpro_number = syst-dynnr
    IMPORTING
      file_name     = p_file.

INITIALIZATION.
  t1 = 'Select File'.

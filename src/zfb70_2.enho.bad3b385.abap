"Name: \PR:SAPFF014\FO:BELEG_SUMMEN\SE:BEGIN\EI
ENHANCEMENT 0 ZFB70_2.

*BREAK-POINT.

******* enhanced by JYOTSNA to makr businessa area mandatory
******* make tds 0.1% mandatory above 50lac
*TABLES : BSIK,BSAK,BSE_CLR,ZVENDOR_EXCP.
* DATA: IT_BSIK TYPE TABLE OF BSIK,
*       WA_BSIK TYPE BSIK,
*       IT_BSAK TYPE TABLE OF BSAK,
*       WA_BSAK TYPE BSAK.
*DATA: LIFNR TYPE LIFNR.
*DATA: VAL1 TYPE P  DECIMALS 2,
*      VAL2 TYPE P DECIMALS 2,
*      VAL3 TYPE P DECIMALS 2,
*      FYEAR(4) TYPE C,
*      CVAL TYPE P DECIMALS 2,
*      value TYPE p DECIMALS 2,
*      A TYPE I,
*      t TYPE i.
*
*CLEAR : LIFNR,fyear,val1,val2,val3,CVAL,A.
*CLEAR : IT_BSIK,WA_BSIK,IT_BSAK,WA_BSAK.
*
*if sy-tcode eq 'FB60' OR SY-TCODE EQ 'FB01' OR SY-TCODE EQ 'F-90' OR SY-TCODE EQ 'FBA7' OR SY-TCODE EQ 'F-65'.
*
*
*CLEAR : t.
*LOOP AT XBSEG WHERE BUZID EQ 'T'.
*  t = 1.
*ENDLOOP.
*IF T EQ 1.
*LOOP AT XBSEG WHERE KOART EQ 'K' AND LIFNR GT 0 AND SHKZG EQ 'H'.
*    LIFNR  = XBSEG-LIFNR.
*    CVAL = XBSEG-DMBTR.
*    IF CVAL LT 0.
*      CVAL = CVAL * ( - 1 ).
*    ENDIF.
*ENDLOOP.
*
*IF CVAL ne 0.
*
*if sy-datum+4(2) ge '04'.
*  fyear = sy-datum+0(4).
*else.
*  fyear = sy-datum+0(4) - 1 .
*endif.
*
*SELECT * FROM bsik INTO TABLE it_bsik WHERE bukrs eq 'BCLL' AND LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
**   AND UMSKS EQ SPACE.
*SELECT * FROM bsak INTO TABLE it_bsak WHERE bukrs eq 'BCLL' AND LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
**   AND UMSKS EQ SPACE.
*  LOOP AT IT_BSIK INTO WA_BSIK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
*    SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSIK-BELNR AND GJAHR_CLR EQ WA_BSIK-GJAHR.
*      IF SY-SUBRC EQ 4.
*    IF WA_BSIK-SHKZG EQ 'S'.
*      if wa_bsik-umsks eq space.
*      WA_BSIK-DMBTR = WA_BSIK-DMBTR * ( - 1 ).
*      endif.
*    ENDIF.
*    val1 = val1 + WA_BSIK-DMBTR.
*    ENDIF.
*  ENDLOOP.
*
*  LOOP AT IT_BSaK INTO WA_BSaK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
*     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSAK-BELNR AND GJAHR_CLR EQ WA_BSAK-GJAHR.
*      IF SY-SUBRC EQ 4.
*    IF WA_BSaK-SHKZG EQ 'S'.
*      if wa_bsak-umsks eq space.
*      WA_BSaK-DMBTR = WA_BSaK-DMBTR * ( - 1 ).
*      endif.
*    ENDIF.
*    val2 = val2 + WA_BSaK-DMBTR.
*    ENDIF.
*  ENDLOOP.
**BREAK-POINT.
*  val3 = val1 + val2 + CVAL.
*value = 500000000.
*IF VAL3 Ge value.
*  LOOP at XBSEG WHERE hkont eq '0000001554'.
*      a = 1.
*   ENDLOOP.
*   LOOP at XBSEG WHERE hkont eq '0000002283'.
*      a = 1.
*   ENDLOOP.
*   if a ne 1.
*      SELECT SINGLE * FROM ZVENDOR_EXCP WHERE LIFNR EQ LIFNR AND FROM_DT LE SY-DATUM AND TO_DT GE SY-DATUM.
*      IF SY-SUBRC EQ 0.
*          IF SY-UCOMM EQ 'BU' .
*      MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'I'.
*      ELSE.
**         MESSAGE 'ENTER TDS ON PURCHASE - GL 1563' TYPE 'I'.
*      ENDIF.
*      IF SY-UCOMM EQ SPACE.
*      MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'I'.
*      ENDIF.
*      ELSE.
*
*      IF SY-UCOMM EQ 'BU' .
*      MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'E'.
*      ELSE.
**         MESSAGE 'ENTER TDS ON PURCHASE - GL 1563' TYPE 'I'.
*      ENDIF.
*      IF SY-UCOMM EQ SPACE.
*      MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'E'.
*      ENDIF.
*
*      ENDIF.
*
*   ENDIF.
*ENDIF.
*ENDIF.
*ENDIF.
*ENDIF.
*
TABLES : BSIK,BSAK,BSE_CLR, ZVENDOR_EXCP,ZBLANK_BUS.
 DATA: IT_BSIK TYPE TABLE OF BSIK,
       WA_BSIK TYPE BSIK,
       IT_BSAK TYPE TABLE OF BSAK,
       WA_BSAK TYPE BSAK.
DATA: LIFNR TYPE LIFNR.
DATA: VAL1 TYPE P  DECIMALS 2,
      VAL2 TYPE P DECIMALS 2,
      VAL3 TYPE P DECIMALS 2,
      FYEAR(4) TYPE C,
      CVAL TYPE P DECIMALS 2,
      value TYPE p DECIMALS 2,
      A TYPE I,
      t TYPE i,
      PVAL1 TYPE P  DECIMALS 2,
      PVAL2 TYPE P DECIMALS 2,
      PVAL3 TYPE P DECIMALS 2.

CLEAR : LIFNR,fyear,val1,val2,val3,CVAL,A,PVAL1,PVAL2,PVAL3.
CLEAR : IT_BSIK,WA_BSIK,IT_BSAK,WA_BSAK.

if sy-tcode eq 'FB60' OR SY-TCODE EQ 'FB01' OR SY-TCODE EQ 'F-90' or sy-tcode eq 'FBA7' OR SY-TCODE EQ 'F-65'.
CLEAR : t.
LOOP AT XBSEG WHERE BUZID EQ 'T'.
  t = 1.
ENDLOOP.

"<----Start changes by Shahin on 08-July-2022------

"Added if condition becoz this enhancement if only for FB01 ON 01-Nov-2022 By Shahin
*BREAK-POINT.
* IF sy-tcode EQ 'FB01' or sy-tcode EQ 'FB60'.
 IF sy-tcode EQ 'ZBCLLR0001'." or sy-tcode EQ 'FB60'.

"Constant Declaration
CONSTANTS: cs_50 TYPE BSCHL VALUE '50',
           cs_40 TYPE BSCHL VALUE '40',
           cs_31 TYPE bschl VALUE '31',
           cs_in TYPE char2 VALUE 'IN'.

"Declaration of Str - 1
TYPES: BEGIN OF st_import,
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
       END OF st_import.

  "Data Declaration
DATA: lv_item_text TYPE sgtxt,
      lv_bupla TYPE bupla,
      lv_gsber TYPE gsber,
      lv_kostl TYPE kostl,
      lv_menge TYPE MENGE_D,
      lv_meins TYPE meins,
      lv_prctr TYPE prctr,
      lv_HSN_SAC TYPE j_1ig_hsn_sac,
      gv_wtax_code type wt_withcd,
      lv_withrate TYPE p DECIMALS 2,
      lv_amt TYPE p DECIMALS 2,
      ls_lfa1 TYPE lfa1,
      ls_t059z TYPE t059z,
      ls_j_1imovend TYPE j_1imovend,
      lv_lifnr TYPE lifnr,
      lv_tds_amt TYPE wrbtr,
      wtax TYPE p DECIMALS 2,
      gv_hsn TYPE j_1ig_hsn_sac.

   "Getting Withholding Tax Code from report FB01
   GET PARAMETER ID 'TAX_CODE' FIELD gv_wtax_code.
   GET PARAMETER ID 'HSN_SAC' FIELD gv_hsn.

  CLEAR: lv_item_text,lv_gsber,lv_bupla,lv_kostl,lv_MENGE,lv_MEINS,lv_prctr,lv_HSN_SAC.
  ASSIGN xbseg[ bschl = cs_40 ] TO FIELD-SYMBOL(<fs_xbseg>).
  IF sy-subrc = 0.
  lv_item_text = <fs_xbseg>-sgtxt.
  lv_gsber = <fs_xbseg>-gsber.
  lv_bupla = <fs_xbseg>-bupla.
  lv_meins = <fs_xbseg>-meins.
  lv_menge = <fs_xbseg>-menge.
  lv_hsn_sac = gv_hsn.
  ENDIF.

"For modifying item text, business area & business place
  LOOP at xbseg ASSIGNING FIELD-SYMBOL(<fs_xbseg2>) WHERE bschl = cs_40.
     IF <fs_xbseg2>-sgtxt IS INITIAL.
    <fs_xbseg2>-sgtxt = lv_item_text.
     ENDIF.
    <fs_xbseg2>-bupla = lv_bupla.
    <fs_xbseg2>-gsber = lv_gsber.
    <fs_xbseg2>-menge = lv_menge.
    <fs_xbseg2>-meins = lv_meins.
    <fs_xbseg2>-hsn_sac = lv_hsn_sac.

       "Narration for GST Text Should be based on vendor name
        LOOP at xbseg ASSIGNING FIELD-SYMBOL(<fs_xbseg3>) WHERE bschl = cs_31.
           "TDS Amt from Vendor Line
           lv_tds_amt = <fs_xbseg3>-qsshb.

        "Fetching Vendor Name from vendor master
          SELECT SINGLE *
                FROM lfa1
                INTO ls_lfa1
                WHERE lifnr = <fs_xbseg3>-lifnr.

          <fs_xbseg2>-sgtxt = ls_lfa1-name1.
          lv_lifnr = <fs_xbseg3>-lifnr.
          ENDLOOP.

      ENDLOOP.

     LOOP at xbseg ASSIGNING FIELD-SYMBOL(<fs_xbseg4>) WHERE bschl = cs_50
                                                         and qsskz is NOT INITIAL.

     "Fetching Rate for TDS fees
      SELECT SINGLE *
      FROM t059z
      INTO ls_t059z
     WHERE land1 EQ cs_in
       AND wt_withcd EQ gv_wtax_code.

        lv_amt = lv_tds_amt.

        "Narration for Text
        <fs_xbseg4>-sgtxt = |TDS@| & || & |{ ls_t059z-qsatz }| & |%| & | | & |on| & | | & |{ lv_amt }|.
        CLEAR: lv_withrate,lv_amt.

        "Fetching PAN No from vendor master
        SELECT SINGLE * "lifnr,
                      "j_1ipanno
              FROM j_1imovend
              INTO ls_j_1imovend
              WHERE lifnr = lv_lifnr.

        <fs_xbseg4>-zuonr = ls_j_1imovend-j_1ipanno.

     ENDLOOP.
        "--End of Changes by Shahin--->

   ENDIF.

"--End Changes by Shahin------->


IF T EQ 1.
LOOP AT XBSEG WHERE KOART EQ 'K' AND LIFNR GT 0 AND SHKZG EQ 'H'.
    LIFNR  = XBSEG-LIFNR.
    CVAL = XBSEG-DMBTR.
    IF CVAL LT 0.
      CVAL = CVAL * ( - 1 ).
    ENDIF.
ENDLOOP.

IF CVAL ne 0.

if sy-datum+4(2) ge '04'.
  fyear = sy-datum+0(4).
else.
  fyear = sy-datum+0(4) - 1 .
endif.

SELECT * FROM bsik INTO TABLE it_bsik WHERE bukrs eq 'BCLL' AND LIFNR EQ LIFNR AND GJAHR EQ FYEAR .
*  AND UMSKS EQ SPACE.
SELECT * FROM bsak INTO TABLE it_bsak WHERE bukrs eq 'BCLL' AND LIFNR EQ LIFNR AND GJAHR EQ FYEAR .
*  AND UMSKS EQ SPACE.

********************************************
LOOP AT IT_BSIK INTO WA_BSIK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR .
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSIK-BELNR AND GJAHR_CLR EQ WA_BSIK-GJAHR.
      IF SY-SUBRC EQ 4.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSIK-BELNR AND GJAHR EQ WA_BSIK-GJAHR AND
          XREVERSAL EQ SPACE   AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
          IF SY-SUBRC EQ 0.
            if wa_bsik-umsks eq space.
              IF WA_BSIK-SHKZG EQ 'S'.
                WA_BSIK-DMBTR = WA_BSIK-DMBTR * ( - 1 ).
              ENDIF.
               val1 = val1 + WA_BSIK-DMBTR.
            endif.
          ENDIF.
      endif.
  ENDLOOP.
******payment.

   LOOP AT IT_BSIK INTO WA_BSIK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSIK-BELNR AND GJAHR_CLR EQ WA_BSIK-GJAHR.
      IF SY-SUBRC EQ 4.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSIK-BELNR AND GJAHR EQ WA_BSIK-GJAHR AND
          XREVERSAL EQ SPACE   AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
          IF SY-SUBRC EQ 0.
            if wa_bsik-umsks NE space.
              IF WA_BSIK-SHKZG EQ 'H'.
                WA_BSIK-DMBTR = WA_BSIK-DMBTR * ( - 1 ).
              ENDIF.
               PVAL1  = PVAL1 + WA_BSIK-DMBTR.
            endif.
          ENDIF.
      endif.
  ENDLOOP.

  LOOP AT IT_BSIK INTO WA_BSIK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSIK-BELNR AND GJAHR_CLR EQ WA_BSIK-GJAHR.
      IF SY-SUBRC EQ 0.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSIK-BELNR AND GJAHR EQ WA_BSIK-GJAHR AND
          XREVERSAL EQ SPACE   AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
          IF SY-SUBRC EQ 0.
*            if wa_bsik-umsks NE space.
             IF WA_BSIK-SHKZG EQ 'H'.
                WA_BSIK-DMBTR = WA_BSIK-DMBTR * ( - 1 ).
             ENDIF.
                PVAL1  = PVAL1 + WA_BSIK-DMBTR.
*            endif.
          ENDIF.
      endif.
  ENDLOOP.


*****************NEW LOGIC ***********************************************************************************
  LOOP AT IT_BSaK INTO WA_BSaK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR .
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSAK-BELNR AND GJAHR_CLR EQ WA_BSAK-GJAHR.
      IF SY-SUBRC EQ 4.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSAK-BELNR AND GJAHR EQ WA_BSAK-GJAHR AND
          XREVERSAL EQ SPACE AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
           IF SY-SUBRC EQ 0.
              if wa_bsak-umsks eq space.
              IF WA_BSAK-SHKZG EQ 'S'.
                WA_BSAK-DMBTR = WA_BSAK-DMBTR * ( - 1 ).
              ENDIF.
                 val2 = val2 + WA_BSaK-DMBTR.
              endif.
           ENDIF.
      endif.
  ENDLOOP.
*******************PAYMENT***********
   LOOP AT IT_BSaK INTO WA_BSaK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR .
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSAK-BELNR AND GJAHR_CLR EQ WA_BSAK-GJAHR.
      IF SY-SUBRC EQ 4.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSAK-BELNR AND GJAHR EQ WA_BSAK-GJAHR AND
          XREVERSAL EQ SPACE AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
           IF SY-SUBRC EQ 0.
              if wa_bsak-umsks NE space.
                 IF WA_BSAK-SHKZG EQ 'H'.
                  WA_BSAK-DMBTR = WA_BSAK-DMBTR * ( - 1 ).
                ENDIF.
                 PVAL2 = PVAL2 + WA_BSaK-DMBTR.
              endif.
           ENDIF.
      endif.
  ENDLOOP.

   LOOP AT IT_BSaK INTO WA_BSaK WHERE LIFNR EQ LIFNR AND GJAHR EQ FYEAR.
     SELECT SINGLE * FROM BSE_CLR WHERE BUKRS_CLR EQ 'BCLL' AND BELNR_CLR EQ WA_BSAK-BELNR AND GJAHR_CLR EQ WA_BSAK-GJAHR.
      IF SY-SUBRC EQ 0.
         SELECT SINGLE * FROM bkpf WHERE bukrs eq 'BCLL' AND BELNR EQ WA_BSAK-BELNR AND GJAHR EQ WA_BSAK-GJAHR AND
          XREVERSAL EQ SPACE  AND tcode ne 'FB1K'.  "ADDED ON 28.7.21
           IF SY-SUBRC EQ 0.
*              if wa_bsak-umsks NE space.
              IF WA_BSAK-SHKZG EQ 'H'.
                  WA_BSAK-DMBTR = WA_BSAK-DMBTR * ( - 1 ).
                ENDIF.
                 PVAL2 = PVAL2 + WA_BSaK-DMBTR.
*              endif.
           ENDIF.
      endif.
  ENDLOOP.
***************************************
*BREAK-POINT.
  val3 = val1 + val2 + CVAL.
  PVAL3 = PVAL1 + PVAL2.
  value = 500000000.  "additonal zero on 28.7.21
IF VAL3 Ge value OR PVAL3 GT VALUE.
  LOOP at XBSEG WHERE hkont eq '0000001554'.
      a = 1.
   ENDLOOP.
   LOOP at XBSEG WHERE hkont eq '0000002283'.
      a = 1.
   ENDLOOP.
    if a ne 1.
      SELECT SINGLE * FROM ZVENDOR_EXCP WHERE LIFNR EQ LIFNR AND FROM_DT LE SY-DATUM AND TO_DT GE SY-DATUM.
      IF SY-SUBRC EQ 0.
           IF SY-UCOMM EQ 'BU' OR SY-XCODE EQ 'BU'.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'I'.
      ENDIF.
      IF SY-UCOMM EQ 'BU'.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'I'.
      ENDIF.
      IF SY-UCOMM EQ SPACE.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'I'.
      ENDIF.
      ELSE.
      IF SY-UCOMM EQ 'BU' OR SY-XCODE EQ 'BU'.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'E'.
      ENDIF.
      IF SY-UCOMM EQ 'BU'.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'E'.
      ENDIF.
      IF SY-UCOMM EQ SPACE.
           MESSAGE 'ENTER TDS ON PURCHASE - GL 1554' TYPE 'E'.
      ENDIF.

      ENDIF.

    ENDIF.
ENDIF.

ENDIF.
ENDIF.
endif.


*************************************************************************************************************

IF SY-TCODE EQ 'FB70' OR SY-TCODE EQ 'FB75' OR SY-TCODE EQ 'FB60'
   or sy-tcode eq 'FB50'
  or sy-tcode eq 'FB01'  or sy-tcode eq 'FB05'.
if sy-ucomm eq 'BU'.
LOOP AT XBSEG WHERE BUZID EQ 'T' AND GSBER EQ SPACE.
  SELECT SINGLE * FROM zblank_bus WHERE uname eq sy-uname AND budat eq sy-datum AND shkzg eq xbseg-shkzg.
    if sy-subrc eq 0.
       MESSAGE 'ENTER BUSINESS AREA IN TAX GL' TYPE 'I'.
    else.
  MESSAGE 'ENTER BUSINESS AREA IN TAX GL' TYPE 'E'.
  EXIT.
  endif.
ENDLOOP.
ENDIF.


 TABLES : T134G,T001W.
   IF SY-UCOMM EQ 'BU' OR SY-XCODE EQ 'BU'.
     LOOP AT XBSEG WHERE GSBER NE SPACE.
        SELECT SINGLE * FROM T134G WHERE SPART EQ '10' AND GSBER EQ XBSEG-GSBER.
          IF SY-SUBRC EQ 0.
            SELECT SINGLE * FROM T001W WHERE WERKS EQ T134G-WERKS.
              IF SY-SUBRC EQ 0.
                IF T001W-REGIO NE XBSEG-BUPLA.
                  MESSAGE 'ENTER CORRECT BUSINESS PLACE' TYPE 'E'.
                ENDIF.
              ENDIF.
           ENDIF.
     ENDLOOP.
   ENDIF.
ENDIF.

*********ADDED BY JYOTSNA ON 23.5.22 TO RECTIFY GL ENTRIES******
if sy-tcode eq 'FB50'.
    SELECT SINGLE * FROM ZBLANK_BUS WHERE UNAME EQ SY-UNAME AND BUDAT EQ SY-DATUM.
      IF SY-SUBRC EQ 0.
        LOOP AT XBSEG WHERE SHKZG = ZBLANK_BUS-SHKZG.
        XBSEG-GSBER = SPACE.
        MODIFY xbseg TRANSPORTING gsber.
        ENDLOOP.
      ENDIF.
  ENDIF.



ENDENHANCEMENT.

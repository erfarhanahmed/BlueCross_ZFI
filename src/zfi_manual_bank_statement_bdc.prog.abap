
*&---------------------------------------------------------------------*
*& Report  ZFI_MANUAL_BANK_STATEMENT_BDC
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT ZFI_MANUAL_BANK_STATEMENT_BDC NO STANDARD PAGE HEADING LINE-SIZE 255.

TYPES : BEGIN OF TY_TAB,
*          sno       type sy-tabix,
          VGMAN     TYPE FEBMKA-VGMAN,
          VALUT(10) TYPE C,
          KWBTR     TYPE FEBMKA-KWBTR,
          BELNR     TYPE FEBMKK-BELNR,
          CHECT_KF  TYPE STRING, "FEBMKK-CHECT_KF,
          PRCTR_KF  TYPE FEBMKK-PRCTR_KF,
        END OF TY_TAB.

TYPES: BEGIN OF TY_MSG,
         TEXT TYPE T100-TEXT,
       END OF TY_MSG.

TYPES : BEGIN OF TY_ERR,
          SAPMESSAGE(100) TYPE C,
        END OF TY_ERR.

DATA: IT_ERR TYPE TABLE OF TY_ERR WITH HEADER LINE,
      WA_ERR TYPE          TY_ERR.


DATA : WA_TAB TYPE TY_TAB,
       CA_TAB TYPE TY_TAB,
       IT_TAB TYPE TABLE OF TY_TAB,
       WA_MSG TYPE TY_MSG,
       IT_MSG TYPE STANDARD TABLE OF TY_MSG.

DATA: BDCDATA_TAB TYPE STANDARD TABLE OF BDCDATA,
      WA_BDCDATA  TYPE BDCDATA,
      MESS_TAB    TYPE STANDARD TABLE OF BDCMSGCOLL,
      WA_MESS_TAB TYPE BDCMSGCOLL.

DATA: IT_XL_DAT TYPE STANDARD TABLE OF ALSMEX_TABLINE,
      WA_XL_DAT TYPE ALSMEX_TABLINE.

DATA : W_UPDATE TYPE CTU_PARAMS-UPDMODE,
       W_INDEX  TYPE I,
       W_LINE   TYPE I,
       W_ROW    TYPE I VALUE 1,
       V_S      TYPE CHAR15.

DATA: WA_OPT TYPE CTU_PARAMS.

DATA: LV_LINES TYPE SY-TABIX,
      LV_ROW   TYPE SY-TABIX.

FIELD-SYMBOLS : <FS> TYPE ANY .

SELECTION-SCREEN : BEGIN OF BLOCK B1 WITH FRAME TITLE TEXT-001.
  PARAMETERS       : P_BUKRS     TYPE FEBMKA-BUKRS OBLIGATORY,
                     P_HBKID     TYPE FEBMKA-HBKID OBLIGATORY,
                     P_HKTID     TYPE FEBMKA-HKTID OBLIGATORY,
                     P_BANKL     TYPE FEBMKA-BANKL,
                     P_BANKN     TYPE FEBMKA-BANKN,
                     P_AZNUM     TYPE FEBMKA-AZNUM,
                     P_AZDAT     TYPE FEBMKA-AZDAT DEFAULT SY-DATUM,
                     P_WAERS     TYPE FEBMKA-WAERS DEFAULT 'INR',
                     P_SSALD(20) ,
                     P_ESALD(20) ,
                     P_BUDTM     TYPE FEBMKA-BUDTM DEFAULT SY-DATUM.

SELECTION-SCREEN : END OF BLOCK B1.

SELECTION-SCREEN : BEGIN OF BLOCK B2 WITH FRAME TITLE TEXT-101.

  PARAMETERS : P_MODE  TYPE CTU_PARAMS-DISMODE DEFAULT 'N' OBLIGATORY,
               P_FNAME TYPE IBIPPARMS-PATH OBLIGATORY.

  SELECTION-SCREEN : SKIP.
SELECTION-SCREEN : END OF BLOCK B2.

DATA : DATE1 TYPE STRING.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FNAME.
  PERFORM F4_FILENAME.

START-OF-SELECTION.

  PERFORM UPLOAD_EXCELDATA_ITAB.

  PERFORM BDC_FF67.
  LOOP AT IT_MSG INTO  WA_MSG.
    WRITE:/ WA_MSG-TEXT.
  ENDLOOP.
*&---------------------------------------------------------------------*
*&      Form  F4_FILENAME
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM F4_FILENAME .

  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      PROGRAM_NAME  = SYST-CPROG
      DYNPRO_NUMBER = SYST-DYNNR
      FIELD_NAME    = 'P_FNAME'
    IMPORTING
      FILE_NAME     = P_FNAME.

ENDFORM.

FORM UPLOAD_EXCELDATA_ITAB .
  CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
    EXPORTING
      FILENAME                = P_FNAME
      I_BEGIN_COL             = '1'
      I_BEGIN_ROW             = '2'
      I_END_COL               = '6'
      I_END_ROW               = '60000'
    TABLES
      INTERN                  = IT_XL_DAT
    EXCEPTIONS
      INCONSISTENT_PARAMETERS = 1
      UPLOAD_OLE              = 2
      OTHERS                  = 3.
  IF SY-SUBRC IS NOT INITIAL.
    FORMAT COLOR COL_BACKGROUND INTENSIFIED.
    WRITE : / 'File Error'(001).
    EXIT.
  ENDIF.

  IF IT_XL_DAT[] IS INITIAL.
    FORMAT COLOR COL_BACKGROUND INTENSIFIED.
    WRITE : / 'No Data Uploaded'(002).
    EXIT.
  ELSE.
    LOOP AT IT_XL_DAT INTO WA_XL_DAT .

      IF WA_XL_DAT-ROW EQ W_ROW.

        MOVE WA_XL_DAT-COL TO W_INDEX.
        ASSIGN COMPONENT W_INDEX OF STRUCTURE WA_TAB TO <FS>.
        IF WA_XL_DAT-VALUE IS INITIAL.
          EXIT.
        ELSE.
          <FS> = WA_XL_DAT-VALUE.
        ENDIF.
        AT END OF ROW.
          APPEND WA_TAB TO IT_TAB.
          CLEAR WA_TAB.
          W_ROW = WA_XL_DAT-ROW + 1 .
        ENDAT.
      ELSE.
        EXIT.

      ENDIF.
    ENDLOOP.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  BDC_ZRFI43
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BDC_FF67.

  DATA:LV_STAPR TYPE STAPR.
  REFRESH : BDCDATA_TAB,MESS_TAB,IT_MSG.
  CLEAR WA_TAB.
  DATA:LV_IND(6) TYPE C VALUE '1'.

  CLEAR DATE1.
  CONCATENATE P_AZDAT+6(2)'.' P_AZDAT+4(2) '.' P_AZDAT+0(4) INTO DATE1.
*  DATE1 = P_AZDAT.
*  CALL FUNCTION '/SAPDII/SPP05_CONVERT_DATE'
*    EXPORTING
*      IF_DATE = DATE1
*    IMPORTING
*      EF_DATE = DATE1.

  PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0102'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '/EVORG'.
  PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                'FEBMKA-BUDTM'.
  PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0110'.
  PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                'FEBMKA-WVAR_ART'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '=ENTE'.
  PERFORM BDC_FIELD       USING 'FEBMKA-FDIS_SEL'
                                'X'.
  PERFORM BDC_FIELD       USING 'FEBMKA-VARI_START'
                                'SAP01'.
  PERFORM BDC_FIELD       USING 'FEBMKA-DEBI_MID'
                                'D'.
  PERFORM BDC_FIELD       USING 'FEBMKA-KRED_MID'
                                'K'.
  PERFORM BDC_FIELD       USING 'FEBMKA-WVAR_ART'
                                '4'.
  PERFORM BDC_FIELD       USING 'FEBMKA-BUCH_VAL'
                                'X'.
  PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0102'.
  PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                'FEBMKA-BANKL'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '/00'.
  PERFORM BDC_FIELD       USING 'FEBMKA-BANKL'
                                P_BANKL ."'KKBK0000638'.
  PERFORM BDC_FIELD       USING 'FEBMKA-BANKN'
                                 P_BANKN . " '06382080000012'.
  PERFORM BDC_FIELD       USING 'FEBMKA-WAERS'
                                'INR'.
  SHIFT P_AZNUM LEFT DELETING LEADING '0'.

  PERFORM BDC_FIELD       USING 'FEBMKA-AZNUM'
                                 P_AZNUM . "  '5'.
  PERFORM BDC_FIELD       USING 'FEBMKA-AZDAT'
                                   DATE1 . "'07.12.2024'.
  PERFORM BDC_FIELD       USING 'FEBMKA-SSALD'
                                  P_SSALD   . " '                      5,646.00'.
  PERFORM BDC_FIELD       USING 'FEBMKA-ESALD'
                                  P_ESALD.     "'                     20,156.00'.
  PERFORM BDC_FIELD       USING 'FEBMKA-BUDTM'
                                 DATE1 . "'07.12.2025'.


  IF 1 = 2 .

    PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0101'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'FEBMKA-BUDTM'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '/00'.
    PERFORM BDC_FIELD       USING 'FEBMKA-BUKRS'
                                   P_BUKRS .                "   '1000'.
    PERFORM BDC_FIELD       USING 'FEBMKA-HBKID'
                                    P_HBKID."'AXICH'.
    PERFORM BDC_FIELD       USING 'FEBMKA-HKTID'
                                    P_HKTID."'AXC01'.
    PERFORM BDC_FIELD       USING 'FEBMKA-AZNUM'
                                  P_AZNUM."'3'.

    PERFORM BDC_FIELD       USING 'FEBMKA-AZDAT'
                                  DATE1."'28.09.2017'.
    PERFORM BDC_FIELD       USING 'FEBMKA-SSALD'
                                   P_SSALD.                 " ' 14100'.
    PERFORM BDC_FIELD       USING 'FEBMKA-ESALD'
                                  P_ESALD.                  "'15100'.

    PERFORM BDC_FIELD       USING 'FEBMKA-BUDTM'
                                 DATE1." '28.09.2017'.

    PERFORM BDC_DYNPRO      USING 'SAPMF40K' '8000'.
***  PERFORM bdc_field       USING 'BDC_CURSOR'
***                                'FEBMKK-PRCTR_KF(01)'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '/00'.


    PERFORM BDC_FIELD       USING 'FEBMKA-BANKL'
                                   P_BANKL  . " 'KKBK0000638'.
    PERFORM BDC_FIELD       USING 'FEBMKA-BANKN'
                                    P_BANKN . " '06382080000012'.
    PERFORM BDC_FIELD       USING 'FEBMKA-WAERS'
                                  'INR'.
    PERFORM BDC_FIELD       USING 'FEBMKA-AZNUM'
                                    P_AZNUM . " '5'.
    PERFORM BDC_FIELD       USING 'FEBMKA-AZDAT'
                                    DATE1 . " '07.12.2024'.
    PERFORM BDC_FIELD       USING 'FEBMKA-SSALD'
                                  '                           5646'.
    PERFORM BDC_FIELD       USING 'FEBMKA-ESALD'
                                  '                          20156'.
    PERFORM BDC_FIELD       USING 'FEBMKA-BUDTM'
                                    DATE1 . "'07.12.2025'.
*    BREAK-POINT.
  ENDIF.

  DESCRIBE TABLE IT_TAB LINES LV_LINES .

  LOOP AT IT_TAB INTO CA_TAB .
    WA_TAB = CA_TAB.
    LV_IND =  SY-TABIX.
    LV_ROW = 1 + SY-TABIX.

    IF LV_IND LT LV_LINES.
      PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0220'.
***      PERFORM bdc_field       USING 'BDC_CURSOR'
***                                    'FEBMKK-PRCTR_KF(01)'.
      PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                    '=ZINS'.
      PERFORM BDC_FIELD       USING 'FEBMKA-VGMAN(01)'
                                    WA_TAB-VGMAN."'PYMT'.
      PERFORM BDC_FIELD       USING 'FEBEP-VALUT(01)'
                                    WA_TAB-VALUT."'28.09.2017'.
      PERFORM BDC_FIELD       USING 'FEBMKA-KWBTR(01)'
                                   WA_TAB-KWBTR." '          -3000'.
      PERFORM BDC_FIELD       USING 'FEBMKK-BELNR(01)'
                                   WA_TAB-BELNR.
*
*      PERFORM bdc_field       USING 'FEBMKK-CHECT_KF(01)'
*                                    wa_tab-chect_kf."'9941'."
*      PERFORM bdc_field       USING 'FEBMKK-PRCTR_KF(01)'
*                                    wa_tab-prctr_kf.        "'110199'.
    ENDIF.
*if LV_IND  > 2.
*perform bdc_dynpro      using 'SAPMF40K' '8000'.
*perform bdc_field       using 'BDC_CURSOR'
*                              'FEBMKK-PRCTR_KF(01)'.
*perform bdc_field       using 'BDC_OKCODE'
*                              '=ZINS'.
*perform bdc_field       using 'FEBMKA-VGMAN(01)'
*                              WA_TAB-VGMAN."'PYMT'.
*perform bdc_field       using 'FEBEP-VALUT(01)'
*                              WA_TAB-VALUT."'28.09.2017'.
*perform bdc_field       using 'FEBMKA-KWBTR(01)'
*                             WA_TAB-KWBTR." '          -3000'.
**perform bdc_field       using 'FEBMKA-BELNR(01)'
**                             WA_TAB-BELNR.
*
*perform bdc_field       using 'FEBMKK-CHECT_KF(01)'
*                              WA_TAB-CHECT_KF."'9941'.
*perform bdc_field       using 'FEBMKK-PRCTR_KF(01)'
*                              WA_TAB-PRCTR_KF."'110199'.
*
*
*endif.
    IF LV_IND GE LV_LINES .
      PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0220'.
***      PERFORM bdc_field       USING 'BDC_CURSOR'
***                                    'FEBMKK-PRCTR_KF(01)'.
      PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                    '=SICH'.
      PERFORM BDC_FIELD       USING 'FEBMKA-VGMAN(01)'
                                 WA_TAB-VGMAN."  'PYMT'."
      PERFORM BDC_FIELD       USING 'FEBEP-VALUT(01)'
                                    WA_TAB-VALUT."'28.09.2017'.
      PERFORM BDC_FIELD       USING 'FEBMKA-KWBTR(01)'
                                   WA_TAB-KWBTR." '          -3000'.
      PERFORM BDC_FIELD       USING 'FEBMKK-BELNR(01)'
                                   WA_TAB-BELNR.

*      PERFORM bdc_field       USING 'FEBMKK-CHECT_KF(01)'
*                                    wa_tab-chect_kf."'9941'."
*      PERFORM bdc_field       USING 'FEBMKK-PRCTR_KF(01)'
*                                    wa_tab-prctr_kf.        "'110199'.
    ENDIF.
  ENDLOOP .
*
*      PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0102'.
*      PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                    'FEBMKA-BUKRS'.
*      PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                    '=BUCH'.

  PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0102'.
  PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                'FEBMKA-BANKL'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '=BUCH'.

  PERFORM BDC_DYNPRO      USING 'SAPMSSY0' '0120'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '=&F03'.

  PERFORM BDC_DYNPRO      USING 'SAPMF40K' '0102'.
  PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                '/EABBR'.

  PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                'FEBMKA-BANKL'.


*perform bdc_field       using 'FEBMKA-BUKRS'
*                              p_bukrs.
*perform bdc_field       using 'FEBMKA-HBKID'
*                              p_hbkid.
*perform bdc_field       using 'FEBMKA-HKTID'
*                              p_hktid.
*perform bdc_field       using 'FEBMKA-AZNUM'
*                              p_aznum.
*perform bdc_field       using 'FEBMKA-AZDAT'
*                             date1.
*perform bdc_field       using 'FEBMKA-SSALD'
*                              p_ssald."'14,100.00'.
*perform bdc_field       using 'FEBMKA-ESALD'
*                              p_esald."'15,100.00'.
*perform bdc_field       using 'FEBMKA-BUDTM'
*                              date1."'28.09.2017'.

*  ENDLOOP.

*  ENDIF.

  REFRESH MESS_TAB.

*  P_MODE = 'A' .

  WA_OPT-DEFSIZE = 'X'.
  WA_OPT-DISMODE = P_MODE.



  CALL TRANSACTION 'FF67' USING BDCDATA_TAB OPTIONS FROM WA_OPT.


*  CALL TRANSACTION 'FF67'
*               USING BDCDATA_TAB
*                MODE P_MODE
*       MESSAGES INTO MESS_TAB.
*    BREAK-POINT.
  IF MESS_TAB[] IS NOT INITIAL.
    READ TABLE MESS_TAB INTO WA_MESS_TAB WITH KEY MSGTYP = 'E'.
    IF SY-SUBRC IS INITIAL.
      LOOP AT MESS_TAB[] INTO WA_MESS_TAB . "WITH KEY MSGTYP.
*      IF SY-SUBRC IS INITIAL.
        CALL FUNCTION 'MESSAGE_TEXT_BUILD'
          EXPORTING
            MSGID               = WA_MESS_TAB-MSGID
            MSGNR               = WA_MESS_TAB-MSGNR
            MSGV1               = WA_MESS_TAB-MSGV1
            MSGV2               = WA_MESS_TAB-MSGV2
            MSGV3               = WA_MESS_TAB-MSGV3
            MSGV4               = WA_MESS_TAB-MSGV4
          IMPORTING
            MESSAGE_TEXT_OUTPUT = IT_ERR-SAPMESSAGE.

        WRITE : / IT_ERR-SAPMESSAGE.

      ENDLOOP.
**       WRITE : / 'Data upload ERROR in Row' .
    ELSE.
      WRITE : / 'Data upload sucessfull'.
    ENDIF.

    CLEAR : WA_TAB,MESS_TAB.
  ENDIF.


ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  bdc_dynpro
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->PROGRAM    text
*      -->DYNPRO     text
*----------------------------------------------------------------------*
FORM BDC_DYNPRO USING PROGRAM DYNPRO.
  CLEAR WA_BDCDATA.
  WA_BDCDATA-PROGRAM  = PROGRAM.
  WA_BDCDATA-DYNPRO   = DYNPRO.
  WA_BDCDATA-DYNBEGIN = 'X'.
  APPEND WA_BDCDATA TO BDCDATA_TAB.
ENDFORM.                    "bdc_dynpro

*----------------------------------------------------------------------*
*        Insert field                                                  *
*----------------------------------------------------------------------*
FORM BDC_FIELD USING FNAM FVAL.
  CLEAR WA_BDCDATA.
  WA_BDCDATA-FNAM = FNAM.
  WA_BDCDATA-FVAL = FVAL.
  CONDENSE WA_BDCDATA-FVAL.
  APPEND WA_BDCDATA TO BDCDATA_TAB.
ENDFORM.                    "bdc_field

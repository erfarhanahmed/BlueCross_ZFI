REPORT YBDC_PA40
       NO STANDARD PAGE HEADING LINE-SIZE 255.

INCLUDE BDCRECX1.


TYPE-POOLS: TRUXS.


"parameters: dataset(132) lower case.
***    DO NOT CHANGE - the generated data section - DO NOT CHANGE    ***
*
*   If it is nessesary to change the data section use the rules:
*   1.) Each definition of a field exists of two lines
*   2.) The first line shows exactly the comment
*       '* data element: ' followed with the data element
*       which describes the field.
*       If you don't have a data element use the
*       comment without a data element name
*   3.) The second line shows the fieldname of the
*       structure, the fieldname must consist of
*       a fieldname and optional the character '_' and
*       three numbers and the field length in brackets
*   4.) Each field must be type C.
*
*** Generated data section with specific formatting - DO NOT CHANGE  ***
DATA: FILENAME TYPE TRUXS_T_TEXT_DATA,
      W_ANS TYPE STRING.
DATA V_LINE(3) TYPE N.
"DATA CNT(4) TYPE N.
DATA : FNAM(20) TYPE C,
       CNT      TYPE C.

PARAMETERS: P_FILE LIKE RLGRAP-FILENAME DEFAULT 'd:\PA40.txt'.

START-OF-SELECTION.
  W_ANS = P_FILE.

*  DATA: BEGIN OF ITAB OCCURS 0,
** data element: PERNR_D
*          PERNR_001(008),   "employee code
** data element: EINDA
*          EINDA_002(010),   "joining date
** data element: SELEC
*          SELEC_01_003(001),
*
*** data element: PERNR_D
**        PERNR_004(008),
*** data element: BEGDA
**        BEGDA_005(010),
*** data element: ENDDA
**        ENDDA_006(010),
*
** data element: MASSN
*          MASSN_007(002),
** data element: MASSG
*          MASSG_008(002),
** data element: PLANS
*          PLANS_009(008),
** data element: PERSA
*          WERKS_010(004),
** data element: PERSG
*          PERSG_011(001),
** data element: PERSK
*          PERSK_012(002),
*
*** data element: PERNR_D
**        PERNR_013(008),
*** data element: BEGDA
**        BEGDA_014(010),
*** data element: ENDDA
**        ENDDA_015(010),
*
** data element: MASSN
*          MASSN_016(002),
** data element: MASSG
*          MASSG_017(002),
*
*** data element: PLANS
**        PLANS_018(008),
*
** data element: PERSA
*          WERKS_019(004),
** data element: PERSG
*          PERSG_020(001),
** data element: PERSK
*          PERSK_021(002),
*
** data element: ANREX
*          ANREX_031(005),
** data element: PAD_NACHN
*          NACHN_032(040),
** data element: PAD_VORNA
*          VORNA_033(040),
** data element: GESCH
*          GESCH_034(003),
** data element: PAD_SPRAS
*          SPRSL_035(002),
** data element: GBDAT
*          GBDAT_036(010),
** data element: NATSL
*          NATIO_037(003),
*
*** data element: BEGDA
**        BEGDA_022(010),
*** data element: ENDDA
**        ENDDA_023(010),
*
** data element: BTRTL
*          BTRTL_024(004),
** data element: GSBER
*          GSBER_025(004),
** data element: ABKRS
*          ABKRS_026(002),
*
*** data element: PLANS
**        PLANS_027(008),
*** data element: ORGEH
**        ORGEH_028(008),
*** data element: BEGDA
**        BEGDA_029(010),
*** data element: ENDDA
**        ENDDA_030(010),
*
*
*
*** data element: BEGDA
**        BEGDA_038(010),
*** data element: ENDDA
**        ENDDA_039(010),
*
** data element: PAD_ORT01
*          ORT01_040(040),
** data element: PAD_ORT02
*          ORT02_041(040),
** data element: LAND1
*          LAND1_042(003),
*         END OF ITAB .

*** End generated data section ***


  DATA: BEGIN OF ITAB OCCURS 0,
          PERNR(008),   "employee code
          EINDA(010),   "joining date
          PLANS(008),
          ANREX(005),
          NACHN(040),
          VORNA(040),
          GBDAT(010),
          BTRTL(004),
         END OF ITAB .


START-OF-SELECTION.
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = W_ANS
      FILETYPE                = 'ASC'
      HAS_FIELD_SEPARATOR     = 'X'
    TABLES
      DATA_TAB                = ITAB
    EXCEPTIONS
      FILE_OPEN_ERROR         = 1
      FILE_READ_ERROR         = 2
      NO_BATCH                = 3
      GUI_REFUSE_FILETRANSFER = 4
      INVALID_TYPE            = 5
      NO_AUTHORITY            = 6
      UNKNOWN_ERROR           = 7
      BAD_DATA_FORMAT         = 8
      HEADER_NOT_ALLOWED      = 9
      SEPARATOR_NOT_ALLOWED   = 10
      HEADER_TOO_LONG         = 11
      UNKNOWN_DP_ERROR        = 12
      ACCESS_DENIED           = 13
      DP_OUT_OF_MEMORY        = 14
      DISK_FULL               = 15
      DP_TIMEOUT              = 16
      OTHERS                  = 17.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
  CNT = 1.

*
*perform open_dataset using dataset.
*perform open_group.
*
*do.

*read dataset dataset into itab.
*if sy-subrc <> 0. exit. endif.


  DELETE ITAB WHERE pernr IS INITIAL.
  LOOP AT ITAB.
    PERFORM BDC_DYNPRO      USING 'SAPMP50A' '2000'.

    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'RP50G-EINDA'.

    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=PICK'.

    PERFORM BDC_FIELD       USING 'RP50G-PERNR'
                                  ITAB-PERNR.

    PERFORM BDC_FIELD       USING 'RP50G-EINDA'
                                  ITAB-EINDA.

    PERFORM BDC_FIELD       USING 'RP50G-SELEC(01)'
                                  'X'.

*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  'UPD'.


    PERFORM BDC_DYNPRO      USING 'MP000000' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'PSPAR-PERSK'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.

    PERFORM BDC_FIELD       USING 'PSPAR-PERNR'
                                  ITAB-PERNR.

    PERFORM BDC_FIELD       USING 'P0000-BEGDA'
                                  ITAB-EINDA.

    PERFORM BDC_FIELD       USING 'P0000-ENDDA'
                                  '31.12.9999'.

    PERFORM BDC_FIELD       USING 'P0000-MASSN'
                                  '01'.

    PERFORM BDC_FIELD       USING 'P0000-MASSG'
                                  '01'.

    PERFORM BDC_FIELD       USING 'PSPAR-PLANS'
                                  ITAB-PLANS.

    PERFORM BDC_FIELD       USING 'PSPAR-WERKS'
                                  '1200'.

    PERFORM BDC_FIELD       USING 'PSPAR-PERSG'
                                  '1'.

    PERFORM BDC_FIELD       USING 'PSPAR-PERSK'
                                  'AH'.

    PERFORM BDC_DYNPRO      USING 'MP000200' '2040'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'P0002-NATIO'.

    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.

    PERFORM BDC_FIELD       USING 'P0002-BEGDA'
                                  ITAB-EINDA.           "DATE OF JOINING

    PERFORM BDC_FIELD       USING 'P0002-ENDDA'
                                  '31.12.9999'.

    PERFORM BDC_FIELD       USING 'Q0002-ANREX'
                                  ITAB-ANREX.           "GENDER

    PERFORM BDC_FIELD       USING 'P0002-NACHN'
                                  ITAB-NACHN.           "LAST NAME

    PERFORM BDC_FIELD       USING 'P0002-VORNA'
                                  ITAB-VORNA.           "FIRST NAME

    PERFORM BDC_FIELD       USING 'P0002-GESCH'
                                  '1'.

    PERFORM BDC_FIELD       USING 'P0002-SPRSL'
                                  'EN'.

    PERFORM BDC_FIELD       USING 'P0002-GBDAT'
                                  ITAB-GBDAT.           "DATE OF BIRTH

    PERFORM BDC_FIELD       USING 'P0002-NATIO'
                                  'IN'.

    PERFORM BDC_DYNPRO      USING 'MP000100' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'P0001-GSBER'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.

    PERFORM BDC_FIELD       USING 'P0001-BEGDA'
                                  ITAB-EINDA.           "DATE OF JOINING

    PERFORM BDC_FIELD       USING 'P0001-ENDDA'
                                  '31.12.9999'.

    PERFORM BDC_FIELD       USING 'P0001-BTRTL'
                                  ITAB-BTRTL.           "DEPT. (SUB AREA)

    PERFORM BDC_FIELD       USING 'P0001-GSBER'
                                  '1100'.

    PERFORM BDC_FIELD       USING 'P0001-ABKRS'
                                  '01'.

    PERFORM BDC_FIELD       USING 'P0001-PLANS'
                                  ITAB-PLANS.

    PERFORM BDC_DYNPRO      USING 'MP000600' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'P0006-ORT01'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.
    PERFORM BDC_FIELD       USING 'P0006-BEGDA'
                                  ITAB-EINDA.
    PERFORM BDC_FIELD       USING 'P0006-ENDDA'
                                  '31.12.9999'.
    PERFORM BDC_FIELD       USING 'P0006-ORT01'
                                  'MUMBAI'.
    PERFORM BDC_FIELD       USING 'P0006-LAND1'
                                  'IN'.
    PERFORM BDC_DYNPRO      USING 'MP000600' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'P0006-ORT01'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.
    PERFORM BDC_FIELD       USING 'P0006-BEGDA'
                                  ITAB-EINDA.
    PERFORM BDC_FIELD       USING 'P0006-ENDDA'
                                  '31.12.9999'.
    PERFORM BDC_FIELD       USING 'P0006-ORT01'
                                  'MUMBAI'.
    PERFORM BDC_FIELD       USING 'P0006-LAND1'
                                  'IN'.
    PERFORM BDC_DYNPRO      USING 'MP010500' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'P0105-USRID'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '=UPD'.
    PERFORM BDC_FIELD       USING 'P0105-BEGDA'
                                  ITAB-EINDA.
    PERFORM BDC_FIELD       USING 'P0105-ENDDA'
                                  '31.12.9999'.
    PERFORM BDC_FIELD       USING 'P0105-USRID'
                                  ITAB-PERNR.
    PERFORM BDC_DYNPRO      USING 'SAPMP50A' '2000'.
    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
                                  '/EBCK'.
    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
                                  'RP50G-PERNR'.
    PERFORM BDC_TRANSACTION USING 'PA40'.

  ENDLOOP.







*    PERFORM BDC_FIELD       USING 'P0000-MASSN'
*                                  ITAB-MASSN_007.
*    PERFORM BDC_FIELD       USING 'P0000-MASSG'
*                                  ITAB-MASSG_008.
*    PERFORM BDC_FIELD       USING 'PSPAR-PLANS'
*                                  ITAB-PLANS_009.
*    PERFORM BDC_FIELD       USING 'PSPAR-WERKS'
*                                  ITAB-WERKS_010.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSG'
*                                  ITAB-PERSG_011.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSK'
*                                  ITAB-PERSK_012.
*    PERFORM BDC_DYNPRO      USING 'MP000000' '2000'.
**    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
**                                  'PSPAR-PERNR'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'PSPAR-PLANS'.
*
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*
*    "*************** screen 3 *******************
*
**        ANREX_031(005),
**        NACHN_032(040),
**        VORNA_033(040),
**        GESCH_034(003),
**        SPRSL_035(002),
**        GBDAT_036(010),
**        NATIO_037(003),
*
**    PERFORM BDC_FIELD       USING 'P0002-BEGDA'
**                                  ITAB-NACHN_032.
*
*    PERFORM BDC_DYNPRO      USING 'MP000200' '2040'.
*
*    PERFORM BDC_FIELD       USING 'Q0002-ANREX'
*                                  ITAB-ANREX_031.
*    PERFORM BDC_FIELD       USING 'P0002-NACHN'
*                                  ITAB-NACHN_032.
*    PERFORM BDC_FIELD       USING 'P0002-VORNA'
*                                  ITAB-VORNA_033.
*    PERFORM BDC_FIELD       USING 'P0002-GESCH'
*                                  ITAB-GESCH_034.
*    PERFORM BDC_FIELD       USING 'P0002-SPRSL'
*                                  ITAB-SPRSL_035.
*    PERFORM BDC_FIELD       USING 'P0002-GBDAT'
*                                  ITAB-GBDAT_036.
*    PERFORM BDC_FIELD       USING 'P0002-NATIO'
*                                  ITAB-NATIO_037.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'P0002-NATIO'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*
**    PERFORM BDC_DYNPRO      USING 'MP000600' '2000'.
**    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
**                                  'P0006-ORT02'.
**    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
**                                  '=UPD'.
*
*    "***********************************************************
*
*
*    "******************** screen 4 *********************************
*
**        BTRTL_024(004),
**        GSBER_025(004),
**        ABKRS_026(002),
*
*    PERFORM BDC_DYNPRO      USING 'MP000100' '2000'.
*
*    PERFORM BDC_FIELD       USING 'P0001-BTRTL'
*                                  ITAB-BTRTL_024.
*    PERFORM BDC_FIELD       USING 'P0001-GSBER'
*                                  ITAB-GSBER_025.
*    PERFORM BDC_FIELD       USING 'P0001-ABKRS'
*                                  ITAB-ABKRS_026.
*
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'P0001-ABKRS'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*
*
*    "*********************** need to check whether this one is needed ****************************
*
**    PERFORM BDC_FIELD       USING 'P0000-MASSN'
**                                  ITAB-MASSN_016.
**    PERFORM BDC_FIELD       USING 'P0000-MASSG'
**                                  ITAB-MASSG_017.
**    PERFORM BDC_FIELD       USING 'PSPAR-WERKS'
**                                  ITAB-WERKS_019.
**    PERFORM BDC_FIELD       USING 'PSPAR-PERSG'
**                                  ITAB-PERSG_020.
**    PERFORM BDC_FIELD       USING 'PSPAR-PERSK'
**                                  ITAB-PERSK_021.
**    PERFORM BDC_DYNPRO      USING 'MP000100' '2000'.
**    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
**                                  'P0001-GSBER'.
**    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
**                                  '=UPD'.
*
*    "******************* screen 5 *******************************
**
**        ORT01_040(040),
**        ORT02_041(040),
**        LAND1_042(003),
*
*    PERFORM BDC_DYNPRO      USING 'MP000600' '2000'.
*
*    PERFORM BDC_FIELD       USING 'P0006-ORT01'
*                                  ITAB-ORT01_040.
*    PERFORM BDC_FIELD       USING 'P0006-ORT02'
*                                  ITAB-ORT02_041.
*    PERFORM BDC_FIELD       USING 'P0006-LAND1'
*                                  ITAB-LAND1_042.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '/EBCK'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'RP50G-PERNR'.
*    PERFORM BDC_TRANSACTION USING 'PA40'.

*  ENDLOOP.

*PARAMETERS: DATASET(132) LOWER CASE.
****    DO NOT CHANGE - the generated data section - DO NOT CHANGE    ***
**
**   If it is nessesary to change the data section use the rules:
**   1.) Each definition of a field exists of two lines
**   2.) The first line shows exactly the comment
**       '* data element: ' followed with the data element
**       which describes the field.
**       If you don't have a data element use the
**       comment without a data element name
**   3.) The second line shows the fieldname of the
**       structure, the fieldname must consist of
**       a fieldname and optional the character '_' and
**       three numbers and the field length in brackets
**   4.) Each field must be type C.
**
**** Generated data section with specific formatting - DO NOT CHANGE  ***
*DATA: BEGIN OF RECORD,
** data element: PERNR_D
*        PERNR_001(008),
** data element: EINDA
*        EINDA_002(010),
** data element: SELEC
*        SELEC_01_003(001),
** data element: PERNR_D
*        PERNR_004(008),
** data element: BEGDA
*        BEGDA_005(010),
** data element: ENDDA
*        ENDDA_006(010),
** data element: MASSN
*        MASSN_007(002),
** data element: MASSG
*        MASSG_008(002),
** data element: PLANS
*        PLANS_009(008),
** data element: PERSA
*        WERKS_010(004),
** data element: PERSG
*        PERSG_011(001),
** data element: PERSK
*        PERSK_012(002),
** data element: PERNR_D
*        PERNR_013(008),
** data element: BEGDA
*        BEGDA_014(010),
** data element: ENDDA
*        ENDDA_015(010),
** data element: MASSN
*        MASSN_016(002),
** data element: MASSG
*        MASSG_017(002),
** data element: PLANS
*        PLANS_018(008),
** data element: PERSA
*        WERKS_019(004),
** data element: PERSG
*        PERSG_020(001),
** data element: PERSK
*        PERSK_021(002),
** data element: BEGDA
*        BEGDA_022(010),
** data element: ENDDA
*        ENDDA_023(010),
** data element: BTRTL
*        BTRTL_024(004),
** data element: GSBER
*        GSBER_025(004),
** data element: ABKRS
*        ABKRS_026(002),
** data element: PLANS
*        PLANS_027(008),
** data element: ORGEH
*        ORGEH_028(008),
** data element: BEGDA
*        BEGDA_029(010),
** data element: ENDDA
*        ENDDA_030(010),
** data element: ANREX
*        ANREX_031(005),
** data element: PAD_NACHN
*        NACHN_032(040),
** data element: PAD_VORNA
*        VORNA_033(040),
** data element: GESCH
*        GESCH_034(003),
** data element: PAD_SPRAS
*        SPRSL_035(002),
** data element: GBDAT
*        GBDAT_036(010),
** data element: NATSL
*        NATIO_037(003),
** data element: BEGDA
*        BEGDA_038(010),
** data element: ENDDA
*        ENDDA_039(010),
** data element: PAD_ORT01
*        ORT01_040(040),
** data element: PAD_ORT02
*        ORT02_041(040),
** data element: LAND1
*        LAND1_042(003),
*      END OF RECORD.
*
**** End generated data section ***
*
*START-OF-SELECTION.
*
*  PERFORM OPEN_DATASET USING DATASET.
*  PERFORM OPEN_GROUP.
*
*  DO.
*
*    READ DATASET DATASET INTO RECORD.
*    IF SY-SUBRC <> 0. EXIT. ENDIF.
*
*    PERFORM BDC_DYNPRO      USING 'SAPMP50A' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'RP50G-EINDA'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=PICK'.
*    PERFORM BDC_FIELD       USING 'RP50G-PERNR'
*                                  RECORD-PERNR_001.
*    PERFORM BDC_FIELD       USING 'RP50G-EINDA'
*                                  RECORD-EINDA_002.
*    PERFORM BDC_FIELD       USING 'RP50G-SELEC(01)'
*                                  RECORD-SELEC_01_003.
*    PERFORM BDC_DYNPRO      USING 'MP000000' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'PSPAR-PERSK'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '/00'.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERNR'
*                                  RECORD-PERNR_004.
*    PERFORM BDC_FIELD       USING 'P0000-BEGDA'
*                                  RECORD-BEGDA_005.
*    PERFORM BDC_FIELD       USING 'P0000-ENDDA'
*                                  RECORD-ENDDA_006.
*    PERFORM BDC_FIELD       USING 'P0000-MASSN'
*                                  RECORD-MASSN_007.
*    PERFORM BDC_FIELD       USING 'P0000-MASSG'
*                                  RECORD-MASSG_008.
*    PERFORM BDC_FIELD       USING 'PSPAR-PLANS'
*                                  RECORD-PLANS_009.
*    PERFORM BDC_FIELD       USING 'PSPAR-WERKS'
*                                  RECORD-WERKS_010.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSG'
*                                  RECORD-PERSG_011.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSK'
*                                  RECORD-PERSK_012.
*    PERFORM BDC_DYNPRO      USING 'MP000000' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'PSPAR-PERNR'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERNR'
*                                  RECORD-PERNR_013.
*    PERFORM BDC_FIELD       USING 'P0000-BEGDA'
*                                  RECORD-BEGDA_014.
*    PERFORM BDC_FIELD       USING 'P0000-ENDDA'
*                                  RECORD-ENDDA_015.
*    PERFORM BDC_FIELD       USING 'P0000-MASSN'
*                                  RECORD-MASSN_016.
*    PERFORM BDC_FIELD       USING 'P0000-MASSG'
*                                  RECORD-MASSG_017.
*    PERFORM BDC_FIELD       USING 'PSPAR-PLANS'
*                                  RECORD-PLANS_018.
*    PERFORM BDC_FIELD       USING 'PSPAR-WERKS'
*                                  RECORD-WERKS_019.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSG'
*                                  RECORD-PERSG_020.
*    PERFORM BDC_FIELD       USING 'PSPAR-PERSK'
*                                  RECORD-PERSK_021.
*    PERFORM BDC_DYNPRO      USING 'MP000100' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'P0001-GSBER'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*    PERFORM BDC_FIELD       USING 'P0001-BEGDA'
*                                  RECORD-BEGDA_022.
*    PERFORM BDC_FIELD       USING 'P0001-ENDDA'
*                                  RECORD-ENDDA_023.
*    PERFORM BDC_FIELD       USING 'P0001-BTRTL'
*                                  RECORD-BTRTL_024.
*    PERFORM BDC_FIELD       USING 'P0001-GSBER'
*                                  RECORD-GSBER_025.
*    PERFORM BDC_FIELD       USING 'P0001-ABKRS'
*                                  RECORD-ABKRS_026.
*    PERFORM BDC_FIELD       USING 'P0001-PLANS'
*                                  RECORD-PLANS_027.
*    PERFORM BDC_FIELD       USING 'P0001-ORGEH'
*                                  RECORD-ORGEH_028.
*    PERFORM BDC_DYNPRO      USING 'MP000200' '2040'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'P0002-NATIO'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*    PERFORM BDC_FIELD       USING 'P0002-BEGDA'
*                                  RECORD-BEGDA_029.
*    PERFORM BDC_FIELD       USING 'P0002-ENDDA'
*                                  RECORD-ENDDA_030.
*    PERFORM BDC_FIELD       USING 'Q0002-ANREX'
*                                  RECORD-ANREX_031.
*    PERFORM BDC_FIELD       USING 'P0002-NACHN'
*                                  RECORD-NACHN_032.
*    PERFORM BDC_FIELD       USING 'P0002-VORNA'
*                                  RECORD-VORNA_033.
*    PERFORM BDC_FIELD       USING 'P0002-GESCH'
*                                  RECORD-GESCH_034.
*    PERFORM BDC_FIELD       USING 'P0002-SPRSL'
*                                  RECORD-SPRSL_035.
*    PERFORM BDC_FIELD       USING 'P0002-GBDAT'
*                                  RECORD-GBDAT_036.
*    PERFORM BDC_FIELD       USING 'P0002-NATIO'
*                                  RECORD-NATIO_037.
*    PERFORM BDC_DYNPRO      USING 'MP000600' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'P0006-ORT02'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '=UPD'.
*    PERFORM BDC_FIELD       USING 'P0006-BEGDA'
*                                  RECORD-BEGDA_038.
*    PERFORM BDC_FIELD       USING 'P0006-ENDDA'
*                                  RECORD-ENDDA_039.
*    PERFORM BDC_FIELD       USING 'P0006-ORT01'
*                                  RECORD-ORT01_040.
*    PERFORM BDC_FIELD       USING 'P0006-ORT02'
*                                  RECORD-ORT02_041.
*    PERFORM BDC_FIELD       USING 'P0006-LAND1'
*                                  RECORD-LAND1_042.
*    PERFORM BDC_DYNPRO      USING 'SAPMP50A' '2000'.
*    PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                  '/EBCK'.
*    PERFORM BDC_FIELD       USING 'BDC_CURSOR'
*                                  'RP50G-PERNR'.
*    PERFORM BDC_TRANSACTION USING 'PA40'.
*
*  ENDDO.
*
*  PERFORM CLOSE_GROUP.
*  PERFORM CLOSE_DATASET USING DATASET.

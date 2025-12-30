*&---------------------------------------------------------------------*
*& Report ZHRMTHREAD_POSITION_CREATE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZHRMTHREAD_POSITION_CREATE.

TYPES: BEGIN OF TY_POSITION,
         SERIAL_NUMBER TYPE I,
         COMPANY_CODE   TYPE CHAR5,
         POSITION_CODE TYPE CHAR8,
         POSITION_NAME TYPE CHAR8,
       END OF TY_POSITION.

TYPES TY_POSITION_TAB TYPE STANDARD TABLE OF TY_POSITION WITH EMPTY KEY.

TYPES: BEGIN OF TY_TOKEN,
         ACCESS_TOKEN TYPE STRING,
         TOKEN_TYPE   TYPE STRING,
         EXPIRES_IN   TYPE I,
         USERNAME     TYPE STRING,
         DBNAME       TYPE STRING,
       END OF TY_TOKEN.

DATA: GV_TOKEN    TYPE STRING,
      GT_POSITION TYPE TY_POSITION_TAB,
      WA_POSITION TYPE TY_POSITION.


TYPES: BEGIN OF record,
         SEARK(012),            " Search Term
         BEGDA(010),            "start date
         ENDDA(010),            "To date
         SHORT(012),            " Short text
         STEXT(040),            " Long Text
         SOBID(045),            " ID of Related Object
       END OF record.

       TYPES : BEGIN OF TY_MSG,
          POSITION_CODE TYPE STRING,
          POSITION_NAME TYPE STRING,
          MSG_TYPE     TYPE BDC_MART,
          MSG          TYPE STRING,
        END OF TY_MSG.

DATA : it_final  TYPE TABLE OF record,
       wa_final  TYPE record.
DATA : it_bdc TYPE TABLE OF bdcdata WITH HEADER LINE,
       it_raw TYPE truxs_t_text_data,
       GT_BDC      TYPE STANDARD TABLE OF BDCDATA.
DATA :IT_BDCMSGCOLL TYPE STANDARD TABLE OF BDCMSGCOLL,
      WA_BDCMSGCOLL TYPE BDCMSGCOLL,
      IT_MSG        TYPE TABLE OF TY_MSG,
      WA_MSG        TYPE TY_MSG,
      V_MSG         TYPE STRING,
      LT_FCAT       TYPE STANDARD TABLE OF SLIS_FIELDCAT_ALV,
      LS_FCAT       TYPE SLIS_FIELDCAT_ALV,
      LS_LAYOUT     TYPE  SLIS_LAYOUT_ALV,
      IS_LAYOUT     TYPE SLIS_LAYOUT_ALV,
      LV_LOCAT      TYPE STRING.



CONSTANTS:
  GC_TOKEN_URL TYPE STRING VALUE 'https://apipoint.hrmthread.com/hrmthreadapi/api/v1/Token',
  GC_DATA_URL  TYPE STRING VALUE 'https://apipoint.hrmthread.com/hrmthreadapi/api/v1/CommonAPI'.

CONSTANTS:
  GC_USERNAME    TYPE STRING VALUE '200',
  GC_PASSWORD    TYPE STRING VALUE '3644a684f98ea8fe223c713b77189a77',
  GC_CLIENTKEY   TYPE STRING VALUE 'bclpl',
  GC_COMPANYCODE TYPE STRING VALUE 'bclpl'.

START-OF-SELECTION.

  PERFORM GET_TOKEN USING GC_TOKEN_URL CHANGING GV_TOKEN.
  IF GV_TOKEN IS INITIAL.
    WRITE: / 'Token not received or token call failed.'.
    EXIT.
  ENDIF.

  DATA: LV_JSON TYPE STRING,
        LV_SP   TYPE STRING,
        LV_EMP  TYPE STRING.

  LV_SP  = '[Position] ''bclpl'''.   ",''2024-01-01'',''2024-12-31''
  LV_EMP = ''.

  PERFORM CALL_POSITION_API   USING GC_DATA_URL GV_TOKEN LV_SP LV_EMP CHANGING LV_JSON.
  IF LV_JSON IS INITIAL.
    WRITE: / 'No JSON data received from CommonAPI.'.
    EXIT.
  ENDIF.

  PERFORM PARSE_POSITION_JSON USING LV_JSON CHANGING GT_POSITION.
  IF GT_POSITION IS INITIAL.
    WRITE: / 'Parsed position table is empty.'.
    EXIT.
  ENDIF.


  LOOP AT GT_POSITION INTO WA_POSITION.

  wa_final-seark = wa_position-position_code.
  wa_final-begda = '01.01.1900'.    "|{ sy-datum DATE = USER }|.
  wa_final-endda = '31.12.9999'.
  wa_final-short = wa_position-position_name.
  wa_final-stext = wa_position-position_name.
  wa_final-sobid = ''.

  APPEND wa_final TO it_final.
  CLEAR wa_final.

    ENDLOOP.

PERFORM data_upload.
PERFORM POSITION_DATA_STATUS.

*&---------------------------------------------------------------------*
*& Form GET_TOKEN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GC_TOKEN_URL
*&      <-- GV_TOKEN
*&---------------------------------------------------------------------*
FORM GET_TOKEN  USING    IV_URL    TYPE STRING
                CHANGING EV_TOKEN  TYPE STRING.

  DATA: LO_CLIENT  TYPE REF TO IF_HTTP_CLIENT,
        LO_REQUEST TYPE REF TO IF_HTTP_REQUEST,
        LV_BODY    TYPE STRING,
        LV_CODE    TYPE I,
        LV_REASON  TYPE STRING,
        LV_JSON    TYPE STRING,
        LS_TOK     TYPE TY_TOKEN.

  CLEAR EV_TOKEN.

  TRY.
      CL_HTTP_CLIENT=>CREATE_BY_URL(
        EXPORTING
          URL    = IV_URL
        IMPORTING
          CLIENT = LO_CLIENT ).

      LO_REQUEST = LO_CLIENT->REQUEST.

      LV_BODY = |grant_type=password| &&
                |&Username={ CL_HTTP_UTILITY=>ESCAPE_URL( GC_USERNAME ) }| &&
                |&Password={ CL_HTTP_UTILITY=>ESCAPE_URL( GC_PASSWORD ) }| &&
                |&clientKey={ CL_HTTP_UTILITY=>ESCAPE_URL( GC_CLIENTKEY ) }| &&
                |&companyCode={ CL_HTTP_UTILITY=>ESCAPE_URL( GC_COMPANYCODE ) }|.

      LO_REQUEST->SET_METHOD( 'POST' ).
      LO_REQUEST->SET_HEADER_FIELD( NAME = 'Content-Type' VALUE = 'application/x-www-form-urlencoded' ).
      LO_REQUEST->SET_HEADER_FIELD( NAME = 'Accept' VALUE = 'application/json' ).
      LO_REQUEST->SET_CDATA( LV_BODY ).

      LO_CLIENT->SEND( ).
      LO_CLIENT->RECEIVE( ).

      LO_CLIENT->RESPONSE->GET_STATUS( IMPORTING CODE = LV_CODE REASON = LV_REASON ).
      IF LV_CODE <> 200.
        WRITE: / 'Token call failed: HTTP', LV_CODE, LV_REASON.
        RETURN.
      ENDIF.

      LV_JSON = LO_CLIENT->RESPONSE->GET_CDATA( ).
      CLEAR LS_TOK.
      /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON = LV_JSON CHANGING DATA = LS_TOK ).
      EV_TOKEN = LS_TOK-ACCESS_TOKEN.

    CATCH CX_ROOT INTO DATA(LX1).
      WRITE: / 'Exception in GET_TOKEN:', LX1->GET_TEXT( ).
      CLEAR EV_TOKEN.
  ENDTRY.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CALL_POSITION_API
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GC_DATA_URL
*&      --> GV_TOKEN
*&      --> LV_SP
*&      --> LV_EMP
*&      <-- LV_JSON
*&---------------------------------------------------------------------*
FORM CALL_POSITION_API  USING IV_URL    TYPE STRING
                             IV_TOKEN  TYPE STRING
                             IV_SP     TYPE STRING
                             IV_EMP    TYPE STRING
                    CHANGING EV_JSON   TYPE STRING.

  DATA: LO_CLIENT  TYPE REF TO IF_HTTP_CLIENT,
        LO_REQUEST TYPE REF TO IF_HTTP_REQUEST,
        LV_CODE    TYPE I,
        LV_REASON  TYPE STRING,
        LV_AUTH    TYPE STRING,
        LV_BODY    TYPE STRING.

  CLEAR EV_JSON.

  TRY.
      CL_HTTP_CLIENT=>CREATE_BY_URL(
        EXPORTING
          URL    = IV_URL
        IMPORTING
          CLIENT = LO_CLIENT ).

      LO_REQUEST = LO_CLIENT->REQUEST.
      CONCATENATE 'Bearer' IV_TOKEN INTO LV_AUTH SEPARATED BY SPACE.

      LV_BODY = |SP={ CL_HTTP_UTILITY=>ESCAPE_URL( IV_SP ) }| &&
                |&EmployeeCode={ CL_HTTP_UTILITY=>ESCAPE_URL( IV_EMP ) }|.

      LO_REQUEST->SET_METHOD( 'POST' ).
      LO_REQUEST->SET_HEADER_FIELD( NAME = 'Authorization' VALUE = LV_AUTH ).
      LO_REQUEST->SET_HEADER_FIELD( NAME = 'Content-Type' VALUE = 'application/x-www-form-urlencoded' ).
      LO_REQUEST->SET_HEADER_FIELD( NAME = 'Accept' VALUE = 'application/json' ).
      LO_REQUEST->SET_CDATA( LV_BODY ).

      LO_CLIENT->SEND( ).
      LO_CLIENT->RECEIVE( ).

      LO_CLIENT->RESPONSE->GET_STATUS( IMPORTING CODE = LV_CODE REASON = LV_REASON ).
      IF LV_CODE <> 200.
        WRITE: / 'Data call failed: HTTP', LV_CODE, LV_REASON.
        RETURN.
      ENDIF.

      EV_JSON = LO_CLIENT->RESPONSE->GET_CDATA( ).

    CATCH CX_ROOT INTO DATA(LX2).
      WRITE: / 'Exception in CALL_POSITION_API:', LX2->GET_TEXT( ).
      CLEAR EV_JSON.
  ENDTRY.





ENDFORM.
*&---------------------------------------------------------------------*
*& Form PARSE_POSITION_JSON
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LV_JSON
*&      <-- GT_POSITION
*&---------------------------------------------------------------------*
FORM PARSE_POSITION_JSON  USING    IV_JSON TYPE STRING
                         CHANGING CT_POSITION TYPE TY_POSITION_TAB.

  DATA: LT_RAW      TYPE TY_POSITION_TAB,
        LS_RAW      TYPE TY_POSITION,
        LS_POSITION TYPE TY_POSITION.

  CLEAR LT_RAW.
  /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON = IV_JSON CHANGING DATA = LT_RAW ).

  CLEAR CT_POSITION.
  LOOP AT LT_RAW INTO LS_RAW.
    CLEAR LS_POSITION.
    MOVE-CORRESPONDING LS_RAW TO LS_POSITION.
    APPEND LS_POSITION TO CT_POSITION.
  ENDLOOP.


ENDFORM.
*&---------------------------------------------------------------------*
*& Form data_upload
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM DATA_UPLOAD .


*  CALL FUNCTION 'BDC_OPEN_GROUP'
*    EXPORTING
*     CLIENT                    = SY-MANDT
*      group = 'PA13'
*      keep  = 'X'
*      user  = sy-uname
*      prog  = sy-cprog
* EXCEPTIONS
*     CLIENT_INVALID            = 1
*     DESTINATION_INVALID       = 2
*     GROUP_INVALID             = 3
*     GROUP_IS_LOCKED           = 4
*     HOLDDATE_INVALID          = 5
*     INTERNAL_ERROR            = 6
*     QUEUE_ERROR               = 7
*     RUNNING                   = 8
*     SYSTEM_LOCK_ERROR         = 9
*     USER_INVALID              = 10
*     OTHERS                    = 11
*    .
*  IF sy-subrc <> 0.
** Implement suitable error handling here
*  ENDIF.


  LOOP AT it_final INTO wa_final.

    REFRESH: it_bdc.


    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'PM0D1-SEARK'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'           WA_FINAL-SEARK  . "
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
    PERFORM bdc_field       USING 'PPHDR-BEGDA'           WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'PPHDR-ENDDA'           WA_FINAL-ENDDA  .

    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=INSE'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'           WA_FINAL-SEARK  . "
    PERFORM bdc_field       USING 'BDC_CURSOR'          'TT_T777T-ITEXT(01)'.
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
    PERFORM bdc_field       USING 'PPHDR-BEGDA'          WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'PPHDR-ENDDA'          WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'MARKFELD(01)'          'X'.

    PERFORM bdc_dynpro      USING 'MP100000' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1000-STEXT'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=UPD'.
    PERFORM bdc_field       USING 'P1000-BEGDA'         WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1000-ENDDA'         WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1000-SHORT'         WA_FINAL-SHORT .
    PERFORM bdc_field       USING 'P1000-STEXT'         WA_FINAL-STEXT .


    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=INSE'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK  .
    PERFORM bdc_field       USING 'BDC_CURSOR'          'TT_T777T-ITEXT(02)'.
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
    PERFORM bdc_field       USING 'PPHDR-BEGDA'          WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'PPHDR-ENDDA'          WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'MARKFELD(01)'          ''.
    PERFORM bdc_field       USING 'MARKFELD(02)'          'X'.


    PERFORM bdc_dynpro      USING 'MP100100' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1001-SOBID'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
    PERFORM bdc_field       USING 'P1001-BEGDA'         WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1001-ENDDA'         WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1001-RSIGN'          'A'.
    PERFORM bdc_field       USING 'P1001-RELAT'          '003'.
    PERFORM bdc_field       USING 'P1001-SCLAS'          'O'.
    PERFORM bdc_field       USING 'P1001-SOBID'             WA_FINAL-SOBID  .


    PERFORM bdc_dynpro      USING 'MP100100' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1001-BEGDA'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=UPD'.
    PERFORM bdc_field       USING 'P1001-BEGDA'          WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1001-ENDDA'          WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1001-RSIGN'          'A'.
    PERFORM bdc_field       USING 'P1001-RELAT'          '003'.
    PERFORM bdc_field       USING 'P1001-SCLAS'          'O'.
    PERFORM bdc_field       USING 'P1001-SOBID'          WA_FINAL-SOBID  .


    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=INSE'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'             WA_FINAL-SEARK  .
    PERFORM bdc_field       USING 'BDC_CURSOR'          'TT_T777T-ITEXT(06)'.
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
    PERFORM bdc_field       USING 'PPHDR-BEGDA'           WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'PPHDR-ENDDA'           WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'MARKFELD(02)'          ''.
    PERFORM bdc_field       USING 'MARKFELD(06)'          'X'.


    PERFORM bdc_dynpro      USING 'MP100700' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1007-VACAN'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
    PERFORM bdc_field       USING 'P1007-BEGDA'         WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1007-ENDDA'         WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1007-VACAN'          ''.
    PERFORM bdc_field       USING 'P1007-STATUS'          '0'.


    PERFORM bdc_dynpro      USING 'MP100700' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1007-STATUS'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
    PERFORM bdc_field       USING 'P1007-BEGDA'          WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1007-ENDDA'          WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1007-VACAN'          ''.
    PERFORM bdc_field       USING 'P1007-STATUS'          '2'.


    PERFORM bdc_dynpro      USING 'MP100700' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1007-VACAN'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=UPD'.
    PERFORM bdc_field       USING 'P1007-BEGDA'         WA_FINAL-BEGDA  .
    PERFORM bdc_field       USING 'P1007-ENDDA'         WA_FINAL-ENDDA  .
    PERFORM bdc_field       USING 'P1007-VACAN'          ''.
    PERFORM bdc_field       USING 'P1007-STATUS'          '2'.


    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=BACK'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'            WA_FINAL-SEARK  .
*    PERFORM bdc_transaction USING 'PO13'.
*    CALL FUNCTION 'BDC_INSERT'
*      EXPORTING
*        tcode     = 'PO13'
*
*      TABLES
*        dynprotab = it_bdc[]
* EXCEPTIONS
*       INTERNAL_ERROR         = 1
*       NOT_OPEN               = 2
*       QUEUE_ERROR            = 3
*       TCODE_INVALID          = 4
*       PRINTING_INVALID       = 5
*       POSTING_INVALID        = 6
*       OTHERS    = 7
*      .
*    IF sy-subrc <> 0.
** Implement suitable error handling here
*    ENDIF.

    CALL TRANSACTION 'PO13' USING IT_BDC[] MODE 'N' UPDATE 'A' MESSAGES INTO IT_BDCMSGCOLL.

     LOOP AT IT_BDCMSGCOLL INTO WA_BDCMSGCOLL ."FROM 1 TO 1. "WHERE  msgtyp = 'S' ."msgtyp = 'E' or msgtyp = 'W'.
      CALL FUNCTION 'FORMAT_MESSAGE'
        EXPORTING
          ID        = WA_BDCMSGCOLL-MSGID
          LANG      = WA_BDCMSGCOLL-MSGSPRA
          NO        = WA_BDCMSGCOLL-MSGNR
          V1        = WA_BDCMSGCOLL-MSGV1
          V2        = WA_BDCMSGCOLL-MSGV2
          V3        = WA_BDCMSGCOLL-MSGV3
          V4        = WA_BDCMSGCOLL-MSGV4
        IMPORTING
          MSG       = V_MSG
        EXCEPTIONS
          NOT_FOUND = 1.

      WA_MSG-POSITION_CODE = WA_FINAL-SEARK.
      WA_MSG-POSITION_NAME = WA_FINAL-SHORT.
      WA_MSG-MSG_TYPE = WA_BDCMSGCOLL-MSGTYP.


      IF V_MSG IS  NOT INITIAL.

        CONCATENATE WA_MSG-MSG V_MSG INTO WA_MSG-MSG.
        CLEAR V_MSG.
      ENDIF.

      CLEAR:  V_MSG.
      ENDLOOP.

      APPEND WA_MSG TO IT_MSG.
    CLEAR: WA_FINAL, WA_MSG.




*    REFRESH: it_bdc , IT_BDCMSGCOLL.

  ENDLOOP.
*  WRITE:/ 'Please go to tcode- SM35 for the session : PA30'.
*  CALL FUNCTION 'BDC_CLOSE_GROUP'
* EXCEPTIONS
*   NOT_OPEN          = 1
*   QUEUE_ERROR       = 2
*   OTHERS            = 3
*    .
*  IF sy-subrc <> 0.
** Implement suitable error handling here
*  ENDIF.

ENDFORM.

FORM bdc_field USING fnam fval.
  CLEAR it_bdc.
  it_bdc-fnam = fnam.
  it_bdc-fval = fval.
  APPEND it_bdc.
ENDFORM.

FORM bdc_dynpro USING program dynpro.
  CLEAR it_bdc.
  it_bdc-program  = program.
  it_bdc-dynpro   = dynpro.
  it_bdc-dynbegin = 'X'.
  APPEND it_bdc.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form POSITION_DATA_STATUS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM POSITION_DATA_STATUS .

  LS_FCAT-COL_POS = '1'.
  LS_FCAT-FIELDNAME = 'POSITION_CODE'.
  LS_FCAT-SELTEXT_L = 'Employee ID'.
  APPEND LS_FCAT TO LT_FCAT.
  CLEAR LS_FCAT.

  LS_FCAT-COL_POS = '2'.
  LS_FCAT-FIELDNAME = 'POSITION_NAME'.
  LS_FCAT-SELTEXT_L = 'Employee Name'.
  APPEND LS_FCAT TO LT_FCAT.
  CLEAR LS_FCAT.

  LS_FCAT-COL_POS = '3'.
  LS_FCAT-FIELDNAME = 'MSG_TYPE'.
  LS_FCAT-SELTEXT_L = 'Message Type'.
  APPEND LS_FCAT TO LT_FCAT.
  CLEAR LS_FCAT.

  LS_FCAT-COL_POS = '4'.
  LS_FCAT-FIELDNAME = 'MSG'.
  LS_FCAT-SELTEXT_L = 'Message'.
  APPEND LS_FCAT TO LT_FCAT.
  CLEAR LS_FCAT.

  LS_LAYOUT-COLWIDTH_OPTIMIZE = ABAP_TRUE.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-CPROG
      IS_LAYOUT          = IS_LAYOUT
      IT_FIELDCAT        = LT_FCAT
    TABLES
      T_OUTTAB           = IT_MSG
    EXCEPTIONS
      PROGRAM_ERROR      = 1
      OTHERS             = 2.
  .
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.

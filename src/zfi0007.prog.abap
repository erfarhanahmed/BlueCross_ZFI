****&---------------------------------------------------------------------*
REPORT ZFI0007   "report ZPM40
       NO STANDARD PAGE HEADING LINE-SIZE 255.


TYPES: BEGIN OF record,
         SEARK(012),            " Personnel number
         BEGDA(010),            "start date
         ENDDA(010),            "To date
         SHORT(012),            " Short text
         STEXT(040),            " Long Text
       END OF record.

       types: BEGIN OF ty_pa0002,
              nachn type pa0002-nachn,
              vorna type pa0002-vorna,
              gbdat type pa0002-gbdat,
             END OF ty_pa0002.

 types: BEGIN OF ty_pa00021,
              nachn type pa0002-nachn,
              vorna type pa0002-vorna,
              gbdat type char30,
             END OF ty_pa00021.
DATA : it_final  TYPE TABLE OF record,
       wa_final  TYPE record,
       it_pa0002 TYPE TABLE OF ty_pa0002,
       it_pa00021 TYPE TABLE OF ty_pa00021,
       wa_pa0002 TYPE ty_pa0002,
       wa_pa00021 TYPE ty_pa00021.
TYPES: BEGIN OF ty_msg,
         id      TYPE bdcmsgcoll-msgtyp,
         message TYPE bdcmsgcoll-msgv1,
       END OF ty_msg.

DATA: it_fieldcatalog TYPE slis_t_fieldcat_alv,
      wa_fieldcatalog TYPE slis_fieldcat_alv,
      gwa_layout      TYPE slis_layout_alv.

DATA: i_msg       TYPE TABLE OF ty_msg WITH HEADER LINE,
      v_file      TYPE rlgrap-filename,
      gt_messages TYPE STANDARD TABLE OF bdcmsgcoll,
      gs_messages TYPE bdcmsgcoll.

DATA: it_bmc TYPE STANDARD TABLE OF bdcmsgcoll,
      wa_bmc TYPE bdcmsgcoll.
DATA v_msg(100) TYPE c.
DATA : BEGIN OF wa,
         lno      TYPE sytabix,
         name(80) TYPE c,
         msg(100) TYPE c,
       END OF wa.

DATA it LIKE TABLE OF wa.

DATA : it_bdc TYPE TABLE OF bdcdata WITH HEADER LINE,
       it_raw TYPE truxs_t_text_data.

DATA: it_intern   TYPE TABLE OF  alsmex_tabline,
      wa_intern   TYPE  alsmex_tabline,
      filename    TYPE  rlgrap-filename,
      i_begin_col TYPE  i,
      i_begin_row TYPE  i,
      i_end_col   TYPE  i,
      i_end_row   TYPE  i.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  PARAMETERS : p_file TYPE ibipparms-path OBLIGATORY.
*               p_mode TYPE ctu_mode OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

DATA : file_name TYPE ibipparms-path.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.

  CALL FUNCTION 'F4_FILENAME'
*    EXPORTING
*      program_name  = syst-cprog
*      dynpro_number = syst-dynnr
*      field_name    = ' '
    IMPORTING
      file_name = p_file.



START-OF-SELECTION.

START-OF-SELECTION.
  PERFORM get_file_data.
  PERFORM data_upload.
*  PERFORM message_display.
*  PERFORM display.

FORM data_upload .

  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
     CLIENT                    = SY-MANDT
      group = 'PO10'
      keep  = 'X'
      user  = sy-uname
      prog  = sy-cprog
 EXCEPTIONS
     CLIENT_INVALID            = 1
     DESTINATION_INVALID       = 2
     GROUP_INVALID             = 3
     GROUP_IS_LOCKED           = 4
     HOLDDATE_INVALID          = 5
     INTERNAL_ERROR            = 6
     QUEUE_ERROR               = 7
     RUNNING                   = 8
     SYSTEM_LOCK_ERROR         = 9
     USER_INVALID              = 10
     OTHERS                    = 11
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


  LOOP AT it_final INTO wa_final.

*
*    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '=INSE'.

*    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
*    PERFORM bdc_field       USING 'PM0D1-SEARK'         WA_FINAL-SEARK. " '50015379'.
*    PERFORM bdc_field       USING 'BDC_CURSOR'          'TT_T777T-ITEXT(01)'.
*    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
*    PERFORM bdc_field       USING 'PPHDR-BEGDA'          WA_FINAL-BEGDA.   "'15.10.2025'.
*    PERFORM bdc_field       USING 'PPHDR-ENDDA'          WA_FINAL-ENDDA   . "'31.12.9999'.
*    PERFORM bdc_field       USING 'MARKFELD(01)'          'X'.
*
*
*    PERFORM bdc_dynpro      USING 'MP100000' '2000'.
*    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1000-STEXT'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
*    PERFORM bdc_field       USING 'P1000-BEGDA'           WA_FINAL-BEGDA .
*    PERFORM bdc_field       USING 'P1000-ENDDA'           WA_FINAL-ENDDA .
*    PERFORM bdc_field       USING 'P1000-SHORT'           WA_FINAL-SHORT  .
*    PERFORM bdc_field       USING 'P1000-STEXT'           WA_FINAL-STEXT  .
*
*
*    PERFORM bdc_dynpro      USING 'MP100000' '2000'.
*    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1000-BEGDA'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '=UPD'.
*    PERFORM bdc_field       USING 'P1000-BEGDA'         WA_FINAL-BEGDA .
*    PERFORM bdc_field       USING 'P1000-ENDDA'         WA_FINAL-ENDDA .
*    PERFORM bdc_field       USING 'P1000-SHORT'         WA_FINAL-SHORT  .
*    PERFORM bdc_field       USING 'P1000-STEXT'         WA_FINAL-STEXT  .
*
*
*    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '=DISP'.
*    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
*    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK .
*    PERFORM bdc_field       USING 'BDC_CURSOR'          'TT_T777T-ITEXT(02)'.
*    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
*    PERFORM bdc_field       USING 'PPHDR-BEGDA'          WA_FINAL-BEGDA .
*    PERFORM bdc_field       USING 'PPHDR-ENDDA'          WA_FINAL-ENDDA .
*    PERFORM bdc_field       USING 'MARKFELD(01)'          ''.
*    PERFORM bdc_field       USING 'MARKFELD(02)'          'X'.
*
*
*    PERFORM bdc_dynpro      USING 'MP100100' '2000'.
*    PERFORM bdc_field       USING 'BDC_CURSOR'          'PPHDX-SHORT'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '=BACK'.
*
*    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'          '=BACK'.
*    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
*    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK .

    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'PM0D1-SEARK'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.

    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK..
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
*    PERFORM bdc_field       USING 'PPHDR-BEGDA'          WA_FINAL-BEGDA.
*    PERFORM bdc_field       USING 'PPHDR-ENDDA'          WA_FINAL-ENDDA.

    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=INSE'.
    PERFORM bdc_field       USING 'BDC_CURSOR'            'TT_T777T-ITEXT(01)'.

    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK.
    PERFORM bdc_field       USING 'PM0D1-TIMR6'          'X'.
*    PERFORM bdc_field       USING 'PPHDR-BEGDA'          '31.10.2025'.
*    PERFORM bdc_field       USING 'PPHDR-ENDDA'          '31.12.9999'.
    PERFORM bdc_field       USING 'MARKFELD(01)'          'X'.

    PERFORM bdc_dynpro      USING 'MP100000' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1000-STEXT'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '/00'.
    PERFORM bdc_field       USING 'P1000-BEGDA'          WA_FINAL-BEGDA.
    PERFORM bdc_field       USING 'P1000-ENDDA'          WA_FINAL-ENDDA .
    PERFORM bdc_field       USING 'P1000-SHORT'          WA_FINAL-SHORT .
    PERFORM bdc_field       USING 'P1000-STEXT'          WA_FINAL-STEXT .

    PERFORM bdc_dynpro      USING 'MP100000' '2000'.
    PERFORM bdc_field       USING 'BDC_CURSOR'          'P1000-BEGDA'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=UPD'.
    PERFORM bdc_field       USING 'P1000-BEGDA'          WA_FINAL-BEGDA.
    PERFORM bdc_field       USING 'P1000-ENDDA'          WA_FINAL-ENDDA.
    PERFORM bdc_field       USING 'P1000-SHORT'          WA_FINAL-SHORT.
    PERFORM bdc_field       USING 'P1000-STEXT'          WA_FINAL-STEXT.

    PERFORM bdc_dynpro      USING 'SAPMH5A0' '5100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'          '=BACK'.
    PERFORM bdc_field       USING 'PPHDR-PLVAR'          '01'.
    PERFORM bdc_field       USING 'PM0D1-SEARK'          WA_FINAL-SEARK..

    CALL FUNCTION 'BDC_INSERT'
      EXPORTING
        tcode     = 'PO10'

      TABLES
        dynprotab = it_bdc[]
 EXCEPTIONS
       INTERNAL_ERROR         = 1
       NOT_OPEN               = 2
       QUEUE_ERROR            = 3
       TCODE_INVALID          = 4
       PRINTING_INVALID       = 5
       POSTING_INVALID        = 6
       OTHERS    = 7
      .
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

    REFRESH it_bdc.

  ENDLOOP.
  WRITE:/ 'Please go to tcode- SM35 for the session : PO10'.
  CALL FUNCTION 'BDC_CLOSE_GROUP'
 EXCEPTIONS
   NOT_OPEN          = 1
   QUEUE_ERROR       = 2
   OTHERS            = 3
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_file_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_file_data .
  filename = p_file.
  i_begin_col = '1'.
  i_begin_row = 2.
  i_end_col   = 9999.
  i_end_row   = 9999.

  CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
    EXPORTING
      filename                = filename
      i_begin_col             = i_begin_col
      i_begin_row             = i_begin_row
      i_end_col               = i_end_col
      i_end_row               = i_end_row
    TABLES
      intern                  = it_intern
    EXCEPTIONS
      inconsistent_parameters = 1
      upload_ole              = 2
      OTHERS                  = 3.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  LOOP AT it_intern INTO wa_intern.
*
    " naga
    CASE wa_intern-col.
      WHEN '0001'.
          wa_final-SEARK = wa_intern-value.
      WHEN '0002'.
          wa_final-BEGDA = wa_intern-value.
      WHEN '0003'.
          wa_final-ENDDA = wa_intern-value.
      WHEN '0004'.
          wa_final-SHORT = wa_intern-value.
      WHEN '0005'.
          wa_final-STEXT = wa_intern-value.

    ENDCASE.
    AT END OF row.
      APPEND wa_final TO it_final.
      CLEAR wa_final.
    ENDAT.
    CLEAR wa_intern.
  ENDLOOP.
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

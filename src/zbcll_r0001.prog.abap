*&---------------------------------------------------------------------*
* Program Name         : ZBCLL_R0001                                   *
* Technical Consultant : Shahin Anjum                                  *
* Functional Consultant: Christina Fernandes                           *
* Date of Creation     : 21-Sept-2022                                  *
* Transport Request No : BCDK931705                                    *
* Description          : Vendor Invoice Upload                         *
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Report  ZBCLL_R0001
*&
*&---------------------------------------------------------------------*

INCLUDE zbcll_r0001_top.
INCLUDE zbcll_r0001_f01.

 AT SELECTION-SCREEN.
  IF sy-ucomm = 'BTN'.
    PERFORM download_template.
  ELSE.
    PERFORM check_file_exist.
  ENDIF.

AT SELECTION-SCREEN ON p_layout.
  IF p_layout IS NOT INITIAL.
    gs_variant-variant = p_layout.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_layout.
  PERFORM get_layout.

START-OF-SELECTION.
  PERFORM get_data.
  PERFORM validations.
  IF gt_msg IS INITIAL.
*    PERFORM fb60_bdc.
*    PERFORM fb01_bdc.
    PERFORM process_data.
  ENDIF.
  PERFORM display.

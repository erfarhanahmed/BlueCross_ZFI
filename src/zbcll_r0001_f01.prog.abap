*&---------------------------------------------------------------------*
*& Include          ZBCLL_R0001_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
* Program Name            : ZBCLL_R0001                                *
* Technical Consultant    : Shahin Anjum                               *
* Functional Consultant   : Christina Fernandes                        *
* Date of Creation        : 21-Sept-2022                               *
* Transport Request No    : BCDK931705                                 *
*  Description            : Vendor Invoice Upload                      *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 07-Oct-2022                                *
*  Change Request Number  : BCDK931781                                 *
*  Reason of Modification : Section code will be optional              *                                   *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 28-Oct-2022                                *
*  Change Request Number  : BCDK931811                                 *
*  Reason of Modification : Changes for GST Line Items                 *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 28-Oct-2022                                *
*  Change Request Number  : BCDK931881                                 *
*  Reason of Modification : Changes for GST Line Items                 *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 08-Nov-2022                                *
*  Change Request Number  : BCDK931939                                 *
*  Reason of Modification : Business Area & Business Place Mapping     *
*                           Validation & TDS Roundoff Changes          *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 18-Nov-2022                                *
*  Change Request Number  : BCDK931989                                 *
*  Reason of Modification : Narrations for TDS & GST line item text    *
*----------------------------------------------------------------------*
*  Modified By            : Shahin Anjum                               *
*  Modified Date          : 29-May-2023                                *
*  Change Request Number  : BCDK933036                                 *
*  Reason of Modification : Claer TDS_AMT Variable                     *
*----------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&  Include           ZBCLL_R0001_F01
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data.

  IF p_file IS NOT INITIAL.
    "FM to get file data
    CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
      EXPORTING
        filename                = p_file
        i_begin_col             = 1
        i_begin_row             = 2
        i_end_col               = 250
        i_end_row               = 62000
      TABLES
        intern                  = gt_tab
      EXCEPTIONS
        inconsistent_parameters = 1
        upload_ole              = 2
        OTHERS                  = 3.
    IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.


    LOOP AT gt_tab ASSIGNING FIELD-SYMBOL(<fs_tab>).
      CASE <fs_tab>-col.
        WHEN '1'.
          gs_data-ser_no =  <fs_tab>-value.
        WHEN '2'.
          CONCATENATE <fs_tab>-value+6(4) <fs_tab>-value+3(2) <fs_tab>-value+0(2) INTO gs_data-inv_date.
        WHEN '3'.
          CONCATENATE <fs_tab>-value+6(4) <fs_tab>-value+3(2) <fs_tab>-value+0(2) INTO  gs_data-post_date.
        WHEN '4'.
          gs_data-doc_type = <fs_tab>-value.
        WHEN '5'.
          gs_data-ref = <fs_tab>-value.
        WHEN '6'.
          gs_data-post_key = <fs_tab>-value.
        WHEN '7'.
          gs_data-vend_code = |{ <fs_tab>-value ALPHA = IN }|.
        WHEN '8'.
          gs_data-bill_amt = <fs_tab>-value.
        WHEN '9'.
          gs_data-cal_tax = <fs_tab>-value.
        WHEN '10'.
          gs_data-bus_place = <fs_tab>-value.
        WHEN '11'.
          gs_data-sec_code = <fs_tab>-value.
        WHEN '12'.
          gs_data-text = <fs_tab>-value.
        WHEN '13'.
          gs_data-gl_code = |{ <fs_tab>-value ALPHA = IN }|.
        WHEN '14'.
          gs_data-pay_terms = <fs_tab>-value.
        WHEN '15'.
          gs_data-disc_base = <fs_tab>-value.
        WHEN '16'.
          gs_data-with_tax_code = <fs_tab>-value.
        WHEN '17'.
          gs_data-with_tax_base_value = <fs_tab>-value.
        WHEN '18'.
          gs_data-amount = <fs_tab>-value.
        WHEN '19'.
          gs_data-tax_code = <fs_tab>-value.
        WHEN '20'.
          gs_data-bus_area = <fs_tab>-value.
        WHEN '21'.
          gs_data-bus_place2 = <fs_tab>-value.
        WHEN '22'.
          gs_data-cost_center = |{ <fs_tab>-value ALPHA = IN }|.
        WHEN '23'.
          gs_data-qty = <fs_tab>-value.
        WHEN '24'.
          gs_data-uom = <fs_tab>-value.
        WHEN '25'.
          gs_data-hsn = <fs_tab>-value.
        WHEN '26'.
          gs_data-assignment = <fs_tab>-value.
        WHEN '27'.
          gs_data-text2 = <fs_tab>-value.
      ENDCASE.

      AT END OF row.
        APPEND gs_data TO gt_data.
        CLEAR: gs_data.
      ENDAT.
    ENDLOOP.

  ENDIF.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  VALIDATIONS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM validations.
  DATA: lt_lfbw TYPE STANDARD TABLE OF lfbw.
  "Validation for withholding tax code added by Ashutosh on 07.07.2023.
  SELECT *
    FROM lfbw
    INTO TABLE lt_lfbw
    FOR ALL ENTRIES IN gt_data
    WHERE lifnr = gt_data-vend_code
    AND bukrs = cs_bcll.
  "EOC by Ashutosh

  LOOP AT gt_data ASSIGNING <fs_data>.

    gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                                inv_date = inv_date
                                                post_date = post_date
                                                doc_type = doc_type
                                                ref = ref
                                                post_key = post_key
                                                vend_code = vend_code
                                                bill_amt = bill_amt
                                                cal_tax = cal_tax
                                                bus_place = bus_place
                                                sec_code = sec_code
                                                text = text
                                                gl_code = gl_code
                                                pay_terms = pay_terms
                                                disc_base = disc_base
                                                with_tax_code = with_tax_code
                                                with_tax_base_value = with_tax_base_value
                                                amount = amount
                                                tax_code = tax_code
                                                bus_area = bus_area
                                                bus_place2 = bus_place2
                                                cost_center = cost_center
                                                qty = qty
                                                uom = uom
                                                hsn = hsn
                                                assignment = assignment
                                                text2 = text2 ).

    IF <fs_data>-inv_date IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-011.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-post_date IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-012.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-doc_type IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-013.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-ref IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-014.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-post_key IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-015.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-vend_code IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-016.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-bill_amt IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-017.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-bus_place IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-018.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-text IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-020.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-gl_code IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-021.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-bill_amt IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-022.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-bus_area IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-023.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-bus_place2 IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-024.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "<----Checked B.A & BP is linked with same plant added on 08-Nov-2022 by Shahin
    "Validation for withholding tax code added by Ashutosh on 07.07.2023.
    READ TABLE lt_lfbw TRANSPORTING NO FIELDS WITH KEY bukrs = cs_bcll lifnr = <fs_data>-vend_code wt_withcd = <fs_data>-with_tax_code.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-044.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "EOC by Ashutosh
    "Fetching Plants/Branches
    SELECT werks,
           j_1bbranch
      FROM t001w
      INTO TABLE @DATA(lt_t001w)
      WHERE j_1bbranch = @<fs_data>-bus_place
      ORDER BY werks.

    "Fetching Plants/Branches
    SELECT werks,
           j_1bbranch
      FROM t001w
      INTO TABLE @DATA(lt_t001w2)
      WHERE j_1bbranch = @<fs_data>-bus_place2
       ORDER BY werks.

    CLEAR: rt_ba,rt_ba[].
    APPEND VALUE #( sign = 'I' option = 'BT' low = cs_1000 high = cs_3000 ) TO rt_ba.

    "Fetching Organization Unit: Business Area Determination
    SELECT werks,
           spart,
           gsber
      FROM t134g                                    "#EC "#EC CI_BYPASS
      INTO TABLE @DATA(lt_t134g)
      WHERE spart = @cs_10
        AND gsber = @<fs_data>-bus_area
      ORDER BY werks,gsber.

    DELETE lt_t134g WHERE werks NOT IN rt_ba.

    ASSIGN lt_t134g[ gsber = <fs_data>-bus_area ] TO FIELD-SYMBOL(<fs_t134g>).
*    IF sy-subrc = 0.                                                                 """""" CMT by NC
*      ASSIGN lt_t001w[ werks = <fs_t134g>-werks ] TO FIELD-SYMBOL(<fs_t001w>).
*      IF sy-subrc NE 0.
*        gs_msg-icon = cs_5c.
*        gs_msg-msg = text-042.
*        gs_msg-msg_typ = 'E'.
*        IF gs_msg-icon IS NOT INITIAL.
*          APPEND gs_msg TO gt_msg.
*        ENDIF.
*      ENDIF.
*      ASSIGN lt_t001w2[ werks = <fs_t134g>-werks ] TO FIELD-SYMBOL(<fs_t001w2>).
*      IF sy-subrc NE 0.
*        gs_msg-icon = cs_5c.
*        gs_msg-msg = text-042.
*        gs_msg-msg_typ = 'E'.
*        IF gs_msg-icon IS NOT INITIAL.
*          APPEND gs_msg TO gt_msg.
*        ENDIF.
*      ENDIF.
*    ENDIF.
    "End of Changes-------------->

    IF <fs_data>-cost_center IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-025.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-qty IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-026.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-uom IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-027.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-hsn IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-028.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-assignment IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-029.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-text2 IS INITIAL.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-030.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "Fetching G/L account master (company code)
    SELECT SINGLE * FROM ska1
      INTO @DATA(ls_ska1)
       WHERE ktopl EQ @cs_bcll
        AND saknr EQ @<fs_data>-gl_code.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-031.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    <fs_data>-vend_code = |{ <fs_data>-vend_code ALPHA = IN }|.

    "Fetching Vendor Code
    SELECT SINGLE * FROM lfa1
      INTO @DATA(ls_lfa1)
       WHERE lifnr = @<fs_data>-vend_code.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-032.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

*    "Fetching Document Type
*    SELECT SINGLE * FROM bkpf                      "#EC "#EC CI_NOFIRST
*      INTO @DATA(ls_bkpf)
*       WHERE blart = @<fs_data>-doc_type.
*    IF sy-subrc NE 0.
*      gs_msg-icon = cs_5c.
*      gs_msg-msg = text-033.
*      gs_msg-msg_typ = 'E'.
*      IF gs_msg-icon IS NOT INITIAL.
*        APPEND gs_msg TO gt_msg.
*      ENDIF.
*    ENDIF.

    "Fetching Tax Codes
    SELECT SINGLE * FROM t007a
      INTO @DATA(ls_t007a)
       WHERE mwskz = @<fs_data>-tax_code.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-034.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    IF <fs_data>-sec_code IS NOT INITIAL.
      "Fetching Section Code
      SELECT SINGLE seccode
        FROM seccode
        INTO @DATA(ls_seccode)
        WHERE bukrs = @cs_bcll
         AND seccode = @<fs_data>-sec_code.
      IF sy-subrc NE 0.
        gs_msg-icon = cs_5c.
        gs_msg-msg = text-035.
        gs_msg-msg_typ = 'E'.
        IF gs_msg-icon IS NOT INITIAL.
          APPEND gs_msg TO gt_msg.
        ENDIF.
      ENDIF.
    ENDIF.

    "Fetching Business Place
    SELECT SINGLE adrnr
    FROM j_1bbranch
    INTO @DATA(lv_addr)
    WHERE branch EQ @<fs_data>-bus_place
    AND bukrs EQ @cs_bcll.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-036.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "Fetching Business Place2
    SELECT SINGLE adrnr
    FROM j_1bbranch
    INTO @DATA(lv_addr2)
    WHERE branch EQ @<fs_data>-bus_place2
    AND bukrs EQ @cs_bcll.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-037.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "Fetching Business Area
    SELECT SINGLE gsber
    FROM tgsb
    INTO @DATA(lv_gsber)
    WHERE gsber = @<fs_data>-bus_area.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-038.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "Fetching Business Area
    SELECT SINGLE kostl
    FROM csks            "#EC "#EC CI_GENBUFF or "#EC "#EC CI_SGLSELECT
    INTO @DATA(lv_kostl)
    WHERE kostl = @<fs_data>-cost_center.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-039.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    "Fetching HSN Codes
    SELECT SINGLE *
      FROM t604f
      INTO @DATA(ls_t604f)
      WHERE land1 = @cs_in
        AND steuc = @<fs_data>-hsn.
    IF sy-subrc NE 0.
      gs_msg-icon = cs_5c.
      gs_msg-msg = text-041.
      gs_msg-msg_typ = 'E'.
      IF gs_msg-icon IS NOT INITIAL.
        APPEND gs_msg TO gt_msg.
      ENDIF.
    ENDIF.

    CLEAR: gs_msg.

  ENDLOOP.


ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data.

  DATA: lt_amt  TYPE tb_limit_amount,
        rcm_amt TYPE bapiaccr09-amt_doccur.

  gt_data_c[] = gt_data[].
  DELETE ADJACENT DUPLICATES FROM gt_data COMPARING ser_no.


  LOOP AT gt_data ASSIGNING <fs_data>.

    "Added on 24-Nov-2022 by Shahin
*    PERFORM bdc_insert.

    "Document Header
    IF gv_count = 0.
      documentheader-username = sy-uname.
      documentheader-doc_date = <fs_data>-inv_date.
      documentheader-doc_type = <fs_data>-doc_type.
      documentheader-comp_code = cs_bcll.
      documentheader-pstng_date = <fs_data>-post_date.
      documentheader-ref_doc_no = <fs_data>-ref.
      documentheader-header_txt = <fs_data>-text.
      APPEND documentheader.
    ENDIF.

    "Line Item - 1
    "Vendor Item
    gv_count = gv_count + 1.
    gs_accountpayable-itemno_acc = gv_count.
*    IF <fs_data>-post_key = '40'.
*      gs_accountpayable-ref_key_1 = <fs_data>-hsn.
*    ENDIF.
    gs_accountpayable-bus_area = <fs_data>-bus_area.
    gs_accountpayable-businessplace = <fs_data>-bus_place.
    gs_accountpayable-sectioncode = <fs_data>-sec_code.
    gs_accountpayable-tax_code = <fs_data>-tax_code.
    gs_accountpayable-vendor_no = |{ <fs_data>-vend_code ALPHA = IN }|.
    SELECT SINGLE akont FROM lfb1 INTO gs_accountpayable-gl_account
                           WHERE lifnr EQ gs_accountpayable-vendor_no.
    gs_accountpayable-pmnttrms = <fs_data>-pay_terms.
    gs_accountpayable-w_tax_code = 'XX'.
    "Added on 08-Nov-2022 by Shahin
    gs_accountpayable-item_text = <fs_data>-text.
    gs_accountpayable-alloc_nmbr = <fs_data>-assignment.
    APPEND gs_accountpayable TO gt_accountpayable.
    CLEAR: gs_accountpayable.

    lt_amt = REDUCE #( INIT amt TYPE tb_limit_amount FOR ls_amt IN gt_data_c
                                    WHERE ( vend_code EQ <fs_data>-vend_code
                                      AND ser_no EQ <fs_data>-ser_no )
                                      NEXT amt = amt + ls_amt-amount ).

    "Currency
    IF lt_amt IS NOT INITIAL.
      gs_currencyamount-itemno_acc = gv_count.
      gs_currencyamount-currency  = cs_inr.
      TRY. gs_currencyamount-amt_doccur = lt_amt. CATCH cx_sy_arithmetic_error. ENDTRY.
      gs_currencyamount-currency_iso = cs_inr.
      gs_currencyamount-amt_base = 0.
      gs_currencyamount-tax_amt = 0.
      gs_currencyamount-disc_base = <fs_data>-bill_amt * -1 .
      APPEND gs_currencyamount TO gt_currencyamount.
      CLEAR gs_currencyamount.
    ENDIF.
    CLEAR: lt_amt.

    LOOP AT gt_data_c ASSIGNING FIELD-SYMBOL(<fs_data_c>)
                                 WHERE vend_code EQ <fs_data>-vend_code
                                   AND ser_no EQ <fs_data>-ser_no.

      "Line Item - 2
      gv_count = gv_count + 1.
      "G/L account item
      gs_accountgl-itemno_acc = gv_count.
      gs_accountgl-gl_account = <fs_data_c>-gl_code.
      gs_accountgl-doc_type = <fs_data_c>-doc_type.
      gs_accountgl-comp_code = cs_bcll.
      gs_accountgl-pstng_date = <fs_data_c>-post_date.
      gs_accountgl-item_text = <fs_data_c>-text2.
      gs_accountgl-bus_area = <fs_data_c>-bus_area.
      gs_accountgl-vendor_no = <fs_data_c>-vend_code.
      gs_accountgl-alloc_nmbr = <fs_data_c>-assignment.
      gs_accountgl-tax_code = <fs_data_c>-tax_code.
      gs_accountgl-costcenter = <fs_data_c>-cost_center.
      gs_accountgl-quantity = <fs_data_c>-qty.
      gs_accountgl-base_uom = <fs_data_c>-uom.
      gs_accountgl-itemno_tax = '000001'.
      gs_accountgl-ref_key_1 = <fs_data_c>-hsn.
*      gs_accountgl-taxjurcode = 'IN01'.
      APPEND gs_accountgl TO gt_accountgl.
      CLEAR: gs_accountgl.

      "<---Added for Updating HSN/SAC Code on 18-Nov-2022 by Shahin
      extension1-field3 = <fs_data_c>-hsn.
      "---End of Changes by Shahin--->

      "GST Tax Calulations
      PERFORM gst_tax USING <fs_data_c>.

      TRY. <fs_data_c>-amount = <fs_data_c>-amount - gv_taxamt. CATCH cx_sy_arithmetic_error. ENDTRY.
      CLEAR: gv_taxamt.

      "Currency
      gs_currencyamount-itemno_acc = gv_count.
      gs_currencyamount-currency = cs_inr.
      gs_currencyamount-amt_doccur = <fs_data_c>-amount.
      gs_currencyamount-currency_iso = cs_inr.
      gs_currencyamount-amt_base = 0.
      gs_currencyamount-tax_amt = 0.
      APPEND gs_currencyamount TO gt_currencyamount.
      CLEAR gs_currencyamount.

      "Line Item for Tax-Codes
      LOOP AT gt_tax INTO gs_tax.
        IF gs_tax-wmwst IS NOT INITIAL.
          ADD 1 TO gv_count.

          "G/L account item
*          gs_accountgl-itemno_acc = gv_count.
*          gs_accountgl-gl_account = gs_tax-hkont.
*          gs_accountgl-tax_code = <fs_data_c>-tax_code.
*          gs_accountgl-doc_type = <fs_data>-doc_type.
*          gs_accountgl-comp_code = cs_bcll.
*          gs_accountgl-pstng_date = <fs_data>-post_date.
*
*          "<---Added on 18-Nov-2022 by Shahin
*          "Fetching Vendor Name from vendor master
*          SELECT SINGLE lifnr,
*                        name1
*                FROM lfa1
*                INTO @DATA(ls_lfa1)
*                WHERE lifnr = @<fs_data_c>-vend_code.
*
*          gs_accountgl-item_text = ls_lfa1-name1.
*          "--End of Changes by Shahin--->
*
*          gs_accountgl-bus_area = <fs_data>-bus_area.
*          gs_accountgl-alloc_nmbr = <fs_data>-assignment.
*          gs_accountgl-itemno_tax = '000001'.

*          APPEND gs_accountgl TO gt_accountgl.
*          CLEAR: gs_accountgl.
*
          "Account TAX item
          gs_accounttax-itemno_acc = gv_count.
          gs_accounttax-gl_account = gs_tax-hkont.
          gs_accounttax-tax_code = <fs_data_c>-tax_code.
          gs_accounttax-acct_key = gs_tax-ktosl.
          gs_accounttax-cond_key = gs_tax-kschl.
          gs_accounttax-tax_rate = gs_tax-msatz.
          gs_accounttax-itemno_tax = '000001'.


          APPEND gs_accounttax TO gt_accounttax.
          CLEAR: gs_accounttax.

          "Currency
          gs_currencyamount-itemno_acc = gv_count.
          gs_currencyamount-currency  = cs_inr.
          gs_currencyamount-amt_doccur =  gs_tax-wmwst.
          gs_currencyamount-amt_base = <fs_data_c>-amount.
          gs_currencyamount-currency_iso = cs_inr.
          APPEND gs_currencyamount TO gt_currencyamount.
          CLEAR: gs_currencyamount,gs_tax.
        ENDIF.
      ENDLOOP.

    ENDLOOP.

    "Line Item 5 for TDS-WITHHOLDING TAX
    IF <fs_data_c>-with_tax_code IS NOT INITIAL.
      CLEAR: tds_amt.
      "Fetching Rate for TDS fees
      SELECT SINGLE *
      FROM t059z
      INTO @DATA(ls_t059z)
     WHERE land1 EQ @cs_in
       AND wt_withcd EQ @<fs_data_c>-with_tax_code.
      IF sy-subrc EQ 0.
        TRY. tds_amt = <fs_data_c>-with_tax_base_value * ( ls_t059z-qsatz / cs_100 ). CATCH cx_sy_zerodivide. ENDTRY.

        "<----Added TDS Roundoff Logic to show nearest value of TDS Amt on 09-Nov-2022 by Shahin
        gv_tds_amt = tds_amt.

        "FM to get nearest rounding off amt
        CALL FUNCTION 'J_1I6_ROUND_TO_NEAREST_AMT'
          EXPORTING
            i_amount = gv_tds_amt
          IMPORTING
            e_amount = gv_ntds_amt.

        TRY. gv_rem_amt = gv_ntds_amt - tds_amt. CATCH cx_sy_arithmetic_error. ENDTRY.
        tds_amt = gv_ntds_amt.
        "---End of Changes---->

        ADD 1 TO gv_count.
        "Currency
        gs_currencyamount-itemno_acc = gv_count.
        gs_currencyamount-currency  = cs_inr.
        TRY. gs_currencyamount-amt_doccur =  tds_amt * ( - 1 ). CATCH cx_sy_arithmetic_error. ENDTRY.
        gs_currencyamount-amt_base = <fs_data_c>-amount.
        gs_currencyamount-currency_iso = cs_inr.
        APPEND gs_currencyamount TO gt_currencyamount.
        CLEAR: gs_currencyamount.

        gs_accountgl-itemno_acc = gv_count.

        "Fetching With-holding Tax GL
        SELECT SINGLE konth
        FROM t030
        INTO gs_accountgl-gl_account
        WHERE komok EQ <fs_data_c>-with_tax_code
          AND ktopl EQ cs_bcll.

        "G/L account item
        gs_accountgl-itemno_tax = '000001'.
        gs_accountgl-bus_area = <fs_data_c>-bus_area.
        gs_accountgl-value_date = <fs_data_c>-post_date.
        gs_accountgl-doc_type = <fs_data_c>-doc_type.
        gs_accountgl-comp_code = cs_bcll.

        "<---Added on 18-Nov-2022 by Shahin
        DATA: lv_withrate TYPE p DECIMALS 2,
              lv_amt      TYPE p DECIMALS 2.

        lv_withrate = ls_t059z-qsatz.
        lv_amt = <fs_data_c>-with_tax_base_value.

        "Narration for Text
        gs_accountgl-item_text = |TDS@| & || & |{ lv_withrate }| & |%| & | | & |on| & | | & |{ lv_amt }|.
        CLEAR: lv_withrate,lv_amt.

        "Fetching PAN No from vendor master
        SELECT SINGLE lifnr,
                      j_1ipanno
              FROM j_1imovend
              INTO @DATA(ls_j_1imovend)
              WHERE lifnr = @<fs_data_c>-vend_code.

        gs_accountgl-alloc_nmbr = ls_j_1imovend-j_1ipanno.
        "--End of Changes by Shahin--->

        APPEND gs_accountgl TO gt_accountgl.
        CLEAR gs_accountgl.

        "Withholding Tax Information
        gs_accountwt-itemno_acc = gv_count.
        gs_accountwt-wt_type = ls_t059z-witht.
        gs_accountwt-wt_code = <fs_data_c>-with_tax_code.
        gs_accountwt-bas_amt_lc = <fs_data_c>-with_tax_base_value.
        gs_accountwt-bas_amt_ind  = abap_true.
        gs_accountwt-man_amt_ind  = abap_true.
        gs_accountwt-bas_amt_tc = <fs_data_c>-with_tax_base_value.
        APPEND gs_accountwt TO gt_accountwt.
        CLEAR gs_accountwt.

      ENDIF.
    ENDIF.

    "<---Added for Updating Withholding Amt on 18-Nov-2022 by Shahin
    extension1-field1 = tds_amt.
    APPEND extension1.
    CLEAR: extension1.
    "End of Changes by Shahin--->

    "Deducting TDS Amount from Vendor Line Item
    READ TABLE gt_currencyamount INTO gs_currencyamount INDEX 1.
    IF sy-subrc EQ 0.
      gs_currencyamount-amt_doccur = gs_currencyamount-amt_doccur - tds_amt.
      gs_currencyamount-amt_doccur = gs_currencyamount-amt_doccur * -1.
      MODIFY gt_currencyamount FROM gs_currencyamount INDEX 1.
    ENDIF.


    IF p_test IS NOT INITIAL.

    "BAPI to check account doc
    CALL FUNCTION 'BAPI_ACC_DOCUMENT_CHECK'
      EXPORTING
        documentheader = documentheader
      TABLES
        accountgl      = gt_accountgl
        accountpayable = gt_accountpayable
        accounttax     = gt_accounttax
        currencyamount = gt_currencyamount
        extension1     = extension1
        return         = gt_return
        accountwt      = gt_accountwt.

    READ TABLE gt_return INTO gs_return WITH KEY type = 'S'.
    IF sy-subrc EQ 0.
      PERFORM update_msg USING gs_return.
    ELSE.
      PERFORM update_msg USING gs_return_e.
    ENDIF.

    ELSE.

    "BAPI For Accounting Posting
    CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
      EXPORTING
        documentheader = documentheader
      IMPORTING
        obj_type       = obj_type
        obj_key        = obj_key
        obj_sys        = obj_sys
      TABLES
        accountgl      = gt_accountgl
        accountpayable = gt_accountpayable
        accounttax     = gt_accounttax
        currencyamount = gt_currencyamount
        extension1     = extension1
        return         = gt_return
        accountwt      = gt_accountwt.
    UNASSIGN <fs_return>.
    READ TABLE gt_return INTO gs_return WITH KEY type = 'S'.
    IF sy-subrc EQ 0.
      gv_belnr = gs_return-message_v2+0(10).
      gv_bukrs = gs_return-message_v2+10(4).
      gv_gjahr = gs_return-message_v2+14(4).
      "BAPI to commit
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      PERFORM update_msg USING gs_return.

    ELSE.
      PERFORM update_msg USING gs_return_e.
    ENDIF.
    ENDIF.

    CLEAR: documentheader,gt_accountgl,gt_accountgl[],gt_accountpayable,gt_accountpayable[],gt_accounttax,
           gt_accounttax[],gt_currencyamount,gt_return,gt_return[],gt_accountwt,documentheader[],gv_count,
           extension1[],tds_amt.

  ENDLOOP.


ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  DISPLAY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display.

  "Fieldcatalog
  PERFORM fcat.

  DATA: gs_layout TYPE slis_layout_alv.
  gs_layout-colwidth_optimize = abap_true.

  "FM to Display ALV
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program       = sy-cprog
      i_callback_pf_status_set = '111'
*     i_callback_user_command  = 'USER_COMMAND'
      i_callback_top_of_page   = 'TOP_OF_PAGE'
      is_layout                = gs_layout
      it_fieldcat              = gt_fcat
      i_save                   = 'X'
    TABLES
      t_outtab                 = gt_msg
    EXCEPTIONS
      program_error            = 1
      OTHERS                   = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM.

FORM 111 USING p_extab TYPE slis_t_extab.
  SET PF-STATUS '111' EXCLUDING p_extab.
ENDFORM.                    "zfs_screen

*&---------------------------------------------------------------------*
*&      Form  top-of-page
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM top_of_page.

  heading-typ = 'H'.
  heading-info = text-009.
  APPEND heading.
  CLEAR heading.

  heading-typ = 'S'.
  heading-key = text-010.
  heading-info = cs_bcll.
  APPEND heading.
  CLEAR heading.

  "Fetching Company Code
  SELECT SINGLE butxt
       FROM t001
       INTO @DATA(comp_name)
       WHERE bukrs = @cs_bcll.

  heading-typ = 'S'.
  heading-key = text-040.
  heading-info = comp_name.
  APPEND heading.
  CLEAR heading.

  "FM to show header
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = heading[].

  REFRESH heading[].

ENDFORM.                                 "top-of-page



*&---------------------------------------------------------------------*
*&      Form  GET_LAYOUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_layout.

  gs_variant-report = sy-repid.

  "FM to get ALV Variant
  CALL FUNCTION 'REUSE_ALV_VARIANT_F4'
    EXPORTING
      is_variant    = gs_variant
    IMPORTING
      es_variant    = gs_variant
    EXCEPTIONS
      not_found     = 1
      program_error = 2
      OTHERS        = 3.
  IF sy-subrc <> 0.
    p_layout = gs_variant-variant.
  ENDIF.


ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_TEMPLATE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM download_template.

  "Declaration of constants
  CONSTANTS: cs_tab TYPE c VALUE cl_bcs_convert=>gc_tab,
             cs_cr  TYPE c VALUE cl_bcs_convert=>gc_crlf.

  "Local Data Declarations
  DATA: lv_file  TYPE string,
        lv_path  TYPE string,
        lv_fpath TYPE string,
        lt_temp  TYPE TABLE OF st_excel.

  APPEND VALUE #( col1 = 'Serial No'
                  col2 = 'Invoice Date'
                  col3 = 'Posting Date'
                  col4 = 'Document Type'
                  col5 = 'Reference'
                  col6 = 'Posting Key'
                  col7 = 'Vendor Code'
                  col8 = 'Bill Amount'
                  col9 = 'Calculate Tax'
                  col10 = 'Business Place'
                  col11 = 'Section Code'
                  col12 = 'Text'
                  col13 = 'GL Code'
                  col14 = 'Payment Terms'
                  col15 = 'Disc. Base'
                  col16 = 'Withholding Tax code'
                  col17 = 'Withholding Tax base value'
                  col18 = 'Amount'
                  col19 = 'Tax Code'
                  col20 = 'Business Area'
                  col21 = 'Business Place'
                  col22 = 'Cost Center'
                  col23 = 'Qty'
                  col24 = 'UOM'
                  col25 = 'HSN'
                  col26 = 'Assignment'
                  col27 = 'Text' ) TO lt_temp.

  "Method to open Pop-up File ave dialog
  CALL METHOD cl_gui_frontend_services=>file_save_dialog
    EXPORTING
      default_extension         = 'XLS'
      default_file_name         = 'ZBCLLR0001 Template'
    CHANGING
      filename                  = lv_file
      path                      = lv_path
      fullpath                  = lv_fpath
    EXCEPTIONS
      cntl_error                = 1
      error_no_gui              = 2
      not_supported_by_gui      = 3
      invalid_default_file_name = 4
      OTHERS                    = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CHECK lv_fpath IS NOT INITIAL.

  CALL METHOD cl_gui_frontend_services=>gui_download
    EXPORTING
      filename                = lv_fpath
      write_field_separator   = cl_abap_char_utilities=>horizontal_tab
    CHANGING
      data_tab                = lt_temp
    EXCEPTIONS
      file_write_error        = 1
      no_batch                = 2
      gui_refuse_filetransfer = 3
      invalid_type            = 4
      no_authority            = 5
      unknown_error           = 6
      header_not_allowed      = 7
      separator_not_allowed   = 8
      filesize_not_allowed    = 9
      header_too_long         = 10
      dp_error_create         = 11
      dp_error_send           = 12
      dp_error_write          = 13
      unknown_dp_error        = 14
      access_denied           = 15
      dp_out_of_memory        = 16
      disk_full               = 17
      dp_timeout              = 18
      file_not_found          = 19
      dataprovider_exception  = 20
      control_flush_error     = 21
      not_supported_by_gui    = 22
      error_no_gui            = 23
      OTHERS                  = 24.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  MESSAGE text-004 TYPE 'S'.

  "Method Execute
  CALL METHOD cl_gui_frontend_services=>execute
    EXPORTING
      document               = lv_fpath
    EXCEPTIONS
      cntl_error             = 1
      error_no_gui           = 2
      bad_parameter          = 3
      file_not_found         = 4
      path_not_found         = 5
      file_extension_unknown = 6
      error_execute_failed   = 7
      synchronous_failed     = 8
      not_supported_by_gui   = 9
      OTHERS                 = 10.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CLEAR: lt_temp,lt_temp[].

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  CHECK_FILE_EXIST
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM check_file_exist.

  DATA: lv_file1  TYPE string,
        lv_result TYPE abap_bool.

  lv_file1 = p_file.

  CALL METHOD cl_gui_frontend_services=>file_exist
    EXPORTING
      file                 = lv_file1
    RECEIVING
      result               = lv_result
    EXCEPTIONS
      cntl_error           = 1
      error_no_gui         = 2
      wrong_parameter      = 3
      not_supported_by_gui = 4
      OTHERS               = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  IF lv_result = abap_false.
    MESSAGE text-005 TYPE 'E'.
  ENDIF.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  GST_TAX
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GW_DATA  text
*----------------------------------------------------------------------*
FORM gst_tax USING gs_data LIKE gs_data.

  DATA: amt TYPE bseg-wrbtr.
  CLEAR: amt.
  "<-----------------Added by Ashutosh on 14.06.2023.
  SELECT mwskz, tax_desc
    FROM ztaxcode
    INTO TABLE @DATA(gt_taxcode).
*  amt = gs_data-amount.

  READ TABLE gt_taxcode TRANSPORTING NO FIELDS WITH KEY mwskz = gs_data-tax_code.
  IF sy-subrc EQ 0.
    amt = gs_data-amount.
  ELSE.
    amt = gs_data-bill_amt.
  ENDIF.
  "---------------------------EOC by Ashutosh------->

  "<-----Added Bifurcation of Tax codes based on the Net & Gross Amts on 31-Oct-2022 by Shahin
*  CASE gs_data-tax_code.
*    WHEN cs_hc OR cs_hd OR cs_he OR cs_hf OR cs_hg OR cs_hh OR cs_hi OR cs_hj OR cs_i5 OR cs_ie
*      OR cs_k1 OR cs_k2 OR cs_k3 OR cs_k4 OR cs_k5 OR cs_k6 OR cs_k7 OR cs_k8 OR cs_k9 OR cs_l1
*      OR cs_l2 OR cs_l3 OR cs_l4 OR cs_l5 OR cs_l6 OR cs_l7 OR cs_l8 OR cs_l9 OR cs_m1 OR cs_m6
*      OR cs_m7 OR cs_m8 OR cs_m9 OR cs_n2 OR cs_n3 OR cs_n4 OR cs_n5 OR cs_n6 OR cs_n7 OR cs_n8
*      OR cs_n9 OR cs_o1 OR cs_o2 OR cs_o3 OR cs_o4 OR cs_o5 OR cs_o6 OR cs_o7 OR cs_o8 OR cs_o9
*      OR cs_oa OR cs_ob OR cs_oc OR cs_od OR cs_oe OR cs_of OR cs_og OR cs_oh OR cs_oi OR cs_oj
*      OR cs_ok OR cs_ol OR cs_om OR cs_on OR cs_op OR cs_oq OR cs_or OR cs_os OR cs_p1 OR cs_p2
*      OR cs_p3 OR cs_p4 OR cs_p5 OR cs_p6 OR cs_p7 OR cs_p8.
*      amt = gs_data-amount.
*    WHEN OTHERS.
*      amt = gs_data-bill_amt.
*  ENDCASE.
  "----End of Changes------->

  "FM to Calculate Tax
  CALL FUNCTION 'CALCULATE_TAX_FROM_GROSSAMOUNT'
    EXPORTING
      i_bukrs = cs_bcll
      i_mwskz = gs_data-tax_code
      i_waers = cs_inr
      i_wrbtr = amt
    TABLES
      t_mwdat = gt_tax.

  "Fetching India Tax account determination ( T030K + BWMOD )
*  SELECT * FROM j_1it030k INTO TABLE gt_gst WHERE mwskz = gs_data-tax_code.
  SELECT * FROM t030k INTO TABLE gt_gst WHERE ktopl = cs_bcll
                                          AND mwskz = gs_data-tax_code.
*                                             AND bupla EQ gs_data-bus_place2.

  "<-----------------Added by Ashutosh on 14.06.2023.
  READ TABLE gt_taxcode TRANSPORTING NO FIELDS WITH KEY mwskz = gs_data-tax_code.
  IF sy-subrc EQ 0.
    amt = gs_data-amount.
    gv_taxamt = REDUCE #( INIT taxamt TYPE tb_limit_amount FOR ls_taxamt IN gt_tax
                      WHERE ( wmwst IS NOT INITIAL )
                      NEXT taxamt = taxamt + ls_taxamt-wmwst ).
  ELSE.
    amt = gs_data-bill_amt.
    gv_taxamt = REDUCE #( INIT taxamt TYPE tb_limit_amount FOR ls_taxamt IN gt_tax
                      WHERE ( wmwst IS NOT INITIAL )
                      NEXT taxamt = taxamt + ls_taxamt-wmwst ).
  ENDIF.
  "---------------------------EOC by Ashutosh------->
*  CASE gs_data-tax_code.
*    WHEN cs_hc OR cs_hd OR cs_he OR cs_hf OR cs_hg OR cs_hh OR cs_hi OR cs_hj OR cs_i5 OR cs_ie
*      OR cs_k1 OR cs_k2 OR cs_k3 OR cs_k4 OR cs_k5 OR cs_k6 OR cs_k7 OR cs_k8 OR cs_k9 OR cs_l1
*      OR cs_l2 OR cs_l3 OR cs_l4 OR cs_l5 OR cs_l6 OR cs_l7 OR cs_l8 OR cs_l9 OR cs_m1 OR cs_m6
*      OR cs_m7 OR cs_m8 OR cs_m9 OR cs_n2 OR cs_n3 OR cs_n4 OR cs_n5 OR cs_n6 OR cs_n7 OR cs_n8
*      OR cs_n9 OR cs_o1 OR cs_o2 OR cs_o3 OR cs_o4 OR cs_o5 OR cs_o6 OR cs_o7 OR cs_o8 OR cs_o9
*      OR cs_oa OR cs_ob OR cs_oc OR cs_od OR cs_oe OR cs_of OR cs_og OR cs_oh OR cs_oi OR cs_oj
*      OR cs_ok OR cs_ol OR cs_om OR cs_on OR cs_op OR cs_oq OR cs_or OR cs_os OR cs_p1 OR cs_p2
*      OR cs_p3 OR cs_p4 OR cs_p5 OR cs_p6 OR cs_p7 OR cs_p8.
*      amt = gs_data-amount.
*    WHEN OTHERS.
*      amt = gs_data-bill_amt.
*
*      gv_taxamt = REDUCE #( INIT taxamt TYPE tb_limit_amount FOR ls_taxamt IN gt_tax
*                      WHERE ( wmwst IS NOT INITIAL )
*                      NEXT taxamt = taxamt + ls_taxamt-wmwst ).
*
*  ENDCASE.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  UPDATE_MSG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GT_RETURN  text
*      -->P_<FS_RETURN>  text
*----------------------------------------------------------------------*
FORM update_msg USING gs_return TYPE bapiret2.

  gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                              inv_date = inv_date
                                              post_date = post_date
                                              doc_type = doc_type
                                              ref = ref
                                              post_key = post_key
                                              vend_code = vend_code
                                              bill_amt = bill_amt
                                              cal_tax = cal_tax
                                              bus_place = bus_place
                                              sec_code = sec_code
                                              text = text
                                              gl_code = gl_code
                                              pay_terms = pay_terms
                                              disc_base = disc_base
                                              with_tax_code = with_tax_code
                                              with_tax_base_value = with_tax_base_value
                                              amount = amount
                                              tax_code = tax_code
                                              bus_area = bus_area
                                              bus_place2 = bus_place2
                                              cost_center = cost_center
                                              qty = qty
                                              uom = uom
                                              hsn = hsn
                                              assignment = assignment
                                              text2 = text2 ).

  IF gs_return-type EQ ''.
    READ TABLE gt_data INTO DATA(gs_data) INDEX 1.
    IF sy-subrc EQ 0.
      gs_msg-icon = cs_5c.
      LOOP AT gt_return INTO DATA(ls_ret) WHERE type EQ 'E'
                                            AND number NE '609'.
        gs_msg-msg = ls_ret-message.
        gs_msg-msg_typ =  ls_ret-type.
        APPEND gs_msg TO gt_msg.
      ENDLOOP.
      CLEAR: gs_msg.
    ENDIF.
  ELSEIF gs_return-type EQ 'S'.
    gs_msg-icon = cs_5b.
    IF p_test IS INITIAL.
      gs_msg-doc_no = gs_return-message_v2+0(10).
    ENDIF.
    IF p_test IS NOT INITIAL.
      gs_msg-msg = text-007.
    ELSE.
      gs_msg-msg = text-008.
    ENDIF.
    gs_msg-msg_typ =  gs_return-type.
    APPEND gs_msg TO gt_msg.

    PERFORM update_with_item USING gv_bukrs gv_belnr gv_gjahr gs_msg.

    CLEAR: gs_msg.
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fcat.

  "Fieldcatalog
  PERFORM fill_fcat USING 'ICON' 'Status'.
  PERFORM fill_fcat USING 'SER_NO' 'Sr No'.
  PERFORM fill_fcat USING 'INV_DATE' 'Invoice Date'.
  PERFORM fill_fcat USING 'POST_DATE' 'Posting Date'.
  PERFORM fill_fcat USING 'DOC_TYPE' 'Document Type'.
  PERFORM fill_fcat USING 'REF' 'Reference'.
  PERFORM fill_fcat USING 'POST_KEY' 'Posting Key'.
  PERFORM fill_fcat USING 'VEND_CODE' 'Vendor Code'.
  PERFORM fill_fcat USING 'BILL_AMT' 'Bill Amount'.
  PERFORM fill_fcat USING 'CAL_TAX' 'Calculate Tax'.
  PERFORM fill_fcat USING 'BUS_PLACE' 'Business Place'.
  PERFORM fill_fcat USING 'SEC_CODE' 'Section Code'.
  PERFORM fill_fcat USING 'TEXT' 'Text'.
  PERFORM fill_fcat USING 'GL_CODE' 'GL Code'.
  PERFORM fill_fcat USING 'PAY_TERMS' 'Payemnt Terms'.
  PERFORM fill_fcat USING 'DISC_BASE' 'Disc. Base'.
  PERFORM fill_fcat USING 'WITH_TAX_CODE' 'Witholding Tax Code'.
  PERFORM fill_fcat USING 'WITH_TAX_BASE_VALUE' 'Witholding Tax Base Value'.
  PERFORM fill_fcat USING 'AMOUNT' 'Amount'.
  PERFORM fill_fcat USING 'TAX_CODE' 'Tax Code'.
  PERFORM fill_fcat USING 'BUS_AREA' 'Business Area'.
  PERFORM fill_fcat USING 'BUS_PLACE2' 'Business Place 2'.
  PERFORM fill_fcat USING 'COST_CENTER' 'Cost Center'.
  PERFORM fill_fcat USING 'QTY' 'Quantity'.
  PERFORM fill_fcat USING 'UOM' 'UOM'.
  PERFORM fill_fcat USING 'HSN' 'HSN'.
  PERFORM fill_fcat USING 'ASSIGNMENT' 'Assignment'.
  PERFORM fill_fcat USING 'TEXT2' 'Text2'.
  PERFORM fill_fcat USING 'MSG' 'Message'.
  PERFORM fill_fcat USING 'MSG_TYP' 'Message Type'.
  PERFORM fill_fcat USING 'DOC_NO' 'Document Number'.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  FILL_FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_1713   text
*      -->P_1714   text
*----------------------------------------------------------------------*
FORM fill_fcat USING p_fieldname p_description.

  gs_fcat-fieldname = p_fieldname.
  gs_fcat-seltext_l = p_description.

  CASE gs_fcat-fieldname.
    WHEN 'GL_CODE' OR 'DOC_NO' OR 'VEND_CODE'.
      gs_fcat-edit_mask = '==ALPHA'.
  ENDCASE.

  APPEND gs_fcat TO gt_fcat.
  CLEAR: gs_fcat.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  BDC_INSERT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
*FORM bdc_insert.
*
*
*  IF p_test IS INITIAL.
*
*    SET PARAMETER ID 'TAX_CODE' FIELD <fs_data>-with_tax_code.
*    SET PARAMETER ID 'HSN_SAC' FIELD <fs_data>-hsn.
*
*    CLEAR: gv_vend_amt,gv_wtax_amt,gv_quan,gv_custamt.
*    WRITE <fs_data>-inv_date TO gv_doc_date.
*    WRITE <fs_data>-post_date TO gv_post_date.
*
*    PERFORM bdc_dynpro      USING 'SAPMF05A'      '0100'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'
*                                                  '/00'.
*    PERFORM bdc_field       USING 'BKPF-BLDAT'
*                                                  gv_doc_date.
*    PERFORM bdc_field       USING 'BKPF-BLART'
*                                                  <fs_data>-doc_type.
*    PERFORM bdc_field       USING 'BKPF-BUKRS'
*                                                  cs_bcll.
*    PERFORM bdc_field       USING 'BKPF-BUDAT'
*                                                  gv_post_date.
*
*    PERFORM bdc_field       USING 'BKPF-WAERS'
*                                                  'INR'.
*    PERFORM bdc_field       USING 'BKPF-XBLNR'
*                                                  <fs_data>-ref.
*
*    PERFORM bdc_field       USING 'RF05A-NEWBS'
*                                                  '31'.
*    PERFORM bdc_field       USING 'RF05A-NEWKO'
*                                                  <fs_data>-vend_code.
*
*    PERFORM bdc_dynpro      USING 'SAPMF05A'      '0302'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'
*                                                  '/00'.
*
*    gv_vend_amt = <fs_data>-bill_amt.
*    CALL FUNCTION 'FTR_CORR_SWIFT_DELETE_ENDZERO'
*      CHANGING
*        c_value = gv_vend_amt.
*    REPLACE ALL OCCURRENCES OF '.' IN gv_vend_amt WITH space.
*
*    PERFORM bdc_field       USING 'BSEG-WRBTR'
*                                                  gv_vend_amt.
*    PERFORM bdc_field       USING 'BKPF-XMWST'
*                                                  <fs_data>-cal_tax. " 'X'.
*    PERFORM bdc_field       USING 'BSEG-BUPLA'
*                                                   <fs_data>-bus_place.
*    PERFORM bdc_field       USING 'BSEG-GSBER'
*                                                   <fs_data>-bus_area.
*
*    PERFORM bdc_field       USING 'BSEG-ZFBDT'
*                                                   gv_post_date.
*    PERFORM bdc_field       USING 'BSEG-SGTXT'
*                                                   <fs_data>-text.
*    PERFORM bdc_field       USING 'RF05A-NEWBS'
*                                                   <fs_data>-post_key.
*    PERFORM bdc_field       USING 'RF05A-NEWKO'
*                                                   <fs_data>-gl_code.
*
*    PERFORM bdc_dynpro      USING 'SAPLFWTD'       '0100'.
*    PERFORM bdc_field       USING 'BDC_CURSOR'
*                                                   'WITH_DIALG-WT_BASE(03)'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'
*                                                    '=GO'.
*
**    BREAK-POINT.
*    "Fetching Vendor master record (withholding tax types) X
*    SELECT *
*    FROM lfbw
*     INTO TABLE it_lfbw
*     WHERE lifnr = <fs_data>-vend_code
*      AND wt_subjct = abap_true
*      ORDER BY witht.
*
*    DATA: lv_count1(2) TYPE n,
*          lv_count2(2) TYPE n,
*          temp(25)     TYPE c,
*          temp2(25)    TYPE c,
*          temp_amt(25) TYPE c.
*
*    <fs_data>-vend_code = |{ <fs_data>-vend_code ALPHA = IN }|.
*
*    LOOP AT it_lfbw INTO wa_lfbw WHERE lifnr = <fs_data>-vend_code.
*      IF wa_lfbw-wt_withcd NE <fs_data>-with_tax_code.
**        lv_count2 = lv_count2 + 1.
*      ELSE.
*        lv_count1 = sy-tabix. "lv_count1 + 1.
*      ENDIF.
*    ENDLOOP.
*
*    LOOP AT it_lfbw INTO wa_lfbw WHERE lifnr = <fs_data>-vend_code.
*      IF wa_lfbw-wt_withcd NE <fs_data>-with_tax_code.
*        lv_count2 = sy-tabix.
**        CONCATENATE 'WITH_ITEM-WT_WITHCD' (lv_count2') INTO temp2.
*        PERFORM bdc_field       USING temp2  ''.
*      ENDIF.
*    ENDLOOP.
*
*    "Added on 13-Dec-2022
*    IF <fs_data>-with_tax_code IS NOT INITIAL.
*
*      CONCATENATE 'WITH_ITEM-WT_WITHCD('lv_count1')' INTO temp.
*
*      PERFORM bdc_field       USING temp
*                                    <fs_data>-with_tax_code.
*
*
**    PERFORM bdc_field       USING 'WITH_ITEM-WT_WITHCD(01)'
**                                                   ''.
**    PERFORM bdc_field       USING 'WITH_ITEM-WT_WITHCD(02)'
**                                                   ''.
**    PERFORM bdc_field       USING 'WITH_ITEM-WT_WITHCD(03)'
**                                                  <fs_data>-with_tax_code.
*
*      gv_wtax_amt = <fs_data>-with_tax_base_value.
*      CALL FUNCTION 'FTR_CORR_SWIFT_DELETE_ENDZERO'
*        CHANGING
*          c_value = gv_wtax_amt.
*      REPLACE ALL OCCURRENCES OF '.' IN gv_wtax_amt WITH space.
*
*      CONCATENATE 'WITH_DIALG-WT_BASE('lv_count1')' INTO temp.
*
*      PERFORM bdc_field       USING temp
*                                    gv_wtax_amt.
*
*    ENDIF.
*
**    PERFORM bdc_field       USING 'WITH_DIALG-WT_BASE(03)'
**                                    gv_wtax_amt.
*
*    """"""
*    LOOP AT gt_data_c ASSIGNING FIELD-SYMBOL(<fs_data_multi>)
*                                    WHERE vend_code EQ <fs_data>-vend_code
*                                      AND ser_no EQ <fs_data>-ser_no.
*
*      CLEAR: gv_sr_count.
*      LOOP AT gt_data_c ASSIGNING FIELD-SYMBOL(<fs_count>) WHERE ser_no =< <fs_data>-ser_no.
*        gv_sr_count = gv_sr_count + 1.
*      ENDLOOP.
*
*      IF gv_sr_count = sy-tabix.
*        gv_flag = abap_true.
*      ELSE.
*        CLEAR: gv_flag.
*      ENDIF.
*
*      gv_custamt = <fs_data_multi>-amount.
*      CALL FUNCTION 'FTR_CORR_SWIFT_DELETE_ENDZERO'
*        CHANGING
*          c_value = gv_custamt.
*      REPLACE ALL OCCURRENCES OF '.' IN  gv_custamt WITH space.
*
*      PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
*      IF gv_flag IS INITIAL.
*        PERFORM bdc_field       USING  'BDC_OKCODE'
*                                       '/00'.   "'=BS'.
*      ELSE.
*        PERFORM bdc_field       USING  'BDC_OKCODE'
*                                       '=BS'.
*      ENDIF.
*      PERFORM bdc_field       USING 'BSEG-WRBTR'
*                                      gv_custamt.
*      PERFORM bdc_field       USING 'BSEG-MWSKZ'
*                                    <fs_data_multi>-tax_code.
*      PERFORM bdc_field       USING 'BSEG-BUPLA'
*                                     <fs_data_multi>-bus_place2.
*
*      gv_quan = <fs_data>-qty.
*      CALL FUNCTION 'FTR_CORR_SWIFT_DELETE_ENDZERO'
*        CHANGING
*          c_value = gv_quan.
*      REPLACE ALL OCCURRENCES OF '.' IN gv_quan WITH space.
*
*      PERFORM bdc_field       USING 'BSEG-MENGE'
*                                     gv_quan.
*
*      PERFORM bdc_field       USING 'BSEG-MEINS'
*                                     <fs_data>-uom.
*
*      PERFORM bdc_field       USING 'BSEG-ZUONR'
*                                     <fs_data_multi>-assignment.
*
*      PERFORM bdc_field       USING 'BSEG-SGTXT'
*                                    <fs_data_multi>-text2.
*
*      IF gv_flag IS INITIAL.
*        PERFORM bdc_field       USING 'RF05A-NEWBS'
*                                       <fs_data_multi>-post_key.
*        PERFORM bdc_field       USING 'RF05A-NEWKO'
*                                      <fs_data_multi>-gl_code.
*      ENDIF.
*
*      PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
*      PERFORM bdc_field       USING 'BDC_OKCODE'
*                                     '=ENTE'.
*      PERFORM bdc_field       USING 'COBL-GSBER'
*                                    <fs_data_multi>-bus_area.
*      PERFORM bdc_field       USING 'COBL-KOSTL'
*                                    <fs_data_multi>-cost_center.
*
*    ENDLOOP.
*    """"""""
*
*    PERFORM bdc_dynpro      USING 'SAPMF05A'    '0700'.
*    PERFORM bdc_field       USING 'BDC_OKCODE'
*                                                '=BU'.
*    PERFORM bdc_field       USING 'BKPF-XBLNR'
*                                   <fs_data>-text2.
*
*    CALL TRANSACTION 'FB01'  USING gt_bdcdata MODE 'A' UPDATE 'A' MESSAGES INTO gt_message.
**    CALL TRANSACTION 'FB01'  USING gt_bdcdata MODE 'N' UPDATE 'A' MESSAGES INTO gt_message.
*
*    CLEAR: gt_bdcdata,gt_bdcdata[].
*
*    SORT gt_message BY msgtyp dynumb.
*    DELETE gt_message WHERE msgtyp NE 'S'.
*    DELETE gt_message WHERE dynumb NE 700.
*
*  ENDIF.
*
*
*  ASSIGN gt_message[ msgtyp = 'S' msgnr = '312' ] TO FIELD-SYMBOL(<fs_message_bdc>).
*  IF sy-subrc = 0.
*    gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
*                                                inv_date = inv_date
*                                                post_date = post_date
*                                                doc_type = doc_type
*                                                ref = ref
*                                                post_key = post_key
*                                                vend_code = vend_code
*                                                bill_amt = bill_amt
*                                                cal_tax = cal_tax
*                                                bus_place = bus_place
*                                                sec_code = sec_code
*                                                text = text
*                                                gl_code = gl_code
*                                                pay_terms = pay_terms
*                                                disc_base = disc_base
*                                                with_tax_code = with_tax_code
*                                                with_tax_base_value = with_tax_base_value
*                                                amount = amount
*                                                tax_code = tax_code
*                                                bus_area = bus_area
*                                                bus_place2 = bus_place2
*                                                cost_center = cost_center
*                                                qty = qty
*                                                uom = uom
*                                                hsn = hsn
*                                                assignment = assignment
*                                                text2 = text2 ).
*
*    gs_msg-icon = cs_5b.
*    IF p_test IS INITIAL.
*      gs_msg-doc_no = <fs_message_bdc>-msgv1.
*    ENDIF.
*    IF p_test IS NOT INITIAL.
*      gs_msg-msg = text-007.
*    ELSE.
*      IF gs_msg-doc_no IS NOT INITIAL.
*        gs_msg-msg = text-008.
*      ELSE.
*        gs_msg-msg = text-043.
*      ENDIF.
*    ENDIF.
*    gs_msg-msg_typ =  'S'.
*    APPEND gs_msg TO gt_msg.
*    CLEAR: gs_msg.
*
*  ELSE.
*    gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
*                                              inv_date = inv_date
*                                              post_date = post_date
*                                              doc_type = doc_type
*                                              ref = ref
*                                              post_key = post_key
*                                              vend_code = vend_code
*                                              bill_amt = bill_amt
*                                              cal_tax = cal_tax
*                                              bus_place = bus_place
*                                              sec_code = sec_code
*                                              text = text
*                                              gl_code = gl_code
*                                              pay_terms = pay_terms
*                                              disc_base = disc_base
*                                              with_tax_code = with_tax_code
*                                              with_tax_base_value = with_tax_base_value
*                                              amount = amount
*                                              tax_code = tax_code
*                                              bus_area = bus_area
*                                              bus_place2 = bus_place2
*                                              cost_center = cost_center
*                                              qty = qty
*                                              uom = uom
*                                              hsn = hsn
*                                              assignment = assignment
*                                              text2 = text2 ).
*
*    IF gt_message IS INITIAL AND p_test IS INITIAL.
*      gs_msg-msg = text-043.
*      gs_msg-icon = cs_5c.
*      gs_msg-msg_typ = 'E'.
*    ELSE.
*      gs_msg-msg = text-007.
*      gs_msg-icon = cs_5b.
*      gs_msg-msg_typ = 'S'.
*    ENDIF.
*
*    APPEND gs_msg TO gt_msg.
*    CLEAR: gs_msg.
*  ENDIF.
*  CLEAR: gt_message,gt_message[].
*
*
*
*ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_0501   text
*      -->P_0502   text
*----------------------------------------------------------------------*
FORM bdc_dynpro  USING    program dynpro.

  CLEAR gs_bdcdata.
  gs_bdcdata-program  = program.
  gs_bdcdata-dynpro   = dynpro.
  gs_bdcdata-dynbegin = 'X'.
  APPEND gs_bdcdata TO gt_bdcdata.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  BDC_FIELD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_0506   text
*      -->P_0507   text
*----------------------------------------------------------------------*
FORM bdc_field  USING   fnam fval.

  CLEAR gs_bdcdata.
  gs_bdcdata-fnam = fnam.
  gs_bdcdata-fval = fval.
  IF fnam = 'INVFO-WRBTR' OR fnam = 'ACGL_ITEM-WRBTR(01)' OR fnam = 'BSEG-WRBTR'
    OR fnam = 'ACGL_ITEM-MENGE(01)'.
    CONDENSE  gs_bdcdata-fval.
  ENDIF.
  APPEND gs_bdcdata TO gt_bdcdata.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  UPDATE_WITH_ITEM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GV_BUKRS  text
*      -->P_GV_BELNR  text
*      -->P_GV_GJAHR  text
*----------------------------------------------------------------------*
FORM update_with_item  USING    p_gv_bukrs
                                p_gv_belnr
                                p_gv_gjahr
                                gs_msg TYPE st_msg.

  SELECT mandt,
lifnr,
bukrs,
witht,
wt_subjct,
qsrec,
wt_wtstcd,
wt_withcd,
wt_exnr,
wt_exrt,
wt_exdf,
wt_exdt,
wt_wtexrs
    FROM lfbw
    INTO TABLE @DATA(lt_lfbw)
    WHERE lifnr = @gs_msg-vend_code
    AND bukrs = @p_gv_bukrs.

  "Fetching Rate for TDS fees
  SELECT *
  FROM t059z
  INTO TABLE @DATA(lt_t059z)
    FOR ALL ENTRIES IN @lt_lfbw
 WHERE land1 EQ @cs_in
   AND wt_withcd EQ @lt_lfbw-wt_withcd.

*    "Fetching With-holding Tax GL
*      SELECT konth
*      FROM t030
*      INTO table @data(lt_t030)
*        FOR ALL ENTRIES IN @lt_lfbw
*      WHERE komok EQ @lt_lfbw-wt_withcd
*        AND ktopl EQ @cs_bcll.


  IF lt_lfbw IS NOT INITIAL.
    LOOP AT lt_lfbw ASSIGNING FIELD-SYMBOL(<fs_lfbw>).
      gs_with_item-mandt =  sy-mandt.
      gs_with_item-bukrs =  p_gv_bukrs.
      gs_with_item-belnr =  p_gv_belnr.
      gs_with_item-gjahr =  p_gv_gjahr.

      gs_with_item-buzei = sy-tabix.
      gs_with_item-witht = <fs_lfbw>-witht.
      IF <fs_lfbw>-wt_withcd = gs_msg-with_tax_code .
        gs_with_item-wt_withcd = <fs_lfbw>-wt_withcd.
        gs_with_item-wt_qsshh = gs_msg-with_tax_base_value * -1.
        gs_with_item-wt_qsshb = gs_msg-with_tax_base_value * -1.


        "Fetching Rate for TDS fees
*      SELECT SINGLE *
*      FROM t059z
*      INTO @DATA(ls_t059z)
*     WHERE land1 EQ @cs_in
*       AND wt_withcd EQ @gs_with_item-wt_withcd.
        READ TABLE lt_t059z INTO DATA(ls_t059z) WITH KEY wt_withcd = gs_with_item-wt_withcd.
        IF sy-subrc EQ 0.
          gs_with_item-qsatz = ls_t059z-qsatz.
          TRY.
              gs_with_item-wt_qbshh = gs_with_item-wt_qsshh * ( gs_with_item-qsatz / cs_100 ).
            CATCH cx_sy_zerodivide.
          ENDTRY.
        ENDIF.
        "<----Added TDS Roundoff Logic to show nearest value of TDS Amt on 09-Nov-2022 by Shahin
        gv_tds_amt = gs_with_item-wt_qbshh.

        "FM to get nearest rounding off amt
        CALL FUNCTION 'J_1I6_ROUND_TO_NEAREST_AMT'
          EXPORTING
            i_amount = gv_tds_amt
          IMPORTING
            e_amount = gv_ntds_amt.

        TRY. gv_rem_amt = gv_ntds_amt - gs_with_item-wt_qbshha. CATCH cx_sy_arithmetic_error. ENDTRY.
        gs_with_item-wt_qbshh = gv_ntds_amt.
        gs_with_item-wt_qbshb = gv_ntds_amt.

        gs_with_item-koart = 'K'.
        gs_with_item-wt_acco = |{ gs_msg-vend_code ALPHA = IN }|.

        "Fetching With-holding Tax GL
        SELECT SINGLE konth
        FROM t030
        INTO gs_with_item-hkont
        WHERE komok EQ gs_with_item-wt_withcd
          AND ktopl EQ cs_bcll.

        gs_with_item-qsrec = <fs_lfbw>-qsrec.

        gs_with_item-wt_qbshha = gv_ntds_amt.
        gs_with_item-wt_qbshhb = gv_ntds_amt.


        gs_with_item-wt_qsfhh = gv_ntds_amt * -1.
        gs_with_item-wt_qsfhb = gv_ntds_amt * -1.

        gs_with_item-j_1ibuzei = gv_count.

      ENDIF.
      APPEND gs_with_item TO gt_with_item.
      CLEAR gs_with_item.

    ENDLOOP.
  ENDIF.
  IF gt_with_item IS NOT INITIAL.
    MODIFY with_item FROM TABLE gt_with_item .
    CLEAR gt_with_item.
  ENDIF.

  SELECT *
  FROM bseg
  INTO TABLE gt_bseg
  WHERE bukrs = p_gv_bukrs
  AND belnr = p_gv_belnr
  AND gjahr = p_gv_gjahr.

  IF gt_bseg IS NOT INITIAL.
    SORT  gt_bseg BY buzei DESCENDING.
    READ TABLE gt_bseg ASSIGNING FIELD-SYMBOL(<fs_bseg>) INDEX 1.
    IF sy-subrc = 0.
      IF <fs_bseg>-buzid = ''.
        READ TABLE lt_lfbw INTO DATA(ls_lfbw) WITH KEY wt_withcd = gs_msg-with_tax_code.
        IF sy-subrc = 0.
*          <fs_bseg>-qsskz = ls_lfbw-witht.

*        <fs_bseg>-qsskz = gs_msg-with_tax_code.
          UPDATE bseg SET :
                qsskz = ls_lfbw-witht
                WHERE belnr  = <fs_bseg>-belnr
                AND bukrs = <fs_bseg>-bukrs
                AND buzei = <fs_bseg>-buzei.
        ENDIF.
      ENDIF.
    ENDIF.

    SORT gt_bseg BY buzei ASCENDING.
    READ TABLE gt_bseg ASSIGNING <fs_bseg> INDEX 1.
    IF sy-subrc = 0.
      <fs_bseg>-qbshb = gs_msg-with_tax_base_value.
      READ TABLE lt_t059z INTO ls_t059z WITH KEY wt_withcd = gs_msg-with_tax_code.
      IF sy-subrc EQ 0.
*          gs_with_item-qsatz = ls_t059z-qsatz.
        TRY.
            <fs_bseg>-qbshb = <fs_bseg>-qbshb * ( ls_t059z-qsatz / cs_100 ).
          CATCH cx_sy_zerodivide.
        ENDTRY.
      ENDIF.
      "<----Added TDS Roundoff Logic to show nearest value of TDS Amt on 09-Nov-2022 by Shahin
      gv_tds_amt = <fs_bseg>-qbshb.

      "FM to get nearest rounding off amt
      CALL FUNCTION 'J_1I6_ROUND_TO_NEAREST_AMT'
        EXPORTING
          i_amount = gv_tds_amt
        IMPORTING
          e_amount = gv_ntds_amt.

*        TRY. gv_rem_amt = gv_ntds_amt - gs_with_item-wt_qbshha. CATCH cx_sy_arithmetic_error. ENDTRY.
*        gs_with_item-wt_qbshh = gv_ntds_amt.
      <fs_bseg>-qbshb = gv_ntds_amt.

      UPDATE bseg SET :
              qbshb = gv_ntds_amt
              WHERE belnr  = <fs_bseg>-belnr
              AND bukrs = <fs_bseg>-bukrs
              AND buzei = <fs_bseg>-buzei.
    ENDIF.
  ENDIF.
*  IF gt_bseg IS NOT INITIAL.
*    UPDATE bseg FROM TABLE gt_bseg.
*    CLEAR gt_bseg.
*  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  FB60_BDC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fb60_bdc .
  DATA : lv_index TYPE c LENGTH 3.
  gt_data_c[] = gt_data[].
  DELETE ADJACENT DUPLICATES FROM gt_data COMPARING ser_no.
  lv_mode = 'N'.
  lv_update = 'A'.
  LOOP AT gt_data ASSIGNING <fs_data>.


    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=DUMMY'.
    PERFORM bdc_field       USING 'RF05A-BUSCS'
                                  'R'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'INVFO-XMWST'.
    PERFORM bdc_field       USING 'INVFO-ACCNT'
                                  <fs_data>-vend_code.

    CONCATENATE <fs_data>-inv_date+6(2) '.'
                <fs_data>-inv_date+4(2) '.'
                <fs_data>-inv_date+0(4) INTO lv_datep.

    PERFORM bdc_field       USING 'INVFO-BLDAT'
                                  lv_datep .
    PERFORM bdc_field       USING 'INVFO-XBLNR'
                                  <fs_data>-ref.
    PERFORM bdc_field       USING 'INVFO-BUDAT'
                                  lv_datep.
    PERFORM bdc_field       USING 'INVFO-BLART'
                                  'KT'.
*    <fs_data>-bill_amt = <fs_data>-bill_amt.
*    CONDENSE <fs_data>-bill_amt.
    PERFORM bdc_field       USING 'INVFO-WRBTR'
                                  <fs_data>-bill_amt.
    PERFORM bdc_field       USING 'INVFO-WAERS'
                                  'INR'.
    PERFORM bdc_field       USING 'INVFO-XMWST'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=DUMMY'.
    PERFORM bdc_field       USING 'RF05A-BUSCS'
                                  'R'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'INVFO-MWSKZ'.
    PERFORM bdc_field       USING 'INVFO-ACCNT'
                                  <fs_data>-vend_code.
    PERFORM bdc_field       USING 'INVFO-XBLNR'
                                  <fs_data>-ref.
    PERFORM bdc_field       USING 'INVFO-BLART'
                                  'KT'.
    PERFORM bdc_field       USING 'INVFO-WRBTR'
                                  <fs_data>-bill_amt.
    PERFORM bdc_field       USING 'INVFO-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'INVFO-MWSKZ'
                                  <fs_data>-tax_code.
    PERFORM bdc_field       USING 'INVFO-GST_PART'
                                  <fs_data>-vend_code.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '/00'.
    PERFORM bdc_field       USING 'RF05A-BUSCS'
                                  'R'.
    PERFORM bdc_field       USING 'INVFO-ACCNT'
                                  <fs_data>-vend_code.
    PERFORM bdc_field       USING 'INVFO-XBLNR'
                                  <fs_data>-ref.
    PERFORM bdc_field       USING 'INVFO-BLART'
                                  'KT'.
    PERFORM bdc_field       USING 'INVFO-WRBTR'
                                  <fs_data>-bill_amt.
    PERFORM bdc_field       USING 'INVFO-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'INVFO-MWSKZ'
                                  <fs_data>-tax_code.
    PERFORM bdc_field       USING 'INVFO-BUPLA'
                                  <fs_data>-bus_place.
    PERFORM bdc_field       USING 'INVFO-SGTXT'
                                  <fs_data>-text.
    PERFORM bdc_field       USING 'INVFO-GST_PART'
                                  <fs_data>-vend_code.
    CLEAR lv_index.
    lv_index = '01'.

    DATA(lv_count) = lines( VALUE tt_data( FOR gs_data_c IN gt_data_c
                 WHERE ( vend_code = <fs_data>-vend_code ) ( gs_data_c ) ) ).
    IF lv_count = 1.
      lv_index = lv_index + '01'.
      IF lv_index > 1.
        lv_index = '01'.
      ENDIF.
      CONDENSE lv_index.
      CONCATENATE 'ACGL_ITEM-MARKSP(' lv_index ')' INTO DATA(lv_mark).
      CONCATENATE 'ACGL_ITEM-HKONT(' lv_index ')' INTO DATA(lv_gl).
      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING 'BDC_CURSOR'
                                fnam .                    "'ACGL_ITEM-HSN_SAC(01)'.
      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-HKONT(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-HKONT(01)'
                                    <fs_data>-gl_code.        "'4456'.

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-WRBTR(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-WRBTR(01)'
                                    <fs_data>-bill_amt.         "*

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-GSBER(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                       "'ACGL_ITEM-GSBER(01)'
                                    <fs_data>-bus_area.        "'MUM'.

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-KOSTL(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-KOSTL(01)'
                                    <fs_data>-cost_center.      "'56C'.

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-MENGE(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-MENGE(01)'
                                    <fs_data>-qty.              "'1'.

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-MEINS(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-MEINS(01)'
                                    'NOS'.

      CLEAR fnam.
      CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
      PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-HSN_SAC(01)'
                                    <fs_data>-hsn.              "'9963'.

      PERFORM bdc_field       USING 'BDC_OKCODE'
                                    '=ENTE'.
      PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
      PERFORM bdc_field       USING 'BDC_OKCODE'
                                    '=WEIT'.
      PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
      PERFORM bdc_field       USING 'BDC_OKCODE'
                                    '=PI'.
*      PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
*      PERFORM bdc_field       USING 'BDC_CURSOR'
*                                    'BSEG-BUPLA'.
*      PERFORM bdc_field       USING 'BDC_OKCODE'
*                                    '/00'.
*      PERFORM bdc_field       USING 'BSEG-WRBTR'
*                                    <fs_data>-bill_amt. "'10,000.00'.
*      PERFORM bdc_field       USING 'BSEG-MWSKZ'
*                                    'O1'.
*      PERFORM bdc_field       USING 'BKPF-XMWST'
*                                    'X'.
*      PERFORM bdc_field       USING 'BSEG-BUPLA'
*                                    <fs_data>-bus_place. "'MAH'.
*      PERFORM bdc_field       USING 'BSEG-MENGE'
*                                    <fs_data>-qty."'1'.
*      PERFORM bdc_field       USING 'BSEG-MEINS'
*                                    'NOS'.
*      PERFORM bdc_field       USING 'DKACB-FMORE'
*                                    'X'.
*      PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
*      PERFORM bdc_field       USING 'BDC_CURSOR'
*                                    'COBL-GSBER'.
*      PERFORM bdc_field       USING 'BDC_OKCODE'
*                                    '=ENTE'.
*      PERFORM bdc_field       USING 'COBL-GSBER'
*                                    <fs_data>-bus_area. "'MUM'.
*      PERFORM bdc_field       USING 'COBL-KOSTL'
*                                    <fs_data>-cost_center."'56C'.
*      PERFORM bdc_field       USING 'BDC_OKCODE'
*                                  '=RW'.
    ELSE.
      LOOP AT gt_data_c INTO gs_data_c WHERE ser_no EQ <fs_data>-ser_no.

        lv_index = lv_index + '01'.
        IF lv_index > 1.
          lv_index = '01'.
        ENDIF.
        CONDENSE lv_index.

        CONCATENATE 'ACGL_ITEM-MARKSP(' lv_index ')' INTO lv_mark.
        CONCATENATE 'ACGL_ITEM-HKONT(' lv_index ')' INTO lv_gl.


        IF lv_index = 1.

          PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
          PERFORM bdc_field       USING 'BDC_CURSOR'
                                lv_gl.
          PERFORM bdc_field       USING lv_mark
                                'X'.
          PERFORM bdc_field USING 'BDC_OKCODE'
                                 '=0005'.
          CLEAR : lv_mark,lv_gl.
        ENDIF.
        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING 'BDC_CURSOR'
                                  fnam .                    "'ACGL_ITEM-HSN_SAC(01)'.
        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-HKONT(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-HKONT(01)'
                                      gs_data_c-gl_code.        "'4456'.

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-WRBTR(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-WRBTR(01)'
                                      gs_data_c-bill_amt.         "*

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-GSBER(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                       "'ACGL_ITEM-GSBER(01)'
                                      gs_data_c-bus_area.        "'MUM'.

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-KOSTL(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-KOSTL(01)'
                                      gs_data_c-cost_center.      "'56C'.

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-MENGE(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-MENGE(01)'
                                      gs_data_c-qty.              "'1'.

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-MEINS(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-MEINS(01)'
                                      'NOS'.

        CLEAR fnam.
        CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
        PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-HSN_SAC(01)'
                                      gs_data_c-hsn.              "'9963'.
*        PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
*        PERFORM bdc_field       USING 'BDC_CURSOR'
*                                      'BSEG-BUPLA'.
*        PERFORM bdc_field       USING 'BDC_OKCODE'
*                                      '/00'.
*        PERFORM bdc_field       USING 'BSEG-WRBTR'
*                                      <fs_data>-bill_amt. "'10,000.00'.
*        PERFORM bdc_field       USING 'BSEG-MWSKZ'
*                                      'O1'.
*        PERFORM bdc_field       USING 'BKPF-XMWST'
*                                      'X'.
*        PERFORM bdc_field       USING 'BSEG-BUPLA'
*                                      <fs_data>-bus_place. "'MAH'.
*        PERFORM bdc_field       USING 'BSEG-MENGE'
*                                      <fs_data>-qty."'1'.
*        PERFORM bdc_field       USING 'BSEG-MEINS'
*                                      'NOS'.
*        PERFORM bdc_field       USING 'DKACB-FMORE'
*                                      'X'.
*        PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
*        PERFORM bdc_field       USING 'BDC_CURSOR'
*                                      'COBL-GSBER'.
*        PERFORM bdc_field       USING 'BDC_OKCODE'
*                                      '=ENTE'.
*        PERFORM bdc_field       USING 'COBL-GSBER'
*                                      gs_data_c-bus_area. "'MUM'.
*        PERFORM bdc_field       USING 'COBL-KOSTL'
*                                      gs_data_c-cost_center."'56C'.
*        PERFORM bdc_field       USING 'BDC_OKCODE'
*                                    '=RW'.
*    PERFORM bdc_field       USING 'COBL-PRCTR'
*                                  '9999'.
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING 'BDC_CURSOR'
*                                     fnam.                    "'ACGL_ITEM-HSN_SAC(01)'.
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-HKONT(' lv_index ')' INTO fnam.
**      DATA(LV_GL) = FNAM.
*      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-HKONT(01)'
*                                    gw_data-gl_account .        "RECORD-HKONT_01_040.
*
*      CLEAR fnam.
*      CLEAR :amt_dcr,amt_dcr_zero,amt_dcr_c.
*      amt_dcr = gw_data-amt_doccur.         "changed by sufyan(13.09.2021)
***      SPLIT AMT_DCR AT '.' INTO AMT_DCR AMT_DCR_ZERO.   "commented by sufyan(10.09.2021)
***      CONDENSE AMT_DCR.
*      CONCATENATE 'ACGL_ITEM-WRBTR(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                    "'ACGL_ITEM-WRBTR(01)'
*                                     amt_dcr.       "RECORD-WRBTR_01_041.
*
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-MWSKZ(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                    "'ACGL_ITEM-WRBTR(01)'
*                                     gw_data-tax_code.       "RECORD-WRBTR_01_041.
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-ZUONR(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                        "'ACGL_ITEM-ZUONR(01)'
*                                    gw_data-alloc_nmbr.         "RECORD-ZUONR_01_042.
*
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-SGTXT(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-SGTXT(01)'
*                                    gw_data-item_text.      "RECORD-SGTXT_01_043.
*
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-PRCTR(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-PRCTR(01)'
*                                    gw_data-profit_ctr   .     "RECORD-PRCTR_01_044.
*
*      "ACGL_ITEM-SEGMENT
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-SEGMENT(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam                      "'ACGL_ITEM-PRCTR(01)'
*                                    gw_data-segment   . "'COMM'.     "RECORD-PRCTR_01_044.
*      "SEGMENT  added by sufyan(08.09.2021)
*      CLEAR fnam.
*      CONCATENATE 'ACGL_ITEM-HSN_SAC(' lv_index ')' INTO fnam.
*      PERFORM bdc_field       USING fnam
*                                    gw_data-hsn.


        CLEAR gs_data_c.
      ENDLOOP.
    ENDIF.

    PERFORM bdc_field       USING 'RF05A-BUSCS'
                                  'R'.
    PERFORM bdc_field       USING 'INVFO-ACCNT'
                                  <fs_data>-vend_code.      "'10000'.
    PERFORM bdc_field       USING 'INVFO-XBLNR'
                                  <fs_data>-ref.            "'123456'.
    PERFORM bdc_field       USING 'INVFO-BLART'
                                  'KT'.
    PERFORM bdc_field       USING 'INVFO-WRBTR'
                                  <fs_data>-bill_amt. "'1,000.00'.
    PERFORM bdc_field       USING 'INVFO-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'INVFO-MWSKZ'
                                  <fs_data>-tax_code. "'O1'.
    PERFORM bdc_field       USING 'INVFO-BUPLA'
                                  <fs_data>-bus_place. "'MAH'.
    PERFORM bdc_field       USING 'INVFO-SGTXT'
                                  <fs_data>-text. "'TEST'.
    PERFORM bdc_field       USING 'INVFO-GST_PART'
                                  <fs_data>-vend_code.      "'10000'.
    PERFORM bdc_field       USING 'INVFO-PLC_SUP'
                                  <fs_data>-bus_place. "'MAH'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'ACGL_ITEM-HKONT(01)'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-BUPLA'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=RW'.
    PERFORM bdc_field       USING 'BSEG-WRBTR'
                                  <fs_data>-bill_amt. "'1,000.00'.
    PERFORM bdc_field       USING 'BSEG-MWSKZ'
                                  <fs_data>-tax_code. "'O1'.
    PERFORM bdc_field       USING 'BKPF-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  <fs_data>-bus_place. "'MAH'.
    PERFORM bdc_field       USING 'BSEG-MENGE'
                                  <fs_data>-qty."'1'.
    PERFORM bdc_field       USING 'BSEG-MEINS'
                                  'NOS'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  <fs_data>-bus_area. "'MUM'.
    PERFORM bdc_field       USING 'COBL-KOSTL'
                                  <fs_data>-cost_center."'56C'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=RW'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=WT'.
    PERFORM bdc_field       USING 'RF05A-BUSCS'
                                  'R'.
    PERFORM bdc_field       USING 'INVFO-ACCNT'
                                  <fs_data>-vend_code.      "'10000'.
    PERFORM bdc_field       USING 'INVFO-XBLNR'
                                  <fs_data>-ref.            "'123456'.
    PERFORM bdc_field       USING 'INVFO-BLART'
                                  'KT'.
    PERFORM bdc_field       USING 'INVFO-WRBTR'
                                  <fs_data>-bill_amt. "'1,000.00'.
    PERFORM bdc_field       USING 'INVFO-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'INVFO-MWSKZ'
                                  <fs_data>-tax_code."'O1'.
    PERFORM bdc_field       USING 'INVFO-BUPLA'
                                  <fs_data>-bus_place."'MAH'.
    PERFORM bdc_field       USING 'INVFO-SGTXT'
                                  <fs_data>-text."'TEST'.
    PERFORM bdc_field       USING 'INVFO-GST_PART'
                                  <fs_data>-vend_code.      "'10000'.
    PERFORM bdc_field       USING 'INVFO-PLC_SUP'
                                  <fs_data>-bus_place. "'MAH'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'ACGL_ITEM-HKONT(01)'.

    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '/00'.

    CLEAR gt_lfbw.
    SELECT lifnr
             bukrs
             witht
             wt_withcd
        FROM lfbw
        INTO TABLE gt_lfbw
        WHERE lifnr = <fs_data>-vend_code
          AND bukrs = '1000'.

    DATA(lv_cnttds) = lines( VALUE tt_lfbw( FOR lw_lfbw IN gt_lfbw
                     WHERE ( lifnr = <fs_data>-vend_code ) ( lw_lfbw ) ) ).

    CLEAR lv_count.
    DO lv_cnttds TIMES.
      lv_count = lv_count + 1.

      DATA(lv_field) = |ACWT_ITEM-WT_WITHCD({ lv_count })|.
      READ TABLE gt_lfbw ASSIGNING FIELD-SYMBOL(<fs_lfbw>)
                                       WITH KEY wt_withcd = <fs_data>-with_tax_code.
      IF sy-tabix <> lv_count.

        PERFORM bdc_field       USING lv_field
                                      ''.
      ENDIF.
    ENDDO.
*    PERFORM bdc_field       USING 'BDC_CURSOR'
*                                  'ACWT_ITEM-WT_WITHCD(03)'.
*    PERFORM bdc_field       USING 'ACWT_ITEM-WT_WITHCD(02)'
*                                  ''.
*    PERFORM bdc_field       USING 'ACWT_ITEM-WT_WITHCD(03)'
*                                  ''.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '1100'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=BS'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'ACWT_ITEM-WT_WITHCD(03)'.
    PERFORM bdc_dynpro      USING 'SAPMSSY0' '0120'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  '13/85'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=&IC1'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0302'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '/00'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'BSEG-GSBER'
                                  'mum'.
    PERFORM bdc_field       USING 'BSEG-ZFBDT'
                                  '11.01.2024'.
    PERFORM bdc_field       USING 'BSEG-SGTXT'
                                  'TEST'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0302'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'BSEG-GSBER'
                                  'MUM'.
    PERFORM bdc_field       USING 'BSEG-ZFBDT'
                                  '11.01.2024'.
    PERFORM bdc_field       USING 'BSEG-SGTXT'
                                  'TEST'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'BSEG-MENGE'
                                  '1'.
    PERFORM bdc_field       USING 'BSEG-MEINS'
                                  'NOS'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-KOSTL'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-KOSTL'
                                  '56C'.
    PERFORM bdc_field       USING 'COBL-PRCTR'
                                  '9999'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  'mum'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  'mum'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  'mum'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  'mum'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'BSEG-WRBTR'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=S+'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  'MAH'.
    PERFORM bdc_field       USING 'DKACB-FMORE'
                                  'X'.
    PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'COBL-GSBER'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'COBL-GSBER'
                                  'mum'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=ENTE'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=RW'.
    PERFORM bdc_dynpro      USING 'SAPMSSY0' '0120'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=BU'.
    CALL TRANSACTION 'FB60'  USING gt_bdcdata MODE lv_mode UPDATE lv_update MESSAGES INTO gt_message.

    CLEAR: gt_bdcdata,gt_bdcdata[].

    SORT gt_message BY msgtyp dynumb.
    DELETE gt_message WHERE msgtyp NE 'S'.
    DELETE gt_message WHERE dynumb NE 300.

    ASSIGN gt_message[ msgtyp = 'S' msgnr = '312' ] TO FIELD-SYMBOL(<fs_message_bdc>).
    IF sy-subrc = 0.
      gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                                  inv_date = inv_date
                                                  post_date = post_date
                                                  doc_type = doc_type
                                                  ref = ref
                                                  post_key = post_key
                                                  vend_code = vend_code
                                                  bill_amt = bill_amt
                                                  cal_tax = cal_tax
                                                  bus_place = bus_place
                                                  sec_code = sec_code
                                                  text = text
                                                  gl_code = gl_code
                                                  pay_terms = pay_terms
                                                  disc_base = disc_base
                                                  with_tax_code = with_tax_code
                                                  with_tax_base_value = with_tax_base_value
                                                  amount = amount
                                                  tax_code = tax_code
                                                  bus_area = bus_area
                                                  bus_place2 = bus_place2
                                                  cost_center = cost_center
                                                  qty = qty
                                                  uom = uom
                                                  hsn = hsn
                                                  assignment = assignment
                                                  text2 = text2 ).

      gs_msg-icon = cs_5b.
*      IF p_test IS INITIAL.
*        gs_msg-doc_no = <fs_message_bdc>-msgv1.
*      ENDIF.
*      IF p_test IS NOT INITIAL.
*        gs_msg-msg = text-007.
*      ELSE.
      IF gs_msg-doc_no IS NOT INITIAL.
        gs_msg-msg = text-008.
      ELSE.
        gs_msg-msg = text-043.
      ENDIF.
    ENDIF.
    gs_msg-msg_typ =  'S'.
    APPEND gs_msg TO gt_msg.
    CLEAR: gs_msg.

*    ELSE.
    gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                              inv_date = inv_date
                                              post_date = post_date
                                              doc_type = doc_type
                                              ref = ref
                                              post_key = post_key
                                              vend_code = vend_code
                                              bill_amt = bill_amt
                                              cal_tax = cal_tax
                                              bus_place = bus_place
                                              sec_code = sec_code
                                              text = text
                                              gl_code = gl_code
                                              pay_terms = pay_terms
                                              disc_base = disc_base
                                              with_tax_code = with_tax_code
                                              with_tax_base_value = with_tax_base_value
                                              amount = amount
                                              tax_code = tax_code
                                              bus_area = bus_area
                                              bus_place2 = bus_place2
                                              cost_center = cost_center
                                              qty = qty
                                              uom = uom
                                              hsn = hsn
                                              assignment = assignment
                                              text2 = text2 ).

    IF gt_message IS INITIAL ."AND p_test IS INITIAL.
      gs_msg-msg = text-043.
      gs_msg-icon = cs_5c.
      gs_msg-msg_typ = 'E'.
    ELSE.
      gs_msg-msg = text-007.
      gs_msg-icon = cs_5b.
      gs_msg-msg_typ = 'S'.
    ENDIF.

    APPEND gs_msg TO gt_msg.
    CLEAR: gs_msg.
*    ENDIF.
    CLEAR: gt_message,gt_message[].
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  FB01_BDC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fb01_bdc .
  DATA : lv_index TYPE c LENGTH 3.
  gt_data_c[] = gt_data[].
  DELETE ADJACENT DUPLICATES FROM gt_data COMPARING ser_no.
  lv_mode = 'N'.
  lv_update = 'A'.
  LOOP AT gt_data ASSIGNING <fs_data>.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0100'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'RF05A-NEWKO'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '/00'.
    CONCATENATE <fs_data>-inv_date+6(2) '.'
                <fs_data>-inv_date+4(2) '.'
                <fs_data>-inv_date+0(4) INTO lv_datei.
    PERFORM bdc_field       USING 'BKPF-BLDAT'
                                  lv_datei. "'12.01.2024'.
    PERFORM bdc_field       USING 'BKPF-BLART'
                                  'KT'.
    PERFORM bdc_field       USING 'BKPF-BUKRS'
                                  'BCLL'.
    CONCATENATE <fs_data>-post_date+6(2) '.'
                <fs_data>-post_date+4(2) '.'
                <fs_data>-post_date+0(4) INTO lv_datep.
    PERFORM bdc_field       USING 'BKPF-BUDAT'
                                  lv_datep."'12.01.2024'.
    PERFORM bdc_field       USING 'BKPF-MONAT'
                                  '10'.
    PERFORM bdc_field       USING 'BKPF-WAERS'
                                  'INR'.
    PERFORM bdc_field       USING 'BKPF-XBLNR'
                                  <fs_data>-ref."'1133'.
    PERFORM bdc_field       USING 'BKPF-BKTXT'
                                  <fs_data>-text."'test'.
    PERFORM bdc_field       USING 'FS006-DOCID'
                                  '*'.
    PERFORM bdc_field       USING 'RF05A-NEWBS'
                                  '31'.
    PERFORM bdc_field       USING 'RF05A-NEWKO'
                                  <fs_data>-vend_code.      "'10000'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0302'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'RF05A-NEWKO'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '/00'.
    PERFORM bdc_field       USING 'BSEG-WRBTR'
                                  <fs_data>-bill_amt."'1000'.
    PERFORM bdc_field       USING 'BKPF-XMWST'
                                  'X'.
    PERFORM bdc_field       USING 'BSEG-BUPLA'
                                  <fs_data>-bus_place."'mah'.
    PERFORM bdc_field       USING 'BSEG-GSBER'
                                  <fs_data>-bus_area."'mum'.
    PERFORM bdc_field       USING 'BSEG-ZFBDT'
                                  lv_datep."'12.01.2024'.
    PERFORM bdc_field       USING 'BSEG-ZUONR'
                                  <fs_data>-assignment."'asdadfs'.
    PERFORM bdc_field       USING 'BSEG-SGTXT'
                                  <fs_data>-text2."'test1'.
    PERFORM bdc_field       USING 'RF05A-NEWBS'
                                  <fs_data>-post_key."'40'.
    PERFORM bdc_field       USING 'RF05A-NEWKO'
                                  <fs_data>-gl_code."'4456'.


    PERFORM bdc_dynpro      USING 'SAPLFWTD' '0100'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'WITH_ITEM-WT_WITHCD(03)'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=GO'.
    CLEAR gt_lfbw.
    SELECT lifnr
             bukrs
             witht
             wt_withcd
        FROM lfbw
        INTO TABLE gt_lfbw
        WHERE lifnr = <fs_data>-vend_code
          AND bukrs = '1000'.

    DATA(lv_cnttds) = lines( VALUE tt_lfbw( FOR lw_lfbw IN gt_lfbw
                     WHERE ( lifnr = <fs_data>-vend_code ) ( lw_lfbw ) ) ).

    CLEAR lv_count.
    DO lv_cnttds TIMES.
      lv_count = lv_count + 1.

      DATA(lv_field) = |WITH_ITEM-WT_WITHCD({ lv_count })|.
      READ TABLE gt_lfbw ASSIGNING FIELD-SYMBOL(<fs_lfbw>)
                                       WITH KEY wt_withcd = <fs_data>-with_tax_code.
      IF sy-tabix <> lv_count.

        PERFORM bdc_field       USING lv_field
                                      ''.
      ENDIF.
    ENDDO.
*    PERFORM bdc_field       USING 'WITH_ITEM-WT_WITHCD(01)'
*                                  ''.
*    PERFORM bdc_field       USING 'WITH_ITEM-WT_WITHCD(03)'
*                                  ''.
    CLEAR lv_count.
    DATA(lv_count) = lines( VALUE tt_data( FOR gs_data_c IN gt_data_c
                 WHERE ( vend_code = <fs_data>-vend_code ) ( gs_data_c ) ) ).

    LOOP AT gt_data_c INTO gs_data_c WHERE ser_no = <fs_data>-ser_no.
      lv_index1 = sy-tabix.
      IF sy-tabix = lv_count.
        PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
        PERFORM bdc_field       USING 'BDC_CURSOR'
                                      'BSEG-SGTXT'.
        PERFORM bdc_field       USING 'BDC_OKCODE'
                                      '=AB'.
        PERFORM bdc_field       USING 'BSEG-WRBTR'
                                      gs_data_c-amount."'1000'.
        PERFORM bdc_field       USING 'BSEG-MWSKZ'
                                      gs_data_c-tax_code."'O1'.
        PERFORM bdc_field       USING 'BSEG-BUPLA'
                                      gs_data_c-bus_place."'MAH'.
        PERFORM bdc_field       USING 'BSEG-ZUONR'
                                      gs_data_c-assignment."'asadasdgaf'.
        PERFORM bdc_field       USING 'BSEG-SGTXT'
                                      gs_data_c-text2."'test2'.
        PERFORM bdc_field       USING 'DKACB-FMORE'
                                      'X'.
        PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
        PERFORM bdc_field       USING 'BDC_CURSOR'
                                      'COBL-KOSTL'.
        PERFORM bdc_field       USING 'BDC_OKCODE'
                                      '=ENTE'.
        PERFORM bdc_field       USING 'COBL-GSBER'
                                      gs_data_c-bus_area."'mum'.
        PERFORM bdc_field       USING 'COBL-KOSTL'
                                      gs_data_c-cost_center."'56c'.
      ELSE.
        PERFORM bdc_dynpro      USING 'SAPMF05A' '0300'.
        PERFORM bdc_field       USING 'BDC_CURSOR'
                                      'BSEG-SGTXT'.
        PERFORM bdc_field       USING 'BDC_OKCODE'
                                      '=AB'.
        PERFORM bdc_field       USING 'BSEG-WRBTR'
                                      gs_data_c-amount."'1000'.
        PERFORM bdc_field       USING 'BSEG-MWSKZ'
                                      gs_data_c-tax_code."'O1'.
        PERFORM bdc_field       USING 'BSEG-BUPLA'
                                      gs_data_c-bus_place."'MAH'.
        PERFORM bdc_field       USING 'BSEG-ZUONR'
                                      gs_data_c-assignment."'asadasdgaf'.
        PERFORM bdc_field       USING 'BSEG-SGTXT'
                                      gs_data_c-text2."'test2'.
        PERFORM bdc_field       USING 'DKACB-FMORE'
                                      'X'.
        lv_index1 = lv_index1 + 1.
        READ TABLE gt_data_c INTO DATA(ls_data_c) INDEX lv_index1.
        IF sy-subrc = 0.
          IF ls_data_c-ser_no = <fs_data>-ser_no.
            PERFORM bdc_field       USING 'RF05A-NEWBS'
                                      ls_data_c-post_key."'40'.
            PERFORM bdc_field       USING 'RF05A-NEWKO'
                                          ls_data_c-gl_code."'4456'.
          ENDIF.
        ENDIF.
        PERFORM bdc_dynpro      USING 'SAPLKACB' '0002'.
        PERFORM bdc_field       USING 'BDC_CURSOR'
                                      'COBL-KOSTL'.
        PERFORM bdc_field       USING 'BDC_OKCODE'
                                      '=ENTE'.
        PERFORM bdc_field       USING 'COBL-GSBER'
                                      gs_data_c-bus_area."'mum'.
        PERFORM bdc_field       USING 'COBL-KOSTL'
                                      gs_data_c-cost_center."'56c'.
      ENDIF.
    ENDLOOP.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0700'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'RF05A-NEWBS'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=BS'.
    PERFORM bdc_field       USING 'BKPF-XBLNR'
                                  <fs_data>-ref."'1133'.
    PERFORM bdc_field       USING 'BKPF-BKTXT'
                                  <fs_data>-text."'test'.
    PERFORM bdc_dynpro      USING 'SAPMF05A' '0700'.
    PERFORM bdc_field       USING 'BDC_CURSOR'
                                  'RF05A-NEWBS'.
    PERFORM bdc_field       USING 'BDC_OKCODE'
                                  '=BU'.
*    PERFORM bdc_field       USING 'BKPF-XBLNR'
*                                  '1846'.
*    PERFORM bdc_transaction USING 'FB01'.
    CALL TRANSACTION 'FB01'  USING gt_bdcdata MODE lv_mode UPDATE lv_update MESSAGES INTO gt_message.

    CLEAR: gt_bdcdata,gt_bdcdata[].

    SORT gt_message BY msgtyp dynumb.
    DELETE gt_message WHERE msgtyp NE 'S'.
    DELETE gt_message WHERE dynumb NE 700.

    ASSIGN gt_message[ msgtyp = 'S' msgnr = '312' ] TO FIELD-SYMBOL(<fs_message_bdc>).
    IF sy-subrc = 0.
      gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                                  inv_date = inv_date
                                                  post_date = post_date
                                                  doc_type = doc_type
                                                  ref = ref
                                                  post_key = post_key
                                                  vend_code = vend_code
                                                  bill_amt = bill_amt
                                                  cal_tax = cal_tax
                                                  bus_place = bus_place
                                                  sec_code = sec_code
                                                  text = text
                                                  gl_code = gl_code
                                                  pay_terms = pay_terms
                                                  disc_base = disc_base
                                                  with_tax_code = with_tax_code
                                                  with_tax_base_value = with_tax_base_value
                                                  amount = amount
                                                  tax_code = tax_code
                                                  bus_area = bus_area
                                                  bus_place2 = bus_place2
                                                  cost_center = cost_center
                                                  qty = qty
                                                  uom = uom
                                                  hsn = hsn
                                                  assignment = assignment
                                                  text2 = text2 ).

      gs_msg-icon = cs_5b.
*      IF p_test IS INITIAL.
      gs_msg-doc_no = <fs_message_bdc>-msgv1.
*      ENDIF.
*      IF p_test IS NOT INITIAL.
*        gs_msg-msg = text-007.
*      ELSE.
      IF gs_msg-doc_no IS NOT INITIAL.
        gs_msg-msg = text-008.
      ELSE.
        gs_msg-msg = text-043.
      ENDIF.
*      ENDIF.
      gs_msg-msg_typ =  'S'.
      APPEND gs_msg TO gt_msg.
      CLEAR: gs_msg.

    ELSE.
      gs_msg = CORRESPONDING #( <fs_data> MAPPING ser_no = ser_no
                                                inv_date = inv_date
                                                post_date = post_date
                                                doc_type = doc_type
                                                ref = ref
                                                post_key = post_key
                                                vend_code = vend_code
                                                bill_amt = bill_amt
                                                cal_tax = cal_tax
                                                bus_place = bus_place
                                                sec_code = sec_code
                                                text = text
                                                gl_code = gl_code
                                                pay_terms = pay_terms
                                                disc_base = disc_base
                                                with_tax_code = with_tax_code
                                                with_tax_base_value = with_tax_base_value
                                                amount = amount
                                                tax_code = tax_code
                                                bus_area = bus_area
                                                bus_place2 = bus_place2
                                                cost_center = cost_center
                                                qty = qty
                                                uom = uom
                                                hsn = hsn
                                                assignment = assignment
                                                text2 = text2 ).

      IF gt_message IS INITIAL ."AND p_test IS INITIAL.
        gs_msg-msg = text-043.
        gs_msg-icon = cs_5c.
        gs_msg-msg_typ = 'E'.
*      ELSE.
*        gs_msg-msg = text-007.
*        gs_msg-icon = cs_5b.
*        gs_msg-msg_typ = 'S'.
      ENDIF.

      APPEND gs_msg TO gt_msg.
      CLEAR: gs_msg.
    ENDIF.
    CLEAR: gt_message,gt_message[].
  ENDLOOP.
ENDFORM.

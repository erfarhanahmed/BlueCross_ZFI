*&---------------------------------------------------------------------*
*& Report ZBPYC_NEW_BP
*developed by Madhavi
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZBPYC_NEW_BP no standard page heading line-size 500.
*&---------------------------------------------------------------------*
*& Report  ZBPYC1
*& Report developed by Jyotsna for bill passing certificate
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

*report  zbpyc13 no standard page heading line-size 500.

tables : bkpf,bseg,skat,bsak,bsik,lfa1,lfbk,ekbe,qamb,qave,ekko,adr6, t003t,j_1ichidtx,
         t134g, t001w, j_1imocust, kna1, adrc, j_1imovend,
         zgst_num1, zmmfi_inv_numb, bsad, vbrk.

types : begin of itab,
          belnr type bseg-belnr,
          gjahr type bseg-gjahr,
          budat type bkpf-budat,
          bldat type bkpf-bldat,
          gross type bseg-skfbt,
          lifnr type bseg-lifnr,
          sknto type bseg-sknto,
          qbshb type bseg-qbshb,
          shkzg type bseg-shkzg,
          fdwbt type bseg-fdwbt,
        end of itab.

types : begin of itab1,
          belnr_clr type bkpf-belnr,
          gjahr_clr type bkpf-gjahr,
          belnr     type bkpf-belnr,
          gjahr     type bkpf-gjahr,
          doc_val   type p decimals 2,
          blart     type bkpf-blart,
          budat     type bkpf-bldat,
        end of itab1.

types : begin of itab11,
          lifnr     type bseg-lifnr,
          belnr_clr type bkpf-belnr,
          gjahr_clr type bkpf-gjahr,
          belnr     type bkpf-belnr,
          gjahr     type bkpf-gjahr,
          dmbtr     type p decimals 2,

        end of itab11.

types : begin of itab12,
          lifnr     type bseg-lifnr,
          belnr_clr type bkpf-belnr,
          gjahr_clr type bkpf-gjahr,
          belnr     type bkpf-belnr,
          gjahr     type bkpf-gjahr,
          dmbtr     type p,
          name1     type lfa1-name1,
          ort01     type lfa1-ort01,
          budat     type bkpf-budat,
          xblnr     type bkpf-xblnr,
          bldat     type bkpf-bldat,
          ltext     type t003t-ltext,
          qpd       type p,
          bank      type skat-txt20,
        end of itab12.

types : begin of cus1,
          lifnr     type bseg-lifnr,
          kunnr     type lfa1-lifnr,
          belnr_clr type bkpf-belnr,
          gjahr_clr type bkpf-gjahr,
          belnr     type bkpf-belnr,
          gjahr     type bkpf-gjahr,
          dmbtr     type p,
          name1     type lfa1-name1,
          ort01     type lfa1-ort01,
          budat     type bkpf-budat,
          xblnr     type bkpf-xblnr,
          bldat     type bkpf-bldat,
          ltext     type t003t-ltext,
          qpd       type p,
          bank      type skat-txt20,
        end of cus1.

types : begin of cus3,
          lifnr     type bseg-lifnr,
          kunnr     type lfa1-lifnr,
          belnr_clr type bkpf-belnr,
          gjahr_clr type bkpf-gjahr,
          belnr     type bkpf-belnr,
          gjahr     type bkpf-gjahr,
          dmbtr     type p,
          name1     type lfa1-name1,
          ort01     type lfa1-ort01,
          budat     type bkpf-budat,
          xblnr     type bkpf-xblnr,
          bldat     type bkpf-bldat,
          ltext     type t003t-ltext,
          qpd       type p,
          bank      type skat-txt20,
          vbeln     type bseg-vbeln,
          fkdat     type vbrk-fkdat,
        end of cus3.


types : begin of itab2,
          belnr     type bseg-belnr,
          gjahr     type bseg-gjahr,
          belnr_clr type bse_clr-belnr_clr,
          gjahr_clr type bse_clr-gjahr_clr,
          net       type bse_clr-dmbtr,
          lifnr     type bseg-lifnr,
        end of itab2.

types : begin of itas1,
          lifnr        type bseg-lifnr,
          belnr_clr    type bse_clr-belnr_clr,
          gjahr_clr(4) type c,
          belnr        type bseg-belnr,
          gjahr        type bseg-gjahr,
          net          type bse_clr-dmbtr,
          dmbtr        type p decimals 2,
          doc_val      type p decimals 2,
        end of itas1.

types : begin of itab3,
          lifnr     type bseg-lifnr,
          belnr_clr type bse_clr-belnr_clr,
          gjahr_clr type bse_clr-gjahr_clr,
          belnr     type bseg-belnr,
          gjahr     type bseg-gjahr,

          net       type bse_clr-dmbtr,

          gross     type bseg-dmbtr,
          sknto     type bseg-sknto,
          qbshb     type bseg-qbshb,
          budat1    type bkpf-budat,
          budat     type bkpf-budat,
          xblnr     type bkpf-xblnr,
          txt20     type skat-txt20,
          smtp_addr type adr6-smtp_addr,
          fdwbt     type bseg-fdwbt,
*  net TYPE bseg-dmbtr,
        end of itab3.

types : begin of itab4,
*  belnr type bseg-belnr,
*  gjahr type bseg-gjahr,
*  belnr_clr type bse_clr-belnr,
*  gjahr_clr type bse_clr-gjahr,
*  ebeln type ekbe-ebeln,
*  ebelp type ekbe-ebelp,
          lifnr     type bseg-lifnr,
          belnr_clr type bse_clr-belnr,
        end of itab4.


types : begin of itab5,
          belnr     type bseg-belnr,
          gjahr     type bseg-gjahr,
          belnr_clr type bse_clr-belnr,
          gjahr_clr type bse_clr-gjahr,
          ebeln     type ekbe-ebeln,
          ebelp     type ekbe-ebelp,
          cpudt     type ekbe-cpudt,
          belnr1    type ekbe-belnr,
          lfpos     type ekbe-lfpos,
          lfbnr     type ekbe-lfbnr,
          lfgja     type ekbe-lfgja,
        end of itab5.


types : begin of itab6,
          belnr      type bseg-belnr,
          gjahr      type bseg-gjahr,
          belnr_clr  type bse_clr-belnr,
          gjahr_clr  type bse_clr-gjahr,
          ebeln      type ekbe-ebeln,
          ebelp      type ekbe-ebelp,
          cpudt      type ekbe-cpudt,
          belnr1     type ekbe-belnr,
          lfpos      type ekbe-lfpos,
          lfbnr      type ekbe-lfbnr,
          lfgja      type ekbe-lfgja,
          prueflos   type qamb-prueflos,
          status(18) type c,
        end of itab6.

types : begin of itmail1 ,
          lifnr     type lfa1-lifnr,
          smtp_addr type adr6-smtp_addr,
        end of itmail1.

types : begin of tds1,
          belnr type bseg-belnr,
          gjahr type bseg-gjahr,
          tds   type bseg-dmbtr,
        end of tds1.

types : begin of ded1,
          belnr type bseg-belnr,
          gjahr type bseg-gjahr,
          tds   type p,
          esic  type p,
          wg    type p,
          othr  type p,
        end of ded1.

types : begin of itac1,
          belnr type bseg-belnr,
          gjahr type bseg-gjahr,
          dmbtr type bseg-dmbtr,
        end of itac1.

types : begin of itap1,
          lifnr type lfa1-lifnr,
        end of itap1.

types : begin of itap2,
          lifnr     type lfa1-lifnr,
          smtp_addr type adr6-smtp_addr,
        end of itap2.

types : begin of dis1,
          lifnr type bsak-lifnr,
          belnr type bsak-belnr,
          gjahr type bsak-gjahr,
          sknto type bsak-sknto,
        end of dis1.

types : begin of tax1,
          belnr    type bkpf-belnr,
          gjahr    type bkpf-gjahr,
          txgrp    type bset-txgrp,
          hwste    type bset-hwste,
          hwbas    type bset-hwbas,
          rate(10) type c,
*     KTOSL(3) TYPE C,
*     MWSKZ TYPE BSET-MWSKZ,
          sgst     type bset-hwste,
          cgst     type bset-hwste,
          igst     type bset-hwste,
          ugst     type bset-hwste,
          othr     type bset-hwste,
*     MWSKZ TYPE BSET-MWSKZ,
        end of tax1.

types : begin of doc1,
          belnr_clr type bseg-belnr,
          gjahr     type bseg-gjahr,
        end of doc1.

data : it_tab   type table of itab,
       wa_tab   type itab,
       it_tab1  type table of itab1,
       wa_tab1  type itab1,
       it_tab11 type table of itab11,
       wa_tab11 type itab11,
       it_tab12 type table of itab12,
       wa_tab12 type itab12,
       it_cus1  type table of cus1,
       wa_cus1  type cus1,
       it_cus2  type table of cus1,
       wa_cus2  type cus1,
       it_cus3  type table of cus3,
       wa_cus3  type cus3,
       it_tab2  type table of itab2,
       wa_tab2  type itab2,
       it_tab3  type table of itab3,
       wa_tab3  type itab3,
       it_tab4  type table of itab4,
       wa_tab4  type itab4,
       it_tab5  type table of itab5,
       wa_tab5  type itab5,
       it_tab6  type table of itab6,
       wa_tab6  type itab6,
       it_mail1 type table of itmail1,
       wa_mail1 type itmail1,
       it_tds1  type table of tds1,
       wa_tds1  type tds1,
       it_ded1  type table of ded1,
       wa_ded1  type ded1,
       it_tap1  type table of itap1,
       wa_tap1  type itap1,
       it_tap3  type table of itap1,
       wa_tap3  type itap1,
       it_tap2  type table of itap2,
       wa_tap2  type itap2,

       it_tas1  type table of itas1,
       wa_tas1  type itas1,
       it_tac1  type table of itac1,
       wa_tac1  type itac1,
       it_tad1  type table of itac1,
       wa_tad1  type itac1,
       it_tag1  type table of itac1,
       wa_tag1  type itac1,
       it_taq1  type table of itac1,
       wa_taq1  type itac1,
       it_dis1  type table of dis1,
       wa_dis1  type dis1,
       it_tax1  type table of tax1,
       wa_tax1  type tax1,
       it_doc1  type table of doc1,
       wa_doc1  type doc1.



data : it_bkpf          type table of bkpf,
       wa_bkpf          type bkpf,
       it_bsak          type table of bsak,
       wa_bsak          type bsak,
       it_bseg          type table of bseg,
       wa_bseg          type bseg,
       it_bseg_adv      type table of bseg,
       wa_bseg_adv      type bseg,
       it_bseg1         type table of bseg,
       wa_bseg1         type bseg,
       it_bseg2         type table of bseg,
       wa_bseg2         type bseg,
       it_bse_clr       type table of bse_clr,
       wa_bse_clr       type bse_clr,
       it_ekbe          type table of ekbe,
       wa_ekbe          type ekbe,
       it_lfa1          type table of lfa1,
       wa_lfa1          type lfa1,
       it_adr6          type table of adr6,
       wa_adr6          type adr6,
       it_bsegtds       type table of bseg,
       wa_bsegtds       type bseg,
       it_bseg3         type table of bseg,
       wa_bseg3         type bseg,
       it_bseg4         type table of bseg,
       wa_bseg4         type bseg,
       it_bsak1         type table of bsak,
       wa_bsak1         type bsak,
       it_zrcm_data_det type table of zrcm_data_det,
       wa_zrcm_data_det type zrcm_data_det,
       it_zgst_num1     type table of zgst_num1,
       wa_zgst_num1     type zgst_num1,
       it_bsad          type table of bsad,
       wa_bsad          type bsad.


data : hsndesc type j_1ichidtx-j_1icht1,
       rt      type PRCD_elements-kbetr,
       tot     type p decimals 2.

data : year1(4)  type c,
       year2(4)  type c,
       addr(100) type c.

data  : it_words like spell occurs 1 with header line.
data : count         type i,
       value(255)    type c,
       d_words2(100) type  c,
       d_words3(100) type  c,
       count1        type i,
       net           type p decimals 2,
       net1          like pc207-betrg,
       n_net         type p decimals 2,
       qpd           type p decimals 2,
       a1            type i,
       words(200)    type c.

data : gross    type p,
       invval   type p,
       tds      type p,
       esic     type p,
*       WG TYPE P DECIMALS 2,
       othr     type p,
       othr_ded type p decimals 2,
       wg       type p,
       bank     type skat-txt20,
       bupla    type bseg-bupla,
       gsber    type bseg-gsber,
       comm     type j_1imocust-j_1iexco,
       div      type j_1imocust-j_1iexdi,
       range    type j_1imocust-j_1iexrg,
       gstn1    type kna1-stcd3,
       regio    type kna1-regio,

       comm1    type j_1imocust-j_1iexco,
       div1     type j_1imocust-j_1iexdi,
       range1   type j_1imocust-j_1iexrg,
       gstn2    type kna1-stcd3,
       regio1   type kna1-regio,
       no1      type zgst_num1-vbeln.

data : page1 type i value 1,
       page2 type i,
       page3 type i.

data :  w_prueflos(12) type c,
        w_status(12)   type c,
        w_text40       type t059u-text40.

data :  options        type itcpo,
        l_otf_data     like itcoo occurs 10,
        l_asc_data     like tline occurs 10,
        l_docs         like docs  occurs 10,
        l_pdf_data     like solisti1 occurs 10,
        l_pdf_data1    like solisti1 occurs 10,
        l_bin_filesize type i.

*data : tds TYPE p DECIMALS 2.

data :  result      like  itcpp.
data: w_text(150) type c.

data righe_attachment type i.
data righe_testo type i.
data tab_lines type i.
data  begin of objpack occurs 0 .
        include structure  sopcklsti1.
data end of objpack.

data begin of objtxt occurs 0.
        include structure solisti1.
data end of objtxt.

data: docdata like solisti1  occurs  10,
      objhead like solisti1  occurs  1,
      objbin1 like solisti1  occurs 10,
      objbin  like solisti1  occurs 10.
data: listobject like abaplist  occurs  1 .
data: doc_chng like sodocchgi1.
data reclist    like somlreci1  occurs  1 with header line.
data mcount type i.
data : v_werks type werks_d.
data : v_text(70) type c.
data: ltx like t247-ltx.

data : usrid_long like pa0105-usrid_long.
data : w_usrid_long type pa0105-usrid_long.

data : cpernr(40) type  c.
data : cwerks(40) type  c.
data : cadrnr(40) type  c.
data : cname1(40) type  c.
data : cstreet(40)  type  c.
data : cstr_suppl3(40)  type  c.
data : cstr_suppl1(40)  type  c.
data : ccity1(40)  type  c.
data : cpost_code1(40)  type  c.
data : post(40) type c.

data : name1 TYPE lfa1-name1.


constants : c_x       type c value 'X', "X
            c_locl(4) type c value 'LOCL', "Local Printer
            c_otf     type sx_format value 'OTF', "OTF
            c_pdf     type sx_format value 'PDF', "PDF
            c_printer type sx_devtype value 'PRINTER', "PRINTER
            c_bin     type char10 value 'BIN', "BIN
            c_name    type string value 'C:\COA.PDF'. "Downloading
"File Name
*c_form(11) TYPE c VALUE 'ZZZ_JAYTEST'. "Form Name
data c_name1 type string.
data : p_file like rlgrap-filename.
data : wa_d1(10) type c.
data : wa_d2(10) type c.

data :num       type i,
      vbeln(10) type n,
      finv(10)  type n.
data : zgst_num1_wa type zgst_num1.

selection-screen begin of block merkmale with frame title text-001.
select-options : doc_no for bkpf-belnr obligatory.
select-options : s_date for bkpf-bldat.
select-options : party for bseg-lifnr .
parameters : year like bkpf-gjahr obligatory.

parameters : r3 radiobutton group r1.
parameters : r1 radiobutton group r1.
parameters : r2 radiobutton group r1.
*select-options : doc_no1 for bkpf-belnr obligatory .
*parameters : party1 like bseg-lifnr obligatory.
*select-OPTIONS : party1 FOR bseg-lifnr.

select-options : area for bseg-gsber no-display.
selection-screen end of block merkmale.


at selection-screen output.
*  LOOP AT SCREEN.
*    IF screen-name = 'doc_no-LOW'.
*      screen-input = '0'.
*      MODIFY SCREEN.
*    ENDIF.
*    IF screen-name = 'doc_no-HIGH'.
*      screen-input = '0'.
*      MODIFY SCREEN.
*    ENDIF.
*  ENDLOOP.

*  IF r2 EQ 'X'.
*    LOOP AT SCREEN.
*      IF screen-name = 'doc_no-LOW'.
*        screen-input = '1'.
*        MODIFY SCREEN.
*      ENDIF.
*      IF screen-name = 'doc_no-HIGH'.
*        screen-input = '1'.
*        MODIFY SCREEN.
*      ENDIF.
*    ENDLOOP.
*  ENDIF.


start-of-selection.



*  IF r1 EQ 'X'.
*    PERFORM party.
*  ELSE.
*    PERFORM partymail.
*  ENDIF.


*&---------------------------------------------------------------------*
*&      Form  PARTY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*

  select * from bkpf into table it_bkpf where bukrs eq '1000' and belnr in doc_no and bldat in s_date and gjahr eq year
    and tcode in  ('FBZ2','FB05','FBZ4','F110') and xreversal eq ' '.  "Added by VSE 9-2025
*    and tcode eq 'FBZ2'.
  if sy-subrc ne 0.
    exit.
  endif.

  loop at it_bkpf into wa_bkpf.
*    write : / wa_bkpf-belnr,wa_bkpf-blart.
    wa_tab1-belnr = wa_bkpf-belnr.
    wa_tab1-blart = wa_bkpf-blart.
    wa_tab1-gjahr = wa_bkpf-gjahr.
    wa_tab1-budat = wa_bkpf-budat.
*    wa_tab1-bldat = wa_bkpf-bldat.
    collect wa_tab1 into it_tab1.
    clear wa_tab1.
  endloop.

  sort it_tab1 by budat belnr.

  delete adjacent duplicates from it_tab1 comparing all fields.

  select * from bse_clr into table it_bse_clr for all entries in it_tab1 where belnr_clr eq it_tab1-belnr
     and gjahr_clr = it_tab1-gjahr.
  if sy-subrc eq 0.
    select * from bseg into table it_bseg for all entries in it_bse_clr where bukrs eq '1000' and belnr eq it_bse_clr-belnr
      and gjahr eq it_bse_clr-gjahr.
*       and lifnr in party.
    if sy-subrc ne 0.
*      EXIT.
    endif.
  else.
    select * from bseg into table it_bseg_adv for all entries in it_tab1 where bukrs eq '1000' and belnr eq it_tab1-belnr and gjahr eq it_tab1-gjahr
      and koart eq 'K' and umskz in ('X','Y').
  endif.

  sort it_bse_clr by belnr_clr belnr.

  loop at it_bse_clr into wa_bse_clr.
    if wa_bse_clr-shkzg eq 'S'.
      wa_bse_clr-dmbtr = wa_bse_clr-dmbtr * ( - 1 ).
    endif.
*    WRITE : / '***',WA_BSE_CLR-BELNR_CLR,WA_BSE_CLR-GJAHR_CLR,WA_BSE_CLR-BELNR,WA_BSE_CLR-GJAHR,WA_BSE_CLR-DMBTR.
    select single * from bseg where bukrs eq '1000' and belnr eq wa_bse_clr-belnr and gjahr eq wa_bse_clr-gjahr and lifnr ne '          '
      and buzei eq wa_bse_clr-buzei.
    if sy-subrc eq 0.
*      WRITE : BSEG-LIFNR.
      wa_tab11-belnr_clr = wa_bse_clr-belnr_clr.
      wa_tab11-gjahr_clr = wa_bse_clr-gjahr_clr.
      wa_tab11-belnr = wa_bse_clr-belnr.
      wa_tab11-gjahr = wa_bse_clr-gjahr.
      wa_tab11-dmbtr = wa_bse_clr-dmbtr.
      wa_tab11-lifnr = bseg-lifnr.
      collect wa_tab11 into it_tab11.
      clear wa_tab11.
    endif.
  endloop.
****************SPECIAL GL ***************

  sort it_bseg_adv by belnr gjahr.
  loop at it_bseg_adv into wa_bseg_adv.
    if wa_bseg_adv-shkzg eq 'H'.
      wa_bseg_adv-dmbtr = wa_bseg_adv-dmbtr * ( - 1 ).
    endif.
    wa_tab11-belnr_clr = wa_bseg_adv-belnr.
    wa_tab11-gjahr_clr = wa_bseg_adv-gjahr.
*    WA_TAB11-BELNR = WA_BSE_CLR-BELNR.
*    WA_TAB11-GJAHR = WA_BSE_CLR-GJAHR.
    wa_tab11-dmbtr = wa_bseg_adv-dmbtr.
    wa_tab11-lifnr = wa_bseg_adv-lifnr.
    collect wa_tab11 into it_tab11.
    clear wa_tab11.
  endloop.
*********************************************************************
*  SORT IT_TAB11 BY LIFNR BELNR_CLR GJAHR_CLR BELNR GJAHR.
*  LOOP AT IT_TAB11 INTO WA_TAB11.
*    ON CHANGE OF WA_TAB11-LIFNR.
*      WRITE : / WA_TAB11-LIFNR.
*      net = 0.
*    ENDON.
*    WRITE : / WA_TAB11-LIFNR,WA_TAB11-BELNR_CLR,WA_TAB11-GJAHR_CLR,WA_TAB11-BELNR,WA_TAB11-GJAHR,WA_TAB11-DMBTR.
*    net = net + WA_TAB11-DMBTR.
*    AT END OF BELNR_CLR.
*      WRITE : / WA_TAB11-BELNR_CLR,WA_TAB11-GJAHR_CLR,net.
*      READ TABLE it_bse_clr INTO wa_bse_clr with KEY belnr_clr = wa_tab11-belnr_clr.
*      if sy-subrc eq 0.
*        WRITE : wa_bse_clr-gjahr.
*      ENDIF.
*      net = 0.
*    ENDAT.
*  ENDLOOP.

******** QPD**********
  if it_bse_clr is not initial.
    select * from bseg into table it_bseg1 for all entries in it_bse_clr where bukrs eq '1000' and belnr eq it_bse_clr-belnr_clr
    and gjahr eq it_bse_clr-gjahr_clr.
  endif.
  loop at it_bseg1 into wa_bseg1.
    if wa_bseg1-hkont eq '0000030550' or wa_bseg1-hkont eq '0000044430'.
      if wa_bseg1-shkzg eq 'H'.
        wa_bseg1-dmbtr = wa_bseg1-dmbtr * ( - 1 ).
      endif.
      wa_taq1-belnr = wa_bseg1-belnr.
      wa_taq1-gjahr = wa_bseg1-gjahr.
      wa_taq1-dmbtr = wa_bseg1-dmbtr.
      collect wa_taq1 into it_taq1.
      clear wa_taq1.
    endif.
  endloop.

  select * from bseg into table it_bseg2 for all entries in it_tab1 where bukrs eq '1000' and belnr eq it_tab1-belnr
    and gjahr eq it_tab1-gjahr and koart eq 'K'.
  if sy-subrc ne 0.
    exit.
  endif.
******************** GROSS VALUE**************
  loop at it_bseg into wa_bseg where shkzg eq 'H' and hkont ne '0000015780'.
*    WRITE : / wa_bseg-belnr,wa_bseg-belnr,wa_bseg-hkont,wa_bseg-dmbtr,wa_bseg-shkzg.
    wa_tac1-belnr = wa_bseg-belnr.
    wa_tac1-gjahr = wa_bseg-gjahr.
    wa_tac1-dmbtr = wa_bseg-dmbtr.
    collect wa_tac1 into it_tac1.
    clear wa_tac1.
  endloop.
  sort it_tac1 by belnr gjahr.
********************* TDS VALUE******************
  loop at it_bseg into wa_bseg.
    if wa_bseg-shkzg eq 'H'.
      wa_bseg-dmbtr = wa_bseg-dmbtr * ( - 1 ).
    endif.
    if wa_bseg-hkont eq '0000015500' or wa_bseg-hkont eq '0000015510' or wa_bseg-hkont eq '0000015520' or wa_bseg-hkont eq '0000015530' or wa_bseg-hkont eq '0000015540'
      or wa_bseg-hkont eq '0000015550' or wa_bseg-hkont eq '0000015560' or wa_bseg-hkont eq '0000015570' or wa_bseg-hkont eq '0000015580' or wa_bseg-hkont eq '0000015590'
      or wa_bseg-hkont eq  '0000015600' or wa_bseg-hkont eq '0000015610'.

      wa_tad1-belnr = wa_bseg-belnr.
      wa_tad1-gjahr = wa_bseg-gjahr.
      wa_tad1-dmbtr = wa_bseg-dmbtr.
      collect wa_tad1 into it_tad1.
      clear wa_tad1.
    endif.
**********************wg***************
    if wa_bseg-hkont eq '0000015330'.
      wa_tag1-belnr = wa_bseg-belnr.
      wa_tag1-gjahr = wa_bseg-gjahr.
      wa_tag1-dmbtr = wa_bseg-dmbtr.
      collect wa_tag1 into it_tag1.
      clear wa_tag1.
    endif.
  endloop.

  sort it_tad1 by belnr gjahr.
  sort it_tag1 by belnr gjahr.


********************* ******************


  loop at it_bse_clr into wa_bse_clr.
*    WRITE : / wa_bse_clr-belnr_clr,wa_bse_clr-belnr.
    wa_tab2-belnr_clr = wa_bse_clr-belnr_clr.
    wa_tab2-gjahr_clr = wa_bse_clr-gjahr_clr.
    wa_tab2-belnr = wa_bse_clr-belnr.
    wa_tab2-gjahr = wa_bse_clr-gjahr.
    if wa_bse_clr-shkzg eq 'H'.
      wa_bse_clr-dmbtr = wa_bse_clr-dmbtr * ( - 1 ).
    endif.
    wa_tab2-net = wa_bse_clr-dmbtr.
    collect wa_tab2 into it_tab2.
    clear wa_tab2.
  endloop.

  sort it_tab2 by belnr_clr belnr.
  loop at it_tab2 into wa_tab2.
*    write : / '**',wa_tab2-belnr_clr,wa_tab2-gjahr_clr,wa_tab2-belnr,wa_tab2-gjahr,wa_tab2-lifnr,wa_tab2-net.
    read table it_bseg2 into wa_bseg2 with key belnr = wa_tab2-belnr_clr gjahr = wa_tab2-gjahr_clr.
    if sy-subrc eq 0.
*      WRITE : wa_bseg2-lifnr,wa_bseg2-dmbtr.
      wa_tas1-belnr_clr = wa_tab2-belnr_clr.
      wa_tas1-gjahr_clr = wa_tab2-gjahr_clr.
      wa_tas1-belnr = wa_tab2-belnr.
      wa_tas1-gjahr = wa_tab2-gjahr.
      wa_tas1-doc_val = wa_tab2-net.
      wa_tas1-lifnr = wa_bseg2-lifnr.
      wa_tas1-dmbtr = wa_bseg2-dmbtr.
      collect wa_tas1 into it_tas1.
      clear wa_tas1.
    endif.
  endloop.

********  DISPLAY ***************
  if it_tab11 is not initial.
    select * from bseg into table it_bseg3 for all entries in it_tab11 where bukrs eq '1000' and belnr = it_tab11-belnr and gjahr eq it_tab11-gjahr
      and qsskz ne '  '.
  endif.

  loop at it_bseg3 into wa_bseg3 where qsskz ne 'XX'.
    if wa_bseg3-shkzg eq 'S'.
      wa_bseg3-dmbtr = wa_bseg3-dmbtr * ( - 1 ).
    endif.
    wa_ded1-belnr = wa_bseg3-belnr.
    wa_ded1-gjahr = wa_bseg3-gjahr.
    if wa_bseg3-hkont eq '0000015610'.
      wa_ded1-esic = wa_bseg3-dmbtr.
    elseif wa_bseg3-hkont eq '0000015330'.
      wa_ded1-wg = wa_bseg3-dmbtr.
    elseif wa_bseg3-hkont eq '0000015500' or wa_bseg3-hkont eq '0000015510' or  wa_bseg3-hkont eq '0000015520' or wa_bseg3-hkont eq '0000015530' or
      wa_bseg3-hkont eq '0000015540' or wa_bseg3-hkont eq '0000015550' or wa_bseg3-hkont eq '0000015560' or wa_bseg3-hkont eq '0000015570' or
      wa_bseg3-hkont eq '0000015580' or wa_bseg3-hkont eq '0000015590' or wa_bseg3-hkont eq '0000015600'
      OR wa_bseg3-hkont eq '0000015630'.   "9.7.21
      wa_ded1-tds = wa_bseg3-dmbtr.
    else.
      wa_ded1-othr = wa_bseg3-dmbtr.
    endif.
    collect wa_ded1 into it_ded1.
    clear wa_ded1.
  endloop.

  sort it_tab11 by lifnr belnr_clr gjahr_clr belnr gjahr.
  loop at it_tab11 into wa_tab11 where lifnr in party.
    clear : year1,net1,year2, adrc.

    wa_tab12-belnr_clr = wa_tab11-belnr_clr.
    wa_tab12-gjahr_clr = wa_tab11-gjahr_clr.
    wa_tab12-belnr = wa_tab11-belnr.
    wa_tab12-gjahr = wa_tab11-gjahr.
    wa_tab12-dmbtr = wa_tab11-dmbtr.
    select single * from  lfa1 where lifnr eq wa_tab11-lifnr.
    if sy-subrc eq 0.
      wa_tab12-name1 = lfa1-name1.
      wa_tab12-ort01 = lfa1-ort01.
      wa_tab12-lifnr = wa_tab11-lifnr.
*      SELECT SINGLE * FROM ADRC WHERE ADDRNUMBER EQ LFA1-ADRNR.
*        IF SY-SUBRC EQ 0.
*          IF ADRC-NAME2 NE SPACE.
*          CONCATENATE ADRC-NAME2 ADRC-NAME3 ADRC-NAME4 INTO ADDR SEPARATED BY SPACE.
*          ELSE.
*          CONCATENATE ADRC-STREET ADRC-STR_SUPPL1 ADRC-STR_SUPPL2 INTO ADDR SEPARATED BY SPACE.
*          endif.
*        ENDIF.
*        WA_TAB12-ADDR = ADDR.
    endif.
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_tab11-belnr_clr and gjahr eq wa_tab11-gjahr_clr.
    if sy-subrc eq 0.
      wa_tab12-budat = bkpf-budat.
    endif.
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_tab11-belnr and gjahr eq wa_tab11-gjahr.
    if sy-subrc eq 0.
      wa_tab12-xblnr = bkpf-xblnr.
      wa_tab12-bldat = bkpf-bldat.
    endif.
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_tab11-belnr and gjahr eq wa_tab11-gjahr.
    if sy-subrc eq 0.
      select single * from t003t where spras eq 'EN' and blart eq bkpf-blart.
      if sy-subrc eq 0.
        wa_tab12-ltext =  t003t-ltext.
      endif.
    endif.
    read table it_taq1 into wa_taq1 with key belnr = wa_tab11-belnr_clr gjahr = wa_tab11-gjahr_clr.
    if sy-subrc eq 0.
      wa_tab12-qpd = wa_taq1-dmbtr.
    endif.

    select single * from bseg where bukrs eq '1000' and belnr = wa_tab11-belnr_clr and gjahr = wa_tab11-gjahr_clr and KOART eq 'S'.  " and fdlev = 'F0'.  "Change by VSE 09-2025 Shrikanth Domal
    if sy-subrc eq 0.
      select single * from skat where spras eq 'EN' and ktopl eq '1000' and saknr eq bseg-hkont.
      if sy-subrc eq 0.
        wa_tab12-bank = skat-txt20.
      endif.
    endif.
    collect wa_tab12 into it_tab12.
    clear wa_tab12.
  endloop.

  if it_tab12 is not initial.
    select * from bsak into table it_bsak1 for all entries in it_tab12 where bukrs eq '1000' and lifnr eq it_tab12-lifnr and
      belnr eq it_tab12-belnr_clr and gjahr eq it_tab12-gjahr_clr.
  endif.

  loop at it_bsak1 into wa_bsak1.
    wa_dis1-lifnr = wa_bsak1-lifnr.
    wa_dis1-belnr = wa_bsak1-belnr.
    wa_dis1-gjahr = wa_bsak1-gjahr.
    wa_dis1-sknto = wa_bsak1-sknto.
    collect wa_dis1 into it_dis1.
    clear wa_dis1.
  endloop.
  sort it_dis1 by lifnr belnr.

  sort it_tab12 by lifnr belnr_clr.
  if it_tab12 is not initial.
    loop at it_tab12 into wa_tab12.
      select single * from lfa1 where lifnr eq wa_tab12-lifnr.
      if sy-subrc eq 0.
        if lfa1-lifnr ge '0000010000' and lfa1-lifnr le '0000019999'.
          wa_cus1-belnr_clr = wa_tab12-belnr_clr.
          wa_cus1-gjahr_clr = wa_tab12-gjahr_clr.
          wa_cus1-budat = wa_tab12-budat.
          wa_cus1-belnr = wa_tab12-belnr.
          wa_cus1-lifnr = wa_tab12-lifnr.
          wa_cus1-kunnr = lfa1-kunnr.
          collect wa_cus1 into it_cus1.
          clear wa_cus1.
        endif.
      endif.
    endloop.
  endif.

*  LOOP AT it_cus1 INTO wa_cus1.
*    WRITE : /'*', wa_cus1-belnr_clr, wa_cus1-gjahr,wa_cus1-budat, wa_cus1-belnr,wa_cus1-lifnr, wa_cus1-kunnr.
*  ENDLOOP.
  if it_cus1 is not initial.
    select * from bseg into table it_bseg4 for all entries in it_cus1 where bukrs eq '1000' and belnr eq it_cus1-belnr_clr and gjahr eq
      it_cus1-gjahr_clr and kunnr eq it_cus1-kunnr and koart eq 'D'.
  endif.

  loop at it_bseg4 into wa_bseg4.
    wa_cus2-belnr_clr = wa_bseg4-belnr.
    wa_cus2-gjahr_clr = wa_bseg4-gjahr.
    wa_cus2-kunnr = wa_bseg4-kunnr.
    wa_cus2-dmbtr = wa_bseg4-dmbtr.
    read table it_cus1 into wa_cus1 with key belnr_clr = wa_bseg4-belnr gjahr_clr = wa_bseg4-gjahr kunnr = wa_bseg4-kunnr.
    if sy-subrc eq 0.
      wa_cus2-lifnr = wa_cus1-lifnr.
    endif.

    collect wa_cus2 into it_cus2.
    clear wa_cus2.
  endloop.

  if it_cus2 is not initial.
    select * from bsad into table it_bsad for all entries in it_cus2 where bukrs eq '1000' and kunnr eq it_cus2-kunnr and augbl eq it_cus2-belnr_clr
       and vbeln ne space.
  endif.

  loop at it_bsad into wa_bsad.
    wa_cus3-kunnr = wa_bsad-kunnr.
    wa_cus3-belnr_clr = wa_bsad-augbl.
    wa_cus3-belnr = wa_bsad-belnr.
    wa_cus3-dmbtr = wa_bsad-dmbtr.
    wa_cus3-vbeln = wa_bsad-vbeln.
    select single * from vbrk where vbeln eq wa_bsad-vbeln.
    if sy-subrc eq 0.
      wa_cus3-fkdat = vbrk-fkdat.
    endif.
    read table it_cus2 into wa_cus2 with key kunnr = wa_bsad-kunnr belnr_clr = wa_bsad-augbl.
    if sy-subrc eq 0.
      wa_cus3-lifnr = wa_cus2-lifnr.
    endif.
    collect wa_cus3 into it_cus3.
    clear wa_cus3.
  endloop.

*    IF sy-subrc EQ 0.
*      wa_cus3-vbeln = bsad-vbeln.
*      SELECT SINGLE * FROM vbrk WHERE vbeln EQ bsad-vbeln.
*      IF sy-subrc EQ 0.
*        wa_cus3-fkdat = vbrk-fkdat.
*      ENDIF.
*      WRITE :


*  LOOP AT it_cus2 INTO wa_cus2.
*    WRITE : / wa_cus2-belnr_clr,wa_cus2-GJAHR_CLR,wa_cus2-KUNNR,wa_cus2-LIFNR,wa_cus2-DMBTR.
*    wa_cus3-belnr_clr = wa_cus2-belnr_clr.
*    wa_cus3-gjahr_clr = wa_cus2-gjahr_clr.
*    wa_cus3-kunnr = wa_cus2-kunnr.
*    wa_cus3-lifnr = wa_cus2-lifnr.
*    wa_cus3-dmbtr = wa_cus2-dmbtr.
*    SELECT SINGLE * FROM bsad WHERE bukrs EQ 'BCLL' AND kunnr EQ wa_cus2-kunnr AND augbl EQ wa_cus2-belnr_clr AND vbeln NE space.
*    IF sy-subrc EQ 0.
*      wa_cus3-vbeln = bsad-vbeln.
*      SELECT SINGLE * FROM vbrk WHERE vbeln EQ bsad-vbeln.
*      IF sy-subrc EQ 0.
*        wa_cus3-fkdat = vbrk-fkdat.
*      ENDIF.
*      WRITE : WA_CUS3-VBELN,WA_CUS3-FKDAT.
*    ENDIF.
*    COLLECT wa_cus3 INTO it_cus3.
*    CLEAR wa_cus3.
*  ENDLOOP.

*  LOOP AT IT_DIS1 INTO WA_DIS1.
*    WRITE : / 'LL',WA_DIS1-LIFNR,WA_DIS1-BELNR,WA_DIS1-GJAHR,WA_DIS1-SKNTO.
*  ENDLOOP.

  if r1 eq 'X'.
    perform form.
  elseif r3 eq 'X'.
    perform rcm.
  elseif r2 eq 'X'.
    perform email.
  endif.

*&---------------------------------------------------------------------*
*&      Form  FORM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form form.

  call function 'OPEN_FORM'
    exporting
      device   = 'PRINTER'
      dialog   = 'X'
*     form     = 'ZSR24_1'
      language = sy-langu
    exceptions
      canceled = 1
      device   = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
  call function 'START_FORM'
    exporting
      form        = 'ZBP'
      language    = sy-langu
    exceptions
      form        = 1
      format      = 2
      unended     = 3
      unopened    = 4
      unused      = 5
      spool_error = 6
      codepage    = 7
      others      = 8.
  if sy-subrc <> 0.
    message id sy-msgid type sy-msgty number sy-msgno
            with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  endif.


*  SORT it_tab12 BY lifnr belnr_clr.
*  IF it_tab12 IS NOT INITIAL.
*    LOOP AT it_tab12 INTO wa_tab12.
*      SELECT SINGLE * FROM lfa1 WHERE lifnr EQ wa_tab12-lifnr.
*      IF sy-subrc EQ 0.
*        WRITE : / '****',WA_TAB12-BELNR_CLR, WA_TAB12-BUDAT, WA_TAB12-BELNR, wa_tab12-LIFNR,lfa1-kunnr.
*      ENDIF.
*    ENDLOOP.
*  ENDIF.

  sort it_tab12 by lifnr belnr_clr.
  loop at it_tab12 into wa_tab12.
    clear : tds, esic, wg, othr,gross, invval.
    on change of wa_tab12-lifnr.
      page1 = 1.
      page3 = page1 + page2.
      if page2 ge 1.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT11'
            window  = 'MAIN'.
      else.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT1'
            window  = 'MAIN'.
      endif.
      net = 0.
      net1 = 0.
      page1 = page1 + 1.
      page2 = page2 + 1.
    endon.

    read table it_ded1 into wa_ded1 with key belnr = wa_tab12-belnr gjahr = wa_tab12-gjahr.
    if sy-subrc eq 0.
      tds = wa_ded1-tds.
      esic = wa_ded1-esic.
      wg = wa_ded1-wg.
      othr = wa_ded1-othr.
    endif.
    gross = wa_tab12-dmbtr + tds + esic + wg + othr.

    call function 'WRITE_FORM'
      exporting
        element = 'TEXT2'
        window  = 'MAIN'.
    net = net + wa_tab12-dmbtr.
    bank = wa_tab12-bank.

    at end of belnr_clr.

*      SELECT SINGLE * FROM lfa1 WHERE lifnr EQ wa_tab12-lifnr.
*      IF sy-subrc EQ 0.
*        WRITE : / '****',wa_tab12-belnr_clr,wa_tab12-lifnr,wa_tab12-gjahr_clr,lfa1-kunnr.
*      ENDIF.

      read table it_cus3 into wa_cus3 with key belnr_clr = wa_tab12-belnr_clr lifnr = wa_tab12-lifnr.
      if sy-subrc eq 0.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT221'
            window  = 'MAIN'.
      endif.

      loop at it_cus3 into wa_cus3 where belnr_clr = wa_tab12-belnr_clr and lifnr = wa_tab12-lifnr.
        wa_cus3-dmbtr = wa_cus3-dmbtr * ( - 1 ).
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT22'
            window  = 'MAIN'.
        invval = invval + wa_cus3-dmbtr.
      endloop.

*      read table it_taq1 into wa_taq1 with key belnr = wa_tab12-belnr_clr .
*      if sy-subrc eq 0.
*        qpd = wa_taq1-dmbtr.
*      endif.
      read table it_dis1 into wa_dis1 with key lifnr = wa_tab12-lifnr belnr = wa_tab12-belnr_clr.
      if sy-subrc eq 0.
        qpd = wa_dis1-sknto.
      endif.
      net1 = ( net + qpd ) + invval.
      read table it_bseg_adv into wa_bseg_adv with key belnr = wa_tab12-belnr_clr.
      if sy-subrc eq 0.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT3'
            window  = 'MAIN'.
      else.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT4'
            window  = 'MAIN'.
      endif.

      if qpd ne 0.

        call function 'WRITE_FORM'
          exporting
            element = 'TEXT5'
            window  = 'MAIN'.
      endif.

*      call function 'SPELL_AMOUNT'
*     exporting
*      amount          = net1
*       currency        = 'INR'
**           FILLER          = ' '
*       language        = sy-langu
*    importing
*      in_words        = it_words.
**    MOVE: IT_WORDS-WORD TO VALUE.
*      concatenate '(' 'RUPEES' it_words-word ' ONLY' ')'
*            into d_words2 separated by space.

      call function 'HR_IN_CHG_INR_WRDS'
        exporting
          amt_in_num         = net1
        importing
          amt_in_words       = words
        exceptions
          data_type_mismatch = 1
          others             = 2.
      if sy-subrc <> 0.
      endif.
      concatenate words 'ONLY' into d_words2 separated by space.

*      WRITE : / d_words2.
      call function 'WRITE_FORM'
        exporting
          element = 'TEXT6'
          window  = 'MAIN'.

      clear : bank.
      net = 0.
      net1 = 0.
    endat.
  endloop.

  call function 'END_FORM'
    exceptions
      unopened                 = 1
      bad_pageformat_for_print = 2
      spool_error              = 3
      codepage                 = 4
      others                   = 5.
  if sy-subrc <> 0.
    message id sy-msgid type sy-msgty number sy-msgno
            with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  endif.

  call function 'CLOSE_FORM'
* IMPORTING
*   RESULT                         =
*   RDI_RESULT                     =
* TABLES
*   OTFDATA                        =
    exceptions
      unopened                 = 1
      bad_pageformat_for_print = 2
      send_error               = 3
      spool_error              = 4
      codepage                 = 5
      others                   = 6.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.

endform.                    "FORM
*&---------------------------------------------------------------------*
*&      Form  EMAIL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form email.
  loop at it_tab12 into wa_tab12.
    wa_tap1-lifnr = wa_tab12-lifnr.
    collect wa_tap1 into it_tap1.
    clear wa_tap1.
  endloop.
  sort it_tap1 by lifnr.
  delete adjacent duplicates from it_tap1.
  if it_tap1 is not initial.
    select * from lfa1 into table it_lfa1 for all entries in it_tap1 where lifnr eq it_tap1-lifnr.
  endif.
  loop at it_lfa1 into wa_lfa1.
    select * from adr6 where addrnumber eq wa_lfa1-adrnr.
      if sy-subrc eq 0.
*        WRITE : / WA_LFA1-LIFNR,ADR6-SMTP_ADDR.
        wa_tap2-lifnr = wa_lfa1-lifnr.
        wa_tap2-smtp_addr = adr6-smtp_addr.
        collect wa_tap2 into it_tap2.
        clear wa_tap2.
        wa_tap3-lifnr = wa_lfa1-lifnr.
        collect wa_tap3 into it_tap3.
        clear wa_tap3.
      endif.
    endselect.
  endloop.
  sort it_tap3 by lifnr.
  delete adjacent duplicates from it_tap3 comparing lifnr.

  options-tdgetotf = 'X'.
  sort it_tab12 by lifnr belnr_clr.
  loop at it_tap3 into wa_tap3.
    call function 'OPEN_FORM'
      exporting
        device   = 'PRINTER'
        dialog   = ''
*       form     = 'ZSR24_1'
        language = sy-langu
        options  = options
      exceptions
        canceled = 1
        device   = 2.
    if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    endif.
    call function 'START_FORM'
      exporting
        form        = 'ZBP'
        language    = sy-langu
      exceptions
        form        = 1
        format      = 2
        unended     = 3
        unopened    = 4
        unused      = 5
        spool_error = 6
        codepage    = 7
        others      = 8.
    if sy-subrc <> 0.
      message id sy-msgid type sy-msgty number sy-msgno
              with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    endif.



    loop at it_tab12 into wa_tab12 where lifnr eq wa_tap3-lifnr.
      clear : tds, esic, wg, othr,gross,invval.

      on change of wa_tab12-lifnr.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT1'
            window  = 'MAIN'.
        net = 0.
        net1 = 0.
      endon.
      read table it_ded1 into wa_ded1 with key belnr = wa_tab12-belnr gjahr = wa_tab12-gjahr.
      if sy-subrc eq 0.
        tds = wa_ded1-tds.
        esic = wa_ded1-esic.
        wg = wa_ded1-wg.
        othr = wa_ded1-othr.
      endif.
      gross = wa_tab12-dmbtr + tds + esic + wg + othr.

      call function 'WRITE_FORM'
        exporting
          element = 'TEXT2'
          window  = 'MAIN'.
      net = net + wa_tab12-dmbtr.
      bank = wa_tab12-bank.
      at end of belnr_clr.

        loop at it_cus3 into wa_cus3 where belnr_clr = wa_tab12-belnr_clr and lifnr = wa_tab12-lifnr.
          wa_cus3-dmbtr = wa_cus3-dmbtr * ( - 1 ).
          call function 'WRITE_FORM'
            exporting
              element = 'TEXT22'
              window  = 'MAIN'.
          invval = invval + wa_cus3-dmbtr.
        endloop.

*        read table it_taq1 into wa_taq1 with key belnr = wa_tab12-belnr_clr .
*        if sy-subrc eq 0.
*          qpd = wa_taq1-dmbtr.
*        endif.
        read table it_dis1 into wa_dis1 with key lifnr = wa_tab12-lifnr belnr = wa_tab12-belnr_clr.
        if sy-subrc eq 0.
          qpd = wa_dis1-sknto.
        endif.

        net1 = net + qpd + invval.
        read table it_bseg_adv into wa_bseg_adv with key belnr = wa_tab12-belnr_clr.
        if sy-subrc eq 0.

          call function 'WRITE_FORM'
            exporting
              element = 'TEXT3'
              window  = 'MAIN'.
        else.
          call function 'WRITE_FORM'
            exporting
              element = 'TEXT4'
              window  = 'MAIN'.
        endif.

        if qpd ne 0.

          call function 'WRITE_FORM'
            exporting
              element = 'TEXT5'
              window  = 'MAIN'.
        endif.

*        call function 'SPELL_AMOUNT'
*       exporting
*        amount          = net1
*         currency        = 'INR'
**           FILLER          = ' '
*         language        = sy-langu
*      importing
*        in_words        = it_words.
**    MOVE: IT_WORDS-WORD TO VALUE.
*        concatenate '(' 'RUPEES' it_words-word ' ONLY' ')'
*              into d_words2 separated by space.

        call function 'HR_IN_CHG_INR_WRDS'
          exporting
            amt_in_num         = net1
          importing
            amt_in_words       = words
          exceptions
            data_type_mismatch = 1
            others             = 2.
        if sy-subrc <> 0.
        endif.
        concatenate words 'ONLY' into d_words2 separated by space.

*      WRITE : / d_words2.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT6'
            window  = 'MAIN'.

        clear : bank.
        net = 0.
        net1 = 0.
      endat.
    endloop.

    call function 'END_FORM'
      exceptions
        unopened                 = 1
        bad_pageformat_for_print = 2
        spool_error              = 3
        codepage                 = 4
        others                   = 5.
    if sy-subrc <> 0.
      message id sy-msgid type sy-msgty number sy-msgno
              with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    endif.

    call function 'CLOSE_FORM'
      importing
        result  = result
      tables
        otfdata = l_otf_data.

    call function 'CONVERT_OTF'
      exporting
        format       = 'PDF'
      importing
        bin_filesize = l_bin_filesize
      tables
        otf          = l_otf_data
        lines        = l_asc_data.

    call function 'SX_TABLE_LINE_WIDTH_CHANGE'
      exporting
        line_width_dst = '255'
      tables
        content_in     = l_asc_data
        content_out    = objbin.


*      write s_budat-high to wa_d2 dd/mm/yyyy.

    describe table objbin lines righe_attachment.
    objtxt = 'This eMail is meant for information only. Please DO NOT REPLY'.append objtxt.
    objtxt = '                                       '.append objtxt.
    objtxt = 'BLUE CROSS LABORATORIES PVT LTD.'.append objtxt.
    describe table objtxt lines righe_testo.
    doc_chng-obj_name = 'URGENT'.
    doc_chng-expiry_dat = sy-datum + 10.
    condense ltx.
    condense objtxt.

    write s_date-low to wa_d1 dd/mm/yyyy.
    write s_date-high to wa_d2 dd/mm/yyyy.

*      CONCATENATE 'SR9 for the period' ltx '-' INTO doc_chng-obj_descr SEPARATED BY space.
*********** ADD PARTY NAME IN SUBJECT**********
    clear : name1.
    select single * from lfa1 where lifnr eq wa_tap3-lifnr.
    if sy-subrc eq 0.
      name1 = lfa1-name1.
    endif.

*    CONCATENATE 'PAYMENT ADVICE' '.'  INTO doc_chng-obj_descr SEPARATED BY space.
    concatenate 'PAYMENT ADVICE:' name1  into doc_chng-obj_descr separated by space.
    doc_chng-sensitivty = 'F'.
    doc_chng-doc_size = righe_testo * 255 .

    clear objpack-transf_bin.

    objpack-head_start = 1.
    objpack-head_num = 0.
    objpack-body_start = 1.
    objpack-body_num = 4.
    objpack-doc_type = 'TXT'.
    append objpack.

    objpack-transf_bin = 'X'.
    objpack-head_start = 1.
    objpack-head_num = 0.
    objpack-body_start = 1.
    objpack-body_num = righe_attachment.
    objpack-doc_type = 'PDF'.
    objpack-obj_name = 'TEST'.
    condense ltx.

    concatenate 'PAYMENT-ADVICE' '.' into objpack-obj_descr separated by space.
    objpack-doc_size = righe_attachment * 255.
    append objpack.
    clear objpack.

    loop at it_tap2 into wa_tap2 where lifnr = wa_tap3-lifnr.
      reclist-receiver =   wa_tap2-smtp_addr.
      reclist-express = 'X'.
      reclist-rec_type = 'U'.
      reclist-notif_del = 'X'. " request delivery notification
      reclist-notif_ndel = 'X'. " request not delivered notification
      append reclist.
      clear reclist.
    endloop.
    describe table reclist lines mcount.
    if mcount > 0.
      data: sender like soextreci1-receiver.
***ADDED BY SATHISH.B
      types: begin of t_usr21,
               bname      type usr21-bname,
               persnumber type usr21-persnumber,
               addrnumber type usr21-addrnumber,
             end of t_usr21.

      types: begin of t_adr6,
               addrnumber type usr21-addrnumber,
               persnumber type usr21-persnumber,
               smtp_addr  type adr6-smtp_addr,
             end of t_adr6.

      data: it_usr21 type table of t_usr21,
            wa_usr21 type t_usr21,
            it_adr6  type table of t_adr6,
            wa_adr6  type t_adr6.
      select  bname persnumber addrnumber from usr21 into table it_usr21
          where bname = sy-uname.
      if sy-subrc = 0.
        select addrnumber persnumber smtp_addr from adr6 into table it_adr6
          for all entries in it_usr21 where addrnumber = it_usr21-addrnumber
                                      and   persnumber = it_usr21-persnumber.
      endif.
      loop at it_usr21 into wa_usr21.
        read table it_adr6 into wa_adr6 with key addrnumber = wa_usr21-addrnumber.
        if sy-subrc = 0.
          sender = wa_adr6-smtp_addr.
        endif.
      endloop.
      call function 'SO_DOCUMENT_SEND_API1'
        exporting
          document_data              = doc_chng
          put_in_outbox              = 'X'
          sender_address             = sender
          sender_address_type        = 'SMTP'
*         COMMIT_WORK                = ' '
* IMPORTING
*         SENT_TO_ALL                =
*         NEW_OBJECT_ID              =
*         SENDER_ID                  =
        tables
          packing_list               = objpack
*         OBJECT_HEADER              =
          contents_bin               = objbin
          contents_txt               = objtxt
*         CONTENTS_HEX               =
*         OBJECT_PARA                =
*         OBJECT_PARB                =
          receivers                  = reclist
        exceptions
          too_many_receivers         = 1
          document_not_sent          = 2
          document_type_not_exist    = 3
          operation_no_authorization = 4
          parameter_error            = 5
          x_error                    = 6
          enqueue_error              = 7
          others                     = 8.
      if sy-subrc <> 0.
        message id sy-msgid type sy-msgty number sy-msgno
                with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      endif.

      commit work.


      if sy-subrc eq 0.

*        write : / 'EMAIL SENT ON ',wa_taq2-usrid_long.
      endif.



      clear   : objpack,
               objhead,
               objtxt,
               objbin,
               reclist.

      refresh : objpack,
                objhead,
                objtxt,
                objbin,
                reclist.

    endif.

  endloop.

  loop at it_tap2 into wa_tap2.
    format color 5.
    write : / 'EMAIL HAS BEEN SENT ON ',wa_tap2-smtp_addr.
  endloop.


  loop at it_lfa1 into wa_lfa1.
    read table it_tap2 into wa_tap2 with key lifnr  = wa_lfa1-lifnr.
    if sy-subrc ne 0.
      format color 6.
      write : / 'PLEASE MAINTAIN EMAIL ID FOR VENDOR -',wa_lfa1-lifnr.
    endif.
  endloop.
*    select * from adr6 where addrnumber eq wa_lfa1-adrnr.
*      if sy-subrc eq 0.
**        WRITE : / WA_LFA1-LIFNR,ADR6-SMTP_ADDR.
*        wa_tap2-lifnr = wa_lfa1-lifnr.
*        wa_tap2-smtp_addr = adr6-smtp_addr.
*        collect wa_tap2 into it_tap2.
*        clear wa_tap2.
*      endif.
*    endselect.
*  endloop.





endform.                    "EMAIL
*&---------------------------------------------------------------------*
*&      Form  RCM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form rcm.

  if it_tab12 is not initial.
    select * from zrcm_data_det into table it_zrcm_data_det for all entries in it_tab12 where belnr eq it_tab12-belnr and gjahr_b eq it_tab12-gjahr.
  endif.


  loop at it_tab12 into wa_tab12.
*  WRITE : / WA_TAB12-BELNR_CLR,wa_tab12-budat,wa_tab12-belnr,WA_TAB12-XBLNR, WA_TAB12-BLDAT, WA_TAB12-DMBTR, WA_TAB12-LTEXT.
*  LOOP AT IT_ZRCM_DATA_DET INTO WA_ZRCM_DATA_DET WHERE BELNR = WA_TAB12-BELNR AND GJAHR = WA_TAB12-GJAHR.
*    WRITE : / WA_ZRCM_DATA_DET-STEUC, WA_ZRCM_DATA_DET-HWBAS,WA_ZRCM_DATA_DET-HWSTE,WA_ZRCM_DATA_DET-SGST,WA_ZRCM_DATA_DET-CGST,WA_ZRCM_DATA_DET-UGST,
*    WA_ZRCM_DATA_DET-IGST,WA_ZRCM_DATA_DET-RATE,WA_ZRCM_DATA_DET-LIFNR,WA_ZRCM_DATA_DET-NAME1.
*  ENDLOOP.
    wa_doc1-belnr_clr = wa_tab12-belnr_clr.
    wa_doc1-gjahr = wa_tab12-gjahr.
    collect wa_doc1 into it_doc1.
    clear wa_doc1.
  endloop.
  sort it_doc1 by belnr_clr gjahr.
  delete adjacent duplicates from it_doc1 comparing belnr_clr.

  loop at it_doc1 into wa_doc1.
    perform inv.
  endloop.

  call function 'OPEN_FORM'
    exporting
      device   = 'PRINTER'
      dialog   = 'X'
*     form     = 'ZSR24_1'
      language = sy-langu
    exceptions
      canceled = 1
      device   = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.


  sort it_tab12 by lifnr belnr_clr.
  loop at it_tab12 into wa_tab12.
    clear : tds, esic, wg, othr,gross, bupla, gsber, comm, div, range,gstn1, addr, no1.


    call function 'START_FORM'
      exporting
        form        = 'ZBP2'
        language    = sy-langu
      exceptions
        form        = 1
        format      = 2
        unended     = 3
        unopened    = 4
        unused      = 5
        spool_error = 6
        codepage    = 7
        others      = 8.
    if sy-subrc <> 0.
      message id sy-msgid type sy-msgty number sy-msgno
              with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    endif.


    on change of wa_tab12-lifnr.

      select single * from zgst_num1 where belnr eq wa_tab12-belnr_clr and gjahr eq wa_tab12-gjahr.
      if sy-subrc eq 0.
        no1 = zgst_num1-vbeln.
      endif.

      select single * from lfa1 where lifnr eq wa_tab12-lifnr.
      if sy-subrc eq 0.
        select single * from adrc where addrnumber eq lfa1-adrnr.
        if sy-subrc eq 0.
          if adrc-name2 ne space.
            concatenate adrc-name2 adrc-name3 adrc-name4 into addr separated by space.
          else.
            concatenate adrc-street adrc-str_suppl1 adrc-str_suppl2 into addr separated by space.
          endif.
        endif.
        select single * from j_1imovend where lifnr eq lfa1-lifnr.
        if sy-subrc eq 0.
          comm1 = j_1imovend-j_1iexco.
          div1 = j_1imovend-j_1iexdi.
          range1 = j_1imovend-j_1iexrg.
          gstn2 = lfa1-stcd3.
          regio1 = lfa1-regio.
        endif.
      endif.

      select single * from bseg where bukrs eq '1000' and belnr eq wa_tab12-belnr_clr and gjahr eq wa_tab12-gjahr and bupla ne '   '.
      if sy-subrc eq 0.
        bupla = bseg-bupla.
      endif.
      select single * from bseg where bukrs eq '1000' and belnr eq wa_tab12-belnr_clr and gjahr eq wa_tab12-gjahr and gsber ne '   '.
      if sy-subrc eq 0.
        gsber = bseg-gsber.
        select single * from t134g where gsber eq bseg-gsber.
        if sy-subrc eq 0.
          select single * from t001w where werks eq t134g-werks.
          if sy-subrc eq 0.
            select single * from j_1imocust where kunnr eq t001w-kunnr.
            if sy-subrc eq 0.
              comm = j_1imocust-j_1iexco.
              div = j_1imocust-j_1iexdi.
              range = j_1imocust-j_1iexrg.
              select single * from kna1 where kunnr eq t001w-kunnr.
              if sy-subrc eq 0.
                gstn1 = kna1-stcd3.
                regio = kna1-regio.
              endif.
            endif.
          endif.
        endif.
      endif.
*      page1 = 1.
*      page3 = page1 + page2.
*      if page2 ge 1.
      call function 'WRITE_FORM'
        exporting
*         element = 'TEXT11'
          window = 'WINDOW3'.
      call function 'WRITE_FORM'
        exporting
*         element = 'TEXT11'
          window = 'WINDOW4'.
      call function 'WRITE_FORM'
        exporting
*         element = 'TEXT11'
          window = 'WINDOW5'.
      read table it_zrcm_data_det into wa_zrcm_data_det with key belnr = wa_tab12-belnr gjahr = wa_tab12-gjahr.
      if sy-subrc eq 0.
        if wa_zrcm_data_det-igst ne 0.
          call function 'WRITE_FORM'
            exporting
              element = 'TEX1'
              window  = 'WINDOW6'.
        else.
          call function 'WRITE_FORM'
            exporting
              element = 'TEX2'
              window  = 'WINDOW6'.
        endif.
      endif.
*      else.
*        call function 'WRITE_FORM'
*          exporting
*            element = 'TEXT1'
*            window  = 'MAIN'.
*        READ TABLE IT_ZRCM_DATA_DET INTO WA_ZRCM_DATA_DET WITH KEY BELNR = WA_TAB12-BELNR GJAHR = WA_TAB12-GJAHR.
*        IF SY-SUBRC EQ 0.
*         IF WA_ZRCM_DATA_DET-IGST NE 0.
*         call function 'WRITE_FORM'
*          exporting
*            element = 'TEX1'
*            window  = 'MAIN'.
*         ELSE.
*            call function 'WRITE_FORM'
*          exporting
*            element = 'TEX2'
*            window  = 'MAIN'.
*         ENDIF.
*        ENDIF.
*      endif.
*      net = 0.
*      net1 = 0.
*      page1 = page1 + 1.
*      page2 = page2 + 1.
    endon.

    read table it_ded1 into wa_ded1 with key belnr = wa_tab12-belnr gjahr = wa_tab12-gjahr.
    if sy-subrc eq 0.
      tds = wa_ded1-tds.
      esic = wa_ded1-esic.
      wg = wa_ded1-wg.
      othr = wa_ded1-othr.
    endif.
    gross = wa_tab12-dmbtr + tds + esic + wg + othr.
*      call function 'WRITE_FORM'
*      exporting
*        element = 'TEXT2'
*        window  = 'MAIN'.
    loop at it_zrcm_data_det into wa_zrcm_data_det where belnr = wa_tab12-belnr and gjahr = wa_tab12-gjahr.
      clear : hsndesc, rt,tot.
      select single * from j_1ichidtx where j_1ichid eq wa_zrcm_data_det-steuc and langu eq 'EN'.
      if sy-subrc eq 0.
        hsndesc = j_1ichidtx-j_1icht1.
      endif.
      tot = wa_zrcm_data_det-hwste + wa_zrcm_data_det-hwbas.
      if wa_zrcm_data_det-igst ne 0.
        rt = wa_zrcm_data_det-rate.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT211'
            window  = 'MAIN'.
      else.
        rt = wa_zrcm_data_det-rate / 2.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT212'
            window  = 'MAIN'.
      endif.
    endloop.
    net = net + wa_tab12-dmbtr.
    bank = wa_tab12-bank.
    at end of belnr_clr.

*      read table it_taq1 into wa_taq1 with key belnr = wa_tab12-belnr_clr .
*      if sy-subrc eq 0.
*        qpd = wa_taq1-dmbtr.
*      endif.
      read table it_dis1 into wa_dis1 with key lifnr = wa_tab12-lifnr belnr = wa_tab12-belnr_clr.
      if sy-subrc eq 0.
        qpd = wa_dis1-sknto.
      endif.
      net1 = net + qpd.
      read table it_bseg_adv into wa_bseg_adv with key belnr = wa_tab12-belnr_clr.
      if sy-subrc eq 0.

        call function 'WRITE_FORM'
          exporting
            element = 'TEXT3'
            window  = 'WINDOW1'.
*      else.
*        IF TDS NE 0.
*          call function 'WRITE_FORM'
*          exporting
*            element = 'TEXT41'
*            window  = 'WINDOW1'.
*        ELSE.
*        call function 'WRITE_FORM'
*          exporting
*            element = 'TEXT4'
*            window  = 'WINDOW1'.
*        ENDIF.
      endif.

      if qpd ne 0.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT5'
            window  = 'WINDOW1'.
      endif.

      call function 'HR_IN_CHG_INR_WRDS'
        exporting
          amt_in_num         = net1
        importing
          amt_in_words       = words
        exceptions
          data_type_mismatch = 1
          others             = 2.
      if sy-subrc <> 0.
      endif.
      concatenate words 'ONLY' into d_words2 separated by space.

*      WRITE : / d_words2.

      if tds gt 0.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT6'
            window  = 'WINDOW1'.
      else.
        call function 'WRITE_FORM'
          exporting
            element = 'TEXT7'
            window  = 'WINDOW1'.
      endif.

    endat.


    call function 'END_FORM'
      exceptions
        unopened                 = 1
        bad_pageformat_for_print = 2
        spool_error              = 3
        codepage                 = 4
        others                   = 5.
    if sy-subrc <> 0.
      message id sy-msgid type sy-msgty number sy-msgno
              with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    endif.
    clear : bank.
    net = 0.
    net1 = 0.
  endloop.
  call function 'CLOSE_FORM'
* IMPORTING
*   RESULT                         =
*   RDI_RESULT                     =
* TABLES
*   OTFDATA                        =
    exceptions
      unopened                 = 1
      bad_pageformat_for_print = 2
      send_error               = 3
      spool_error              = 4
      codepage                 = 5
      others                   = 6.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.
endform.
*&---------------------------------------------------------------------*
*&      Form  INV
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form inv .
****************** RCM PAYMENT NUMBER RANGE *******************************************

  select single * from zgst_num1 where belnr eq wa_doc1-belnr_clr and gjahr eq wa_doc1-gjahr.
  if sy-subrc eq 4.
    clear : num,bupla. "SELECT NUMBER RANGE FROM ZMMFI_INV_NUMB
    select single * from bseg where bukrs eq '1000' and belnr eq wa_doc1-belnr_clr and gjahr eq wa_doc1-gjahr and bupla  ne '   '.
    if sy-subrc eq 0.
      bupla = bseg-bupla.
    endif.
    select single * from zmmfi_inv_numb where land1 eq 'IN' and bland eq bupla and toyear eq year and nrrangenr eq 'D2'.
    if sy-subrc eq 0.
      num = zmmfi_inv_numb-fromnumber.
    endif.
    select * from zgst_num1 into table it_zgst_num1 where gjahr eq year and bupla eq bupla and blart eq 'D2'.
    sort it_zgst_num1 descending by vbeln.
    read table it_zgst_num1 into wa_zgst_num1 with key gjahr = year bupla = bupla.
    if sy-subrc eq 0.
      vbeln = wa_zgst_num1-vbeln.
    else.
      vbeln = num.
    endif.
    finv = vbeln + 1.

    zgst_num1_wa-belnr = wa_tab12-belnr_clr.
    zgst_num1_wa-gjahr = wa_tab12-gjahr.
    zgst_num1_wa-blart = 'D2'.
    zgst_num1_wa-vbeln = finv.
    zgst_num1_wa-bupla = bupla.
    zgst_num1_wa-fkdat = wa_tab12-budat.

    modify zgst_num1 from zgst_num1_wa.
    clear zgst_num1_wa.
  endif.
***************************************************************

endform.

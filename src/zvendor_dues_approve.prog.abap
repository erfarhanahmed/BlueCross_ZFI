*&---------------------------------------------------------------------*
*& Report  ZCMOD1
*& DEVELOPED BY JYOTSNA.
*&---------------------------------------------------------------------*
*&this program will approve the data & will save in table - ZPAYMENT
*& Rejected doc will not appear
* only approved will appear & all debit notes will come 10.10.2019
* except entries which are approved in zpayment_reject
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
         rseg,
         qals,
         qave,
         lfb1,
         zpayment_reject.

type-pools:  slis.

data: g_repid     like sy-repid,
      fieldcat    type slis_t_fieldcat_alv,
      wa_fieldcat like line of fieldcat,
      sort        type slis_t_sortinfo_alv,
      wa_sort     like line of sort,
      layout      type slis_layout_alv.


data : mesg(40) type c.

data : begin of itab1 occurs 0,
         objid like hrp1000-objid,
         short like hrp1000-short,
       end of itab1.

data : w_objid like hrp1000-objid,
       w_plans like pa0001-plans.

types : begin of itab1,
          sobid type hrp1001-sobid,
*  objid TYPE hrp1001-objid,
*  relat TYPE hrp1001-relat,
*  rsign TYPE hrp1001-rsign,
        end of itab1.

types : begin of itab2,
*  sobid1 TYPE hrp1001-sobid,
          sobid type hrp1001-sobid,
*  spart TYPE yterrallc-spart,
*  bzirk TYPE YTERRALLC-BZIRK,
        end of itab2.

types : begin of itab3,
*  sobid1 TYPE hrp1001-sobid,
          sobid type hrp1001-sobid,
          spart type yterrallc-spart,
          bzirk type yterrallc-bzirk,
        end of itab3.

types : begin of itab4,
          sobid type hrp1001-sobid,
          spart type yterrallc-spart,
          bzirk type yterrallc-bzirk,
          lifnr type lfa1-lifnr,
        end of itab4.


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
          chk      type  char5,
          sobid    type hrp1001-sobid,
          lifnr    type bsik-lifnr,
          name1    type lfa1-name1,
          ort01    type lfa1-ort01,
          dmbtr    type bsik-dmbtr,
          belnr    type bsik-belnr,
          gjahr    type bsik-gjahr,
          budat    type bsik-budat,
          bldat    type bsik-bldat,
          xblnr    type bsik-xblnr,
          blart    type bsik-blart,
          shkzg    type bsik-shkzg,
          zuonr    type bsik-zuonr,
          sgtxt    type bsik-sgtxt,
          bankl    type lfbk-bankl,
          bankn    type lfbk-bankn,
          banka    type bnka-banka,
          brnch    type bnka-brnch,
          stras    type bnka-stras,
          ort01_b  type bnka-ort01,
          gsber    type bsik-gsber,
          mwskz    type bsik-mwskz,
          zfbdt    type bsik-zfbdt,
          zbd1t    type bsik-zbd1t,
          due_date type bsik-zfbdt,
          swift    type bnka-swift,
          usnam    type bkpf-usnam,
          kunnr    type lfa1-kunnr,
          mindk    type lfb1-mindk,
        end of itab8.

types : begin of itas1,
          chk        type  char5,
          sobid      type hrp1001-sobid,
          lifnr      type bsik-lifnr,
          name1      type lfa1-name1,
          ort01      type lfa1-ort01,
          dmbtr      type bsik-dmbtr,
          belnr      type bsik-belnr,
          gjahr      type bsik-gjahr,
          budat      type bsik-budat,
          bldat      type bsik-bldat,
          xblnr      type bsik-xblnr,
          blart      type bsik-blart,
          shkzg      type bsik-shkzg,
          zuonr      type bsik-zuonr,
          sgtxt      type bsik-sgtxt,
          bankl      type lfbk-bankl,
          bankn      type lfbk-bankn,
          banka      type bnka-banka,
          brnch      type bnka-brnch,
          stras      type bnka-stras,
          ort01_b    type bnka-ort01,
          gsber      type bsik-gsber,
          mwskz      type bsik-mwskz,
          zfbdt      type bsik-zfbdt,
          zbd1t      type bsik-zbd1t,
          due_date   type bsik-zfbdt,
          swift      type bnka-swift,
          usnam      type bkpf-usnam,
          kunnr      type lfa1-kunnr,
          mindk      type lfb1-mindk,
          doc        type rseg-belnr,
          status(50) type c,
        end of itas1.

types : begin of tap1,
          belnr type bkpf-belnr,
          gjahr type bkpf-gjahr,
          doc   type rseg-belnr,
        end of tap1.

types : begin of taq1,
          belnr      type bkpf-belnr,
          gjahr      type bkpf-gjahr,
          doc        type rseg-belnr,
          mblnr      type qals-mblnr,
          prueflos   type qals-prueflos,
          matnr      type qals-matnr,
          charg      type qals-charg,
          status(10) type c,
          belnr1     type rseg-belnr,
          gjahr1     type rseg-gjahr,
        end of taq1.

types : begin of tap2,
          belnr type bkpf-belnr,
          gjahr type bkpf-gjahr,
*          DOC   TYPE RSEG-BELNR,
        end of tap2.

types : begin of onl1,
          belnr type bkpf-belnr,
          gjahr type bkpf-gjahr,
*          DOC   TYPE RSEG-BELNR,
        end of onl1.

data : it_tab1  type table of itab1,
       wa_tab1  type itab1,
       it_tab2  type table of itab2,
       wa_tab2  type itab2,
       it_tab3  type table of itab3,
       wa_tab3  type itab3,
       it_tab4  type table of itab4,
       wa_tab4  type itab4,
       it_tab5  type table of itab5,
       wa_tab5  type itab5,
       it_tab7  type table of itab7,
       wa_tab7  type itab7,
       it_tab8  type table of itab8,
       wa_tab8  type itab8,
       it_tab9  type table of itab8,
       wa_tab9  type itab8,
       it_tab10 type table of itab8,
       wa_tab10 type itab8,
       it_tap1  type table of tap1,
       wa_tap1  type tap1,
       it_tap2  type table of tap2,
       wa_tap2  type tap2,
       it_onl1  type table of onl1,
       wa_onl1  type onl1,
       it_tas1  type table of itas1,
       wa_tas1  type itas1,
       it_tas2  type table of itas1,
       wa_tas2  type itas1,
       it_rej1  type table of itas1,
       wa_rej1  type itas1,
       it_taq1  type table of taq1,
       wa_taq1  type taq1.

data : it_hrp1001 type table of hrp1001,
       wa_hrp1001 type hrp1001,
       it_bsik    type table of bsik,
       wa_bsik    type bsik,
       it_bsid    type table of bsid,
       wa_bsid    type bsid,
       it_lfa1    type table of lfa1,
       wa_lfa1    type lfa1,
       it_rseg    type table of rseg,
       wa_rseg    type rseg,
       it_qals    type table of qals,
       wa_qals    type qals,
       it_mseg    type table of mseg,
       wa_mseg    type mseg,
       it_mseg1   type table of mseg,
       wa_mseg1   type mseg.


data : due_date type sy-datum.
data : a type i.

data : zpayment_wa type zpayment.
data : zpayment_reject_wa type zpayment_reject.

selection-screen begin of block b2 with frame title text-001.
parameters : r1 radiobutton group r1,
             r2 radiobutton group r1.
selection-screen end of block b2.

selection-screen begin of block b1 with frame title text-001.
select-options : vendor for lfa1-lifnr obligatory.
*SELECT-OPTIONS : DUE_DT FOR BSIK-ZFBDT.
parameter : due_dt like bsik-zfbdt default sy-datum obligatory.
select-options : bus for bsik-gsber .
parameter : p1 as checkbox.
selection-screen end of block b1.



*PARAMETER : r2 RADIOBUTTON GROUP r1.

g_repid = sy-repid.

start-of-selection.

  select * from bsik into table it_bsik where lifnr in vendor and gsber in bus.
  if sy-subrc ne 0.
    exit.
  endif.
  if it_bsik is not initial.
    select * from lfa1 into table it_lfa1 for all entries in it_bsik where lifnr eq it_bsik-lifnr.
    if sy-subrc eq 0.
      select * from bsid into table it_bsid for all entries in it_lfa1 where bukrs eq '1000' and kunnr eq
    it_lfa1-kunnr.
    endif.
  endif.

  loop at it_bsik into wa_bsik.
    clear due_date.
*  write : / wa_tab7-LIFNR.
*    select * from bsik WHERE LIFNR eq wa_tab7-LIFNR.
*     and umskz ne 'V'.
*      if sy-subrc eq 0.
    if wa_bsik-shkzg eq 'S'.
      wa_bsik-dmbtr = wa_bsik-dmbtr * ( - 1 ).
    endif.
*      write : / bsik-LIFNR,bsik-dmbtr,bsik-belnr,bsik-budat,bsik-xblnr,bsik-blart,bsik-shkzg,bsik-zuonr,
*                 bsik-sgtxt.
*        wa_tab8-sobid = wa_tab7-sobid.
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

*    *** 17.10.2019 r,r2,r3- immediate*******
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_bsik-belnr and gjahr = wa_bsik-gjahr.
    if sy-subrc eq 0.
      if bkpf-blart eq 'R1' or bkpf-blart eq 'R2' or bkpf-blart eq 'R3'.
        due_date = wa_bsik-zfbdt.
      else.
        if wa_bsik-blart eq 'KE' or wa_bsik-blart eq 'KD' or wa_bsik-blart eq 'KG'.
          due_date = wa_bsik-zfbdt.
        else.
          due_date = wa_bsik-zfbdt + wa_bsik-zbd1t.
        endif.
      endif.
    endif.

*    DUE_DATE = WA_BSIK-ZFBDT + WA_BSIK-ZBD1T.
    wa_tab8-due_date = due_date.

    select single * from lfa1 where lifnr eq wa_bsik-lifnr.
    if sy-subrc eq 0.
      wa_tab8-name1 = lfa1-name1.
      wa_tab8-ort01 = lfa1-ort01.
    endif.
    select single * from lfbk where lifnr  eq wa_bsik-lifnr.
    if sy-subrc eq 0.
*      WRITE : / lfbk-bankl,lfbk-bankl,lfbk-bankn.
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
    select single * from bkpf where bukrs eq '1000' and belnr eq wa_bsik-belnr and gjahr = wa_bsik-gjahr.
    if sy-subrc eq 0.
      wa_tab8-usnam = bkpf-usnam.
    endif.
    select single * from lfb1 where lifnr eq wa_tab8-lifnr and bukrs eq '1000'.
    if sy-subrc eq 0.
      wa_tab8-mindk = lfb1-mindk.
    endif.
    if p1 eq 'X'.
      wa_tab8-chk = 'X'.
    endif.

    append wa_tab8 to it_tab8.
    clear wa_tab8.
*      ENDIF.
*    ENDSELECT.
  endloop.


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
*    DUE_DATE = WA_BSIK-ZFBDT + WA_BSIK-ZBD1T.
      wa_tab8-due_date = due_date.
      select single * from lfa1 where lifnr eq wa_tab8-lifnr.
      if sy-subrc eq 0.
        wa_tab8-name1 = lfa1-name1.
        wa_tab8-ort01 = lfa1-ort01.
      endif.
      select single * from lfbk where lifnr  eq wa_tab8-lifnr.
      if sy-subrc eq 0.
*      WRITE : / lfbk-bankl,lfbk-bankl,lfbk-bankn.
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
        wa_tab8-chk = 'X'.
      endif.
      append wa_tab8 to it_tab8.
      clear wa_tab8.
    endif.
  endloop.

  loop at it_tab8 into wa_tab8.
    if  wa_tab8-due_date le due_dt.
      move-corresponding wa_tab8 to wa_tab9.
      collect wa_tab9 into it_tab9.
      clear wa_tab9.
    endif.
  endloop.

  loop at it_tab9 into wa_tab9.
    select single * from zpayment where belnr eq wa_tab9-belnr and gjahr eq wa_tab9-gjahr.
    if sy-subrc ne 0.
      move-corresponding wa_tab9 to wa_tab10.
      collect wa_tab10 into it_tab10.
      clear wa_tab10.
    endif.


*    pack wa_tab9-LIFNR to wa_tab9-LIFNR.
*    pack wa_tab9-BELNR to wa_tab9-BELNR.
*    CONDENSE : wa_tab9-LIFNR, WA_TAB9-BELNR.
*    modify it_tab9 from wa_tab9 TRANSPORTING LIFNR BELNR.
  endloop.
****** CHECK FOR REJECTION
  loop at it_tab10 into wa_tab10.
*    WRITE : / '1',WA_TAB10-BELNR,WA_TAB10-BUDAT,WA_TAB10-LIFNR,WA_TAB10-NAME1,WA_TAB10-ORT01,WA_TAB10-DMBTR,
*            WA_TAB10-XBLNR,WA_TAB10-BLART,WA_TAB10-ZUONR,WA_TAB10-SHKZG,WA_TAB10-SGTXT.
    wa_tap1-belnr = wa_tab10-belnr.
    wa_tap1-gjahr = wa_tab10-gjahr.


    wa_tas1-budat = wa_tab10-budat.
    wa_tas1-bldat = wa_tab10-bldat.
    wa_tas1-lifnr = wa_tab10-lifnr.
    wa_tas1-name1 = wa_tab10-name1.
    wa_tas1-ort01 = wa_tab10-ort01.
    wa_tas1-dmbtr = wa_tab10-dmbtr.
    wa_tas1-xblnr = wa_tab10-xblnr.
    wa_tas1-blart = wa_tab10-blart.
    wa_tas1-zuonr = wa_tab10-zuonr.
    wa_tas1-shkzg = wa_tab10-shkzg.
    wa_tas1-sgtxt = wa_tab10-sgtxt.
    wa_tas1-belnr = wa_tab10-belnr.
    wa_tas1-gjahr = wa_tab10-gjahr.

    wa_tas1-due_date = wa_tab10-due_date.
    wa_tas1-mindk = wa_tab10-mindk.
    wa_tas1-kunnr = wa_tab10-kunnr.
    wa_tas1-gsber = wa_tab10-gsber.
    wa_tas1-usnam = wa_tab10-usnam.
    wa_tas1-zbd1t = wa_tab10-zbd1t.
    wa_tas1-mwskz = wa_tab10-mwskz.
    wa_tas1-bankn = wa_tab10-bankn.
    wa_tas1-bankl = wa_tab10-bankl.
    wa_tas1-swift = wa_tab10-swift.
    wa_tas1-banka = wa_tab10-banka.
    wa_tas1-stras = wa_tab10-stras.
    wa_tas1-ort01_b = wa_tab10-ort01_b.
    wa_tas1-brnch = wa_tab10-brnch.

    select single * from bkpf where bukrs eq '1000' and belnr eq wa_tab10-belnr and gjahr = wa_tab10-gjahr.
    if sy-subrc eq 0.
*      WRITE : '***',BKPF-AWKEY+0(10).
      wa_tap1-doc = bkpf-awkey+0(10).
      wa_tas1-doc = bkpf-awkey+0(10).
      collect wa_tap1 into it_tap1.
      clear wa_tap1.
*      SELECT SINGLE * FROM RSEG WHERE BELNR EQ BKPF-AWKEY+0(10) AND GJAHR EQ BKPF-GJAHR.
*      IF SY-SUBRC EQ 0.
**        WRITE : RSEG-LFBNR.
*      ENDIF.
    endif.
    collect wa_tas1 into it_tas1.
    clear wa_tas1.
  endloop.

  if it_tap1 is not initial.
    select * from rseg into table it_rseg for all entries in it_tap1 where belnr eq it_tap1-doc and gjahr eq it_tap1-gjahr.
  endif.
  if it_rseg is not initial.
    select * from qals into table it_qals for all entries in it_rseg where mblnr eq it_rseg-lfbnr.
  endif.

  sort it_tas1 by belnr gjahr.
*  LOOP AT IT_TAS1 INTO WA_TAS1.
*    WRITE : / '1',WA_TAS1-BELNR,WA_TAS1-BUDAT,WA_TAS1-LIFNR,WA_TAS1-NAME1,WA_TAS1-ORT01,WA_TAS1-DMBTR,
*            WA_TAS1-XBLNR,WA_TAS1-BLART,WA_TAS1-ZUONR,WA_TAS1-SHKZG,WA_TAS1-SGTXT,WA_TAS1-DOC.
*  ENDLOOP.


***************** ONLINE REJECTION*********************************
*  if it_rseg is not initial.
*    select * from mseg into table it_mseg for all entries in it_rseg where mblnr eq it_rseg-lfbnr.
**       AND grund eq '0001'.
*  endif.

*  if it_mseg is not initial.
*    select * from mseg into table it_mseg1 for all entries in it_mseg where bwart eq '344' and matnr eq it_mseg-matnr and charg eq it_mseg-charg and grund eq '0001'.
*  endif.
*  loop at it_mseg1 into wa_mseg1.
*    write : / wa_mseg1-mblnr,wa_mseg1-matnr,wa_mseg1-charg,wa_mseg1-menge.
*    read table it_mseg into wa_mseg with key matnr = wa_mseg1-matnr charg = wa_mseg1-charg.
*    if sy-subrc eq 0.
*      read table it_rseg into wa_rseg with key lfbnr = wa_mseg-mblnr.
*      if sy-subrc eq 0.
*        read table it_tap1 into wa_tap1 with key doc = wa_rseg-belnr gjahr = wa_rseg-gjahr.
*        if sy-subrc eq 0.
*          wa_onl1-belnr = wa_tap1-belnr.
*          wa_onl1-gjahr = wa_tap1-gjahr.
*          collect wa_onl1 into it_onl1.
*          clear wa_onl1.
*          write : wa_rseg-belnr.
*        endif.
*      endif.
*    endif.
*  endloop.

*  loop at it_onl1 into wa_onl1.
*    write : / 'ONLINE REJECTION',wa_onl1-belnr,wa_onl1-gjahr.
*  endloop.
****************************************************
  loop at it_qals into wa_qals.

*    SELECT SINGLE * FROM QAVE WHERE PRUEFLOS EQ WA_QALS-PRUEFLOS AND VBEWERTUNG EQ 'R'.
*    IF SY-SUBRC EQ 0.
*    WRITE : / '2',WA_QALS-MBLNR,WA_QALS-PRUEFLOS,WA_QALS-MATNR,WA_QALS-CHARG.
*    WA_TAQ1-MBLNR = WA_QALS-MBLNR.
    wa_taq1-prueflos = wa_qals-prueflos.
    wa_taq1-matnr = wa_qals-matnr.
    wa_taq1-charg = wa_qals-charg.
*    SELECT SINGLE * FROM qave WHERE prueflos EQ wa_qals-prueflos AND vbewertung EQ 'A'.
*    IF sy-subrc EQ 0.
*      wa_taq1-status = 'ACCEPTED'.
*    ENDIF.
    select single * from qave where prueflos eq wa_qals-prueflos and vbewertung eq 'A' and vcode eq 'A'. "CONCIDER PARTIALLY ACEPTANCE 30.8.21
    if sy-subrc eq 0.
      wa_taq1-status = 'ACCEPTED'.
    endif.
    read table it_rseg into wa_rseg with key lfbnr = wa_qals-mblnr matnr = wa_qals-matnr .
    if sy-subrc eq 0.
*      WRITE : WA_RSEG-BELNR,WA_RSEG-GJAHR.
      wa_taq1-belnr1 = wa_rseg-belnr.
      wa_taq1-gjahr1 = wa_rseg-gjahr.
      read table it_tap1 into wa_tap1 with key doc = wa_rseg-belnr gjahr = wa_rseg-gjahr.
      if sy-subrc eq 0.
*        WRITE : WA_TAP1-BELNR,WA_TAP1-GJAHR.
        wa_taq1-belnr = wa_tap1-belnr.
        wa_taq1-gjahr = wa_tap1-gjahr.
        wa_tap2-belnr = wa_tap1-belnr.
        wa_tap2-gjahr = wa_tap1-gjahr.
        collect wa_tap2 into it_tap2.
        clear wa_tap2.
      endif.
    endif.
*    ENDIF.
    collect wa_taq1 into it_taq1.
    clear wa_taq1.
  endloop.
  sort it_taq1 by belnr gjahr status.
*  loop at it_taq1 into wa_taq1.
*    write : / '*2****',wa_taq1-mblnr,wa_taq1-prueflos,wa_taq1-matnr,wa_taq1-charg,wa_taq1-status,wa_taq1-belnr1,
*    wa_taq1-gjahr1,wa_taq1-belnr,wa_taq1-gjahr.
*  endloop.

*  LOOP AT IT_TAS1 INTO WA_TAS1.
*    WRITE : / '1',WA_TAS1-BELNR,WA_TAS1-BUDAT,WA_TAS1-LIFNR,WA_TAS1-NAME1,WA_TAS1-ORT01,WA_TAS1-DMBTR,
*            WA_TAS1-XBLNR,WA_TAS1-BLART,WA_TAS1-ZUONR,WA_TAS1-SHKZG,WA_TAS1-SGTXT,WA_TAS1-DOC.
*    LOOP AT IT_TAQ1 INTO WA_TAQ1 WHERE BELNR = WA_TAS1-BELNR AND GJAHR = WA_TAS1-GJAHR.
*      WRITE : / '2',WA_TAQ1-MBLNR,WA_TAQ1-PRUEFLOS,WA_TAQ1-MATNR,WA_TAQ1-CHARG,WA_TAQ1-STATUS,WA_TAQ1-BELNR1,
*    WA_TAQ1-GJAHR1,WA_TAQ1-BELNR,WA_TAQ1-GJAHR.
*    ENDLOOP.
*  ENDLOOP.

  loop at it_tas1 into wa_tas1.
    read table it_taq1 into wa_taq1 with key belnr = wa_tas1-belnr gjahr = wa_tas1-gjahr.
    if sy-subrc eq 4.
      wa_tas2-belnr = wa_tas1-belnr.
      wa_tas2-gjahr = wa_tas1-gjahr.
      wa_tas2-budat = wa_tas1-budat.
      wa_tas2-lifnr = wa_tas1-lifnr.
      wa_tas2-name1 = wa_tas1-name1.
      wa_tas2-ort01 = wa_tas1-ort01.
      wa_tas2-dmbtr = wa_tas1-dmbtr.
      wa_tas2-xblnr = wa_tas1-xblnr.
      wa_tas2-blart = wa_tas1-blart.
      wa_tas2-zuonr = wa_tas1-zuonr.
      wa_tas2-shkzg = wa_tas1-shkzg.
      wa_tas2-sgtxt = wa_tas1-sgtxt.
      wa_tas2-doc = wa_tas1-doc.
      wa_tas2-due_date = wa_tas1-due_date.
      wa_tas2-kunnr = wa_tas1-kunnr.
      wa_tas2-gsber = wa_tas1-gsber.
      wa_tas2-usnam = wa_tas1-usnam.
      wa_tas2-zbd1t = wa_tas1-zbd1t.
      wa_tas2-mwskz = wa_tas1-mwskz.
      wa_tas2-bldat = wa_tas1-bldat.
      wa_tas2-bankn = wa_tas1-bankn.
      wa_tas2-bankl = wa_tas1-bankl.
      wa_tas2-swift = wa_tas1-swift.
      wa_tas2-banka = wa_tas1-banka.
      wa_tas2-stras = wa_tas1-stras.
      wa_tas2-ort01_b = wa_tas1-ort01_b.
      wa_tas2-mindk = wa_tas1-mindk.
      wa_tas2-brnch = wa_tas1-brnch.

      collect wa_tas2 into it_tas2.
      clear wa_tas2.
    endif.
  endloop.

  loop at it_tas1 into wa_tas1.
    read table it_taq1 into wa_taq1 with key belnr = wa_tas1-belnr gjahr = wa_tas1-gjahr.
    if sy-subrc eq 0.
      if wa_tas1-dmbtr lt 0.
        wa_tas2-belnr = wa_tas1-belnr.
        wa_tas2-gjahr = wa_tas1-gjahr.
        wa_tas2-budat = wa_tas1-budat.
        wa_tas2-lifnr = wa_tas1-lifnr.
        wa_tas2-name1 = wa_tas1-name1.
        wa_tas2-ort01 = wa_tas1-ort01.
        wa_tas2-dmbtr = wa_tas1-dmbtr.
        wa_tas2-xblnr = wa_tas1-xblnr.
        wa_tas2-blart = wa_tas1-blart.
        wa_tas2-zuonr = wa_tas1-zuonr.
        wa_tas2-shkzg = wa_tas1-shkzg.
        wa_tas2-sgtxt = wa_tas1-sgtxt.
        wa_tas2-doc = wa_tas1-doc.
        wa_tas2-due_date = wa_tas1-due_date.
        wa_tas2-kunnr = wa_tas1-kunnr.
        wa_tas2-gsber = wa_tas1-gsber.
        wa_tas2-usnam = wa_tas1-usnam.
        wa_tas2-zbd1t = wa_tas1-zbd1t.
        wa_tas2-mwskz = wa_tas1-mwskz.
        wa_tas2-bldat = wa_tas1-bldat.
        wa_tas2-bankn = wa_tas1-bankn.
        wa_tas2-bankl = wa_tas1-bankl.
        wa_tas2-swift = wa_tas1-swift.
        wa_tas2-banka = wa_tas1-banka.
        wa_tas2-stras = wa_tas1-stras.
        wa_tas2-ort01_b = wa_tas1-ort01_b.
        wa_tas2-mindk = wa_tas1-mindk.
        wa_tas2-brnch = wa_tas1-brnch.
        collect wa_tas2 into it_tas2.
        clear wa_tas2.
      else.
        if wa_taq1-status eq 'ACCEPTED'.
*            write : / 'B',wa_tas1-belnr,wa_tas1-budat,wa_tas1-lifnr,wa_tas1-name1,wa_tas1-ort01,wa_tas1-dmbtr,
*                    wa_tas1-xblnr,wa_tas1-blart,wa_tas1-zuonr,wa_tas1-shkzg,wa_tas1-sgtxt,wa_tas1-doc.
          wa_tas2-belnr = wa_tas1-belnr.
          wa_tas2-gjahr = wa_tas1-gjahr.
          wa_tas2-budat = wa_tas1-budat.
          wa_tas2-lifnr = wa_tas1-lifnr.
          wa_tas2-name1 = wa_tas1-name1.
          wa_tas2-ort01 = wa_tas1-ort01.
          wa_tas2-dmbtr = wa_tas1-dmbtr.
          wa_tas2-xblnr = wa_tas1-xblnr.
          wa_tas2-blart = wa_tas1-blart.
          wa_tas2-zuonr = wa_tas1-zuonr.
          wa_tas2-shkzg = wa_tas1-shkzg.
          wa_tas2-sgtxt = wa_tas1-sgtxt.
          wa_tas2-doc = wa_tas1-doc.
          wa_tas2-due_date = wa_tas1-due_date.
          wa_tas2-kunnr = wa_tas1-kunnr.
          wa_tas2-gsber = wa_tas1-gsber.
          wa_tas2-usnam = wa_tas1-usnam.
          wa_tas2-zbd1t = wa_tas1-zbd1t.
          wa_tas2-mwskz = wa_tas1-mwskz.
          wa_tas2-bldat = wa_tas1-bldat.
          wa_tas2-bankn = wa_tas1-bankn.
          wa_tas2-bankl = wa_tas1-bankl.
          wa_tas2-swift = wa_tas1-swift.
          wa_tas2-banka = wa_tas1-banka.
          wa_tas2-stras = wa_tas1-stras.
          wa_tas2-ort01_b = wa_tas1-ort01_b.
          wa_tas2-mindk = wa_tas1-mindk.
          wa_tas2-brnch = wa_tas1-brnch.
          collect wa_tas2 into it_tas2.
          clear wa_tas2.
        else.
*********************************
          select single * from zpayment_reject where belnr eq wa_tas1-belnr and gjahr = wa_tas1-gjahr and approve eq 'X'.
          if sy-subrc eq 0.
            wa_tas2-belnr = wa_tas1-belnr.
            wa_tas2-gjahr = wa_tas1-gjahr.
            wa_tas2-budat = wa_tas1-budat.
            wa_tas2-lifnr = wa_tas1-lifnr.
            wa_tas2-name1 = wa_tas1-name1.
            wa_tas2-ort01 = wa_tas1-ort01.
            wa_tas2-dmbtr = wa_tas1-dmbtr.
            wa_tas2-xblnr = wa_tas1-xblnr.
            wa_tas2-blart = wa_tas1-blart.
            wa_tas2-zuonr = wa_tas1-zuonr.
            wa_tas2-shkzg = wa_tas1-shkzg.
            wa_tas2-sgtxt = wa_tas1-sgtxt.
            wa_tas2-doc = wa_tas1-doc.
            wa_tas2-due_date = wa_tas1-due_date.
            wa_tas2-kunnr = wa_tas1-kunnr.
            wa_tas2-gsber = wa_tas1-gsber.
            wa_tas2-usnam = wa_tas1-usnam.
            wa_tas2-zbd1t = wa_tas1-zbd1t.
            wa_tas2-mwskz = wa_tas1-mwskz.
            wa_tas2-bldat = wa_tas1-bldat.
            wa_tas2-bankn = wa_tas1-bankn.
            wa_tas2-bankl = wa_tas1-bankl.
            wa_tas2-swift = wa_tas1-swift.
            wa_tas2-banka = wa_tas1-banka.
            wa_tas2-stras = wa_tas1-stras.
            wa_tas2-ort01_b = wa_tas1-ort01_b.
            wa_tas2-mindk = wa_tas1-mindk.
            wa_tas2-brnch = wa_tas1-brnch.
            collect wa_tas2 into it_tas2.
            clear wa_tas2.
          else.
            write : / 'REJECTION FOR DOC',wa_tas1-belnr,wa_taq1-prueflos.
            select single * from qave where prueflos eq wa_taq1-prueflos .
            if sy-subrc eq 0.
              if qave-vcode eq 'PA'.
                wa_rej1-status = 'PARTIALLY ACCEPTED'.
*              elseif qave-vbewertung eq 'R'.
              elseif qave-vcode eq 'R'.
                wa_rej1-status = 'REJECTED'.
              endif.
            else.
              wa_rej1-status = 'UNDER ANALYSIS'.
            endif.
            wa_rej1-belnr = wa_tas1-belnr.
            wa_rej1-gjahr = wa_tas1-gjahr.
            wa_rej1-budat = wa_tas1-budat.
            wa_rej1-lifnr = wa_tas1-lifnr.
            wa_rej1-name1 = wa_tas1-name1.
            wa_rej1-ort01 = wa_tas1-ort01.
            wa_rej1-dmbtr = wa_tas1-dmbtr.
            wa_rej1-xblnr = wa_tas1-xblnr.
            wa_rej1-blart = wa_tas1-blart.
            wa_rej1-zuonr = wa_tas1-zuonr.
            wa_rej1-shkzg = wa_tas1-shkzg.
            wa_rej1-sgtxt = wa_tas1-sgtxt.
            wa_rej1-mindk = wa_tas1-mindk.
            wa_rej1-due_date = wa_tas1-due_date.
            wa_rej1-doc = wa_tas1-doc.
*             wa_tas2-due_date = wa_tas1-due_date.
*      wa_tas2-kunnr = wa_tas1-kunnr.
*      wa_tas2-gsber = wa_tas1-gsber.
*      wa_tas2-usnam = wa_tas1-usnam.
*      wa_tas2-zbd1t = wa_tas1-zbd1t.
*      wa_tas2-mwskz = wa_tas1-mwskz.
*      wa_tas2-bldat = wa_tas1-bldat.
*      wa_tas2-bankn = wa_tas1-bankn.
*      wa_tas2-bankl = wa_tas1-bankl.
*      wa_tas2-swift = wa_tas1-swift.
*      wa_tas2-banka = wa_tas1-banka.
*      wa_tas2-stras = wa_tas1-stras.
*      wa_tas2-ort01_b = wa_tas1-ort01_b.
            collect wa_rej1 into it_rej1.
            clear wa_rej1.
          endif.
**********************************
        endif.
      endif.
    endif.
  endloop.

*      BREAK-POINT .
*      SELECT SINGLE * FROM ZPAYMENT_REJECT WHERE BELNR EQ WA_TAS1-BELNR AND GJAHR = WA_TAS1-GJAHR AND APPROVE EQ 'X'.
*      IF SY-SUBRC EQ 0.
*        WA_TAS2-BELNR = WA_TAS1-BELNR.
*        WA_TAS2-BUDAT = WA_TAS1-BUDAT.
*        WA_TAS2-LIFNR = WA_TAS1-LIFNR.
*        WA_TAS2-NAME1 = WA_TAS1-NAME1.
*        WA_TAS2-ORT01 = WA_TAS1-ORT01.
*        WA_TAS2-DMBTR = WA_TAS1-DMBTR.
*        WA_TAS2-XBLNR = WA_TAS1-XBLNR.
*        WA_TAS2-BLART = WA_TAS1-BLART.
*        WA_TAS2-ZUONR = WA_TAS1-ZUONR.
*        WA_TAS2-SHKZG = WA_TAS1-SHKZG.
*        WA_TAS2-SGTXT = WA_TAS1-SGTXT.
*        WA_TAS2-DOC = WA_TAS1-DOC.
*        COLLECT WA_TAS2 INTO IT_TAS2.
*        CLEAR WA_TAS2.
*      ELSE.
*        BREAK-POINT.
*        write : / 'REJECTION',WA_TAS1-BELNR,WA_TAS1-DMBTR.
*        wa_rej1-belnr = WA_TAS1-BELNR.
*        WA_REJ1-BUDAT = WA_TAS1-BUDAT.
*        WA_REJ1-LIFNR = WA_TAS1-LIFNR.
*        WA_REJ1-NAME1 = WA_TAS1-NAME1.
*        WA_REJ1-ORT01 = WA_TAS1-ORT01.
*        WA_REJ1-DMBTR = WA_TAS1-DMBTR.
*        WA_REJ1-XBLNR = WA_TAS1-XBLNR.
*        WA_REJ1-BLART = WA_TAS1-BLART.
*        WA_REJ1-ZUONR = WA_TAS1-ZUONR.
*        WA_REJ1-SHKZG = WA_TAS1-SHKZG.
*        WA_REJ1-SGTXT = WA_TAS1-SGTXT.
*        WA_REJ1-DOC = WA_TAS1-DOC.
*        COLLECT WA_REJ1 INTO IT_REJ1.
*        CLEAR WA_REJ1.
*      ENDIF.
*    ENDIF.
*    endif.
*    endif.
*  ENDLOOP.

*  loop at it_tas2 into wa_tas2.
*    write : / 'B',wa_tas2-belnr,wa_tas2-budat,wa_tas2-lifnr,wa_tas2-name1,wa_tas2-ort01,wa_tas2-dmbtr,
*                wa_tas2-xblnr,wa_tas2-blart,wa_tas2-zuonr,wa_tas2-shkzg,wa_tas2-sgtxt,wa_tas2-doc.
*  endloop.





*  LOOP AT IT_TAQ1 INTO WA_TAQ1.
*    WRITE : / '2',WA_TAQ1-MBLNR,WA_TAQ1-PRUEFLOS,WA_TAQ1-MATNR,WA_TAQ1-CHARG,WA_TAQ1-STATUS,WA_TAQ1-BELNR1,
*    WA_TAQ1-GJAHR1,WA_TAQ1-BELNR,WA_TAQ1-GJAHR.
*    READ TABLE
*  ENDLOOP.

*  LOOP AT IT_QALS INTO WA_QALS.
*    SELECT SINGLE * FROM QAVE WHERE PRUEFLOS EQ WA_QALS-PRUEFLOS AND VCODE NE 'A'.
*    IF SY-SUBRC EQ 0.
**      WRITE : / WA_QALS-MBLNR,WA_QALS-PRUEFLOS,WA_QALS-MATNR,WA_QALS-CHARG.
**      WRITE : 'REJECTION'.
*      READ TABLE IT_RSEG INTO WA_RSEG WITH KEY LFBNR = WA_QALS-MBLNR MATNR = WA_QALS-MATNR .
*      IF SY-SUBRC EQ 0.
**        WRITE : WA_RSEG-BELNR,WA_RSEG-GJAHR.
*        READ TABLE IT_TAP1 INTO WA_TAP1 WITH KEY DOC = WA_RSEG-BELNR GJAHR = WA_RSEG-GJAHR.
*        IF SY-SUBRC EQ 0.
**          WRITE : WA_TAP1-BELNR,WA_TAP1-GJAHR.
*          WA_TAP2-BELNR = WA_TAP1-BELNR.
*          WA_TAP2-GJAHR = WA_TAP1-GJAHR.
*          COLLECT WA_TAP2 INTO IT_TAP2.
*          CLEAR WA_TAP2.
*        ENDIF.
*      ENDIF.
*    ENDIF.
*  ENDLOOP.

*  LOOP AT IT_TAB10 INTO WA_TAB10.
*    SELECT SINGLE * FROM ZPAYMENT_REJECT WHERE BELNR EQ WA_TAB10-BELNR AND GJAHR = WA_TAB10-GJAHR AND APPROVE EQ 'X'.
*    IF SY-SUBRC EQ 0.
*
*    ELSE.
*      READ TABLE IT_TAP2 INTO WA_TAP2 WITH KEY BELNR = WA_TAB10-BELNR GJAHR = WA_TAB10-GJAHR.
*      IF SY-SUBRC EQ 0.
*        ZPAYMENT_REJECT_WA-BELNR = WA_TAP2-BELNR.
*        ZPAYMENT_REJECT_WA-GJAHR = WA_TAP2-GJAHR.
*        ZPAYMENT_REJECT_WA-SGTXT = 'QUALITY REJECTION'.
*        INSERT INTO  ZPAYMENT_REJECT VALUES  ZPAYMENT_REJECT_WA.
*        CLEAR ZPAYMENT_REJECT_WA.
*        DELETE IT_TAB10 WHERE BELNR = WA_TAP2-BELNR AND GJAHR = WA_TAP2-GJAHR.
*      ENDIF.
**      if wa_tab10-dmbtr gt 0.
**      read table it_onl1 into wa_onl1 with key belnr = wa_tab10-belnr gjahr = wa_tab10-gjahr.
**      if sy-subrc eq 0.
**        zpayment_reject_wa-belnr = wa_onl1-belnr.
**        zpayment_reject_wa-gjahr = wa_onl1-gjahr.
**        zpayment_reject_wa-sgtxt = 'ONLINE REJECTION'.
**        insert into  zpayment_reject values  zpayment_reject_wa.
**        clear zpayment_reject_wa.
**        delete it_tab10 where belnr = wa_onl1-belnr and gjahr = wa_onl1-gjahr.
**      endif.
**      endif.
*    ENDIF.
*  ENDLOOP.
*LOOP at it_tab8 INTO wa_tab8.
*  write : / wa_tab8-LIFNR,wa_tab8-name1,wa_tab8-ort01,wa_tab8-dmbtr,wa_tab8-belnr,wa_tab8-budat,
*            wa_tab8-xblnr,wa_tab8-blart,wa_tab8-zuonr,wa_tab8-shkzg,wa_tab8-sgtxt.
*
*
*ENDLOOP.

*  WA_FIELDCAT-fieldname = 'SOBID'.
*  WA_FIELDCAT-seltext_s = 'POSITION'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*  break-point .
  if r1 eq 'X'.
    perform accept.
  elseif r2 eq 'X'.
    perform reject.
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
  wa_comment-info+0(30) = 'VENDOR DUES TILL DATE'.
  wa_comment-info+32(2) = due_dt+6(2).
  wa_comment-info+34(1) = '.'.
  wa_comment-info+35(2) = due_dt+4(2).
  wa_comment-info+37(1) = '.'.
  wa_comment-info+38(4) = due_dt+0(4).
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
      exit.
  endcase.
endform.                    "USER_COMM

form user_comm1 using ucomm like sy-ucomm selfield type slis_selfield.



  case selfield-fieldname.
    when 'BELNR'.
      set parameter id 'BLN' field selfield-value.
      call transaction 'FB03' and skip first screen.
    when 'VBELN1'.
      set parameter id 'BV' field selfield-value.
      call transaction 'VL03N' and skip first screen.
    when others.
  endcase.
endform.                    "USER_COMM


*&---------------------------------------------------------------------*
*&      Form  SAVE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form save.
  loop at it_tas2 into wa_tas2 where chk eq 'X'.
    zpayment_wa-bukrs = '1000'.
    zpayment_wa-belnr = wa_tas2-belnr.
    zpayment_wa-gjahr = wa_tas2-gjahr.
    zpayment_wa-appr_dt = sy-datum.
    zpayment_wa-aprusnam = sy-uname.
    modify zpayment from zpayment_wa.
    clear zpayment_wa.
    a = 1.
  endloop.
  if a eq 1.
    message 'DATA SAVED' type 'I'.
    leave to screen 0.
  endif.
  exit.
  leave to screen 0.
endform.                    "SAVE
*&---------------------------------------------------------------------*
*&      Form  ACCEPT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form accept .
  wa_fieldcat-fieldname = 'CHK'.
  wa_fieldcat-seltext_l = 'APPROVED'.
  wa_fieldcat-checkbox = 'X'.
  wa_fieldcat-edit = 'X'.
  append wa_fieldcat to fieldcat.
  clear wa_fieldcat.

  wa_fieldcat-fieldname = 'BELNR'.
  wa_fieldcat-seltext_l = 'DOC_NO'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DMBTR'.
  wa_fieldcat-seltext_l = 'AMOUNT'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DUE_DATE'.
  wa_fieldcat-seltext_l = 'DUE DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'MINDK'.
  wa_fieldcat-seltext_l = 'MSME'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'LIFNR'.
  wa_fieldcat-seltext_l = 'VENDOR CODE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'NAME1'.
  wa_fieldcat-seltext_l = 'CUSTOMER'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ORT01'.
  wa_fieldcat-seltext_l = 'LOCATION'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'KUNNR'.
  wa_fieldcat-seltext_l = 'CUSTOMER CODE'.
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

  layout-zebra = 'X'.
  layout-colwidth_optimize = 'X'.
  layout-window_titlebar  = 'APPROVED PAYMENT DOCUMENTS'.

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
      t_outtab                = it_tas2
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.

endform.
*&---------------------------------------------------------------------*
*&      Form  REJECT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form reject .
  wa_fieldcat-fieldname = 'BELNR'.
  wa_fieldcat-seltext_l = 'DOC_NO'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BUDAT'.
  wa_fieldcat-seltext_l = 'POSTING DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DUE_DATE'.
  wa_fieldcat-seltext_l = 'DUE DATE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'MINDK'.
  wa_fieldcat-seltext_l = 'MSME'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'DMBTR'.
  wa_fieldcat-seltext_l = 'AMOUNT'.
  append wa_fieldcat to fieldcat.

*  WA_FIELDCAT-FIELDNAME = 'DUE_DATE'.
*  WA_FIELDCAT-SELTEXT_L = 'DUE DATE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'MINDK'.
*  WA_FIELDCAT-SELTEXT_L = 'MSME'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

  wa_fieldcat-fieldname = 'LIFNR'.
  wa_fieldcat-seltext_l = 'VENDOR CODE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'NAME1'.
  wa_fieldcat-seltext_l = 'CUSTOMER'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ORT01'.
  wa_fieldcat-seltext_l = 'LOCATION'.
  append wa_fieldcat to fieldcat.

*  WA_FIELDCAT-FIELDNAME = 'KUNNR'.
*  WA_FIELDCAT-SELTEXT_L = 'CUSTOMER CODE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-FIELDNAME = 'GSBER'.
*  WA_FIELDCAT-SELTEXT_L = 'BUS AREA'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'USNAM'.
*  WA_FIELDCAT-SELTEXT_L = 'USER'.
*  APPEND WA_FIELDCAT TO FIELDCAT.


*  WA_FIELDCAT-fieldname = ''.
*  WA_FIELDCAT-seltext_L = 'DOC_NO'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-FIELDNAME = 'ZBD1T'.
*  WA_FIELDCAT-SELTEXT_L = 'PAY TERM'.
*  APPEND WA_FIELDCAT TO FIELDCAT.



*  WA_FIELDCAT-FIELDNAME = 'MWSKZ'.
*  WA_FIELDCAT-SELTEXT_L = 'TAX CODE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-fieldname = 'SHKZG'.
*  WA_FIELDCAT-seltext_L = 'TYPE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.



*  WA_FIELDCAT-FIELDNAME = 'BLDAT'.
*  WA_FIELDCAT-SELTEXT_L = 'DOC DATE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

  wa_fieldcat-fieldname = 'XBLNR'.
  wa_fieldcat-seltext_l = 'DOC'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'BLART'.
  wa_fieldcat-seltext_l = 'DOC TYPE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'ZUONR'.
  wa_fieldcat-seltext_l = 'REFERANCE'.
  append wa_fieldcat to fieldcat.

  wa_fieldcat-fieldname = 'STATUS'.
  wa_fieldcat-seltext_l = 'STATUS'.
  append wa_fieldcat to fieldcat.

*  WA_FIELDCAT-FIELDNAME = 'SGTXT'.
*  WA_FIELDCAT-SELTEXT_L = 'TEXT'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-FIELDNAME = 'BANKL'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK KEY'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'BANKN'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK ACCOUNT'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-FIELDNAME = 'SWIFT'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK RTGS/SWIFT CODE'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'BANKA'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK NAME'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'BRNCH'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK BRANCH'.
*  APPEND WA_FIELDCAT TO FIELDCAT.
*
*  WA_FIELDCAT-FIELDNAME = 'STRAS'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK STREET'.
*  APPEND WA_FIELDCAT TO FIELDCAT.

*  WA_FIELDCAT-FIELDNAME = 'ORT01_B'.
*  WA_FIELDCAT-SELTEXT_L = 'BANK CITY'.
*  APPEND WA_FIELDCAT TO FIELDCAT.






  layout-zebra = 'X'.
  layout-colwidth_optimize = 'X'.
  layout-window_titlebar  = 'REJECTED / IN-PROCESS DOCUMENTS'.



  call function 'REUSE_ALV_GRID_DISPLAY'
    exporting
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = g_repid
*     I_CALLBACK_PF_STATUS_SET          = ' '
      i_callback_user_command = 'USER_COMM1'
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
      t_outtab                = it_rej1
    exceptions
      program_error           = 1
      others                  = 2.
  if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  endif.

endform.

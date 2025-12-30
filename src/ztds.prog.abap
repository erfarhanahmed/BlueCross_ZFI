*&---------------------------------------------------------------------*
*& Report  ZWTAX10                                                     *
*& REPORT DEVELOPED BY JYOTSNA : 27.07.2009                                                                    *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

report  zwtax10  line-size 240 .
tables : bkpf,
         bseg,
         lfa1,
         j_1imovend,
         skat.

data : begin of itab1 occurs 0,
        blart like bkpf-blart,
        budat like bkpf-budat,
        belnr like bseg-belnr,
        gjahr like bseg-gjahr,
        gsber like bseg-gsber,
        hkont like bseg-hkont,
        dmbtr like bseg-dmbtr,
        shkzg like bseg-shkzg,
        sgtxt like bseg-sgtxt,
        augdt like bseg-augdt,
      end of itab1.


data : begin of itab2 occurs 0,
        budat like bkpf-budat,
        lifnr like bseg-lifnr,
        name1 like lfa1-name1,
        ort01 like lfa1-ort01,
        belnr like bseg-belnr,
        gsber like bseg-gsber,
        blart like bkpf-blart,
        dmbtr like bseg-dmbtr,
        shkzg like bseg-shkzg,
        hkont like bseg-hkont,
        sgtxt like bseg-sgtxt,
        j_1ipanno like j_1imovend-j_1ipanno,
        skfbt like bseg-skfbt,
        augdt like bseg-augdt,
      end of itab2.

data : total type p decimals 2.

parameters : from_dt like bkpf-budat,
                  to_dt like bkpf-budat.
select-options : gl_code for bseg-hkont.
select-options : bus for bseg-gsber.

start-of-selection.
  format color 4.

select * from bkpf where budat ge from_dt and
  budat le to_dt and ( blart = 'KD' or blart = 'KR' or
    blart = 'KE' or blart = 'KS' or blart = 'KF' or blart = 'KT' or
    blart = 'J1' or blart = 'J2' or blart = 'J3' or blart = 'B6' or blart = 'B8' or blart = 'D1' or
    blart = 'D2' or blart = 'D5' or blart = 'D6' or blart = 'D7' or blart = 'D9' ) .

  select * from bseg where belnr eq bkpf-belnr and gjahr eq bkpf-gjahr
    and hkont in gl_code and gsber in bus.

  move-corresponding bkpf to itab1.
  move-corresponding bseg to itab1.
  append itab1.
*    write : / bkpf-budat,bseg-belnr,bseg-gjahr,bkpf-blart,BSEG-GSBER,bseg-hkont,
*              bseg-DMBTR,bseg-shkzg,bseg-sgtxt.
  endselect.
endselect.

loop at itab1.
if itab1-shkzg eq 'S'.
  itab1-dmbtr = itab1-dmbtr * ( - 1 ).
endif.
select single * from bseg where belnr eq itab1-belnr and gjahr eq
 itab1-gjahr and lifnr ne ' '.
 select single * from lfa1 where lifnr eq bseg-lifnr.
   select single * from j_1imovend where lifnr eq bseg-lifnr.

   if j_1imovend-lifnr eq bseg-lifnr.
    move-corresponding j_1imovend to itab2.
  else.
    move ' ' to itab2-j_1ipanno.
  endif.

move bseg-lifnr to itab2-lifnr.
move bseg-skfbt to itab2-skfbt.
move lfa1-name1 to itab2-name1.
move lfa1-ort01 to itab2-ort01.
move lfa1-J_1IPANNO to itab2-J_1IPANNO.

*move j_1imovend-j_1ipanno to itab2-j_1ipanno.
move-corresponding itab1 to itab2.
append itab2.

*  write : / itab1-budat,bseg-lifnr,lfa1-name1,lfa1-ort01,
*            itab1-belnr,itab1-gsber,itab1-blart,
*            itab1-DMBTR,itab1-shkzg,itab1-hkont,itab1-sgtxt.
endloop.

loop at itab2.
select single * from skat where saknr eq itab2-hkont.
write : /1(5) itab2-lifnr,8(35) itab2-name1,44(14) itab2-ort01,
         61(10) itab2-j_1ipanno,74(3) itab2-gsber,80(2) itab2-blart,
         85(10) itab2-budat,98(10) itab2-belnr,111(15) itab2-dmbtr,
         129(4) itab2-hkont,136(20) skat-txt20,157(15) itab2-skfbt,
         175(10) itab2-augdt, 187 itab2-sgtxt.
*            itab2-shkzg,
total = total + itab2-dmbtr.
endloop.

uline.
write : /80 '  TOTAL TDS AMOUNT  : ',111 total.
uline.

top-of-page.
format color 5.
write : / 'POSTING PERIOD FROM: ',from_dt, 'TO',to_dt.

write : /1(5) 'VENDOR',
         8(35) 'NAME OF VENDOR',
         44(14) 'CITY',
         61(10) 'PAN-NO',
         74(3) 'BUS',
         85(10) 'POSTING-DT',
         98(10) 'DOC-NO',
         111(15) 'TDS-AMT',
         129(4) 'GL',
         157(15) 'WT-BASIC-AMT',
         175(11) 'CLEARING-DT',
         188 '     DESCRIPTION'.
uline.

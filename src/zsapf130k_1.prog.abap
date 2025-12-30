REPORT SAPF130K MESSAGE-ID FB
                NO STANDARD PAGE HEADING.
*               LINE-COUNT 68.

*=======================================================================
*       Datenteil
*=======================================================================

*-----------------------------------------------------------------------
*       Tabellen
*-----------------------------------------------------------------------

*-------Datenbanktabellen-----------------------------------------------

TABLES: LFA1,
        *LFA1,
        LFB1,
        *LFB1,
        LFC1,
        *LFC1,
        LFC3,
        BSIK,
        *BSIK,
        BSAK,

        BKPF,
        BSEG,
        *BSEG,
        BSEGA,
        BSEGH,
        BSEC,

        USR01,
        CPDVS,

        RFDT,

*-------ATAB-Tabellen---------------------------------------------------
        T001,
        T001E,
        T001F,
        T001G,
        T001S,
        *T001S,
        T003T,
        T005T,
        T074T,
        TBSL,
        TSP01,
        TSP03,

*-------Adressaufbereitung----------------------------------------------
        ADRS,
        SADR,
        BKADR,
*        dkadr,
        RAADR,
        FIADR,
        ADRZE,
        FSABE,
        *FSABE,
*-------Sendemedium-----------------------------------------------------
        FINAA,

*-------Printeroptionen-------------------------------------------------
        ITCPO,
        ITCPP,
        ITCFX,                                              "N1119965
        PRI_PARAMS,

*-------Systemfelder----------------------------------------------------
        SSCRFIELDS,

*-------Select-Optionen Deckblatt---------------------------------------
        RALDB,

*-------Arbeitsfelder---------------------------------------------------
        RF130,
        *RF130,
        FAEDE,

*-------Zufallsauswahl--------------------------------------------------
        QF00,

*-------Sortierung------------------------------------------------------
        T021M,
        RF140V,
        RF140W,
        ADRC,
        ADR6.

*-----------------------------------------------------------------------
*       Datenfelder für den Report SAPF130K
*
*       Teil 1 : Einzelfelder
*       Teil 2 : Strukturen
*       Teil 3 : Interne Tabellen
*       Teil 4 : Konstanten
*       Teil 5 : Field-Symbols
*       Teil 6 : Select-Options und Parameter
*       Teil 7 : Field-Groups
*-----------------------------------------------------------------------
DATA : OPTIONS        TYPE ITCPO,
       L_OTF_DATA     LIKE ITCOO OCCURS 10,
       L_ASC_DATA     LIKE TLINE OCCURS 10,
       L_DOCS         LIKE DOCS  OCCURS 10,
       L_PDF_DATA     LIKE SOLISTI1 OCCURS 10,
       L_PDF_DATA1    LIKE SOLISTI1 OCCURS 10,
       L_BIN_FILESIZE TYPE I.
DATA :  RESULT      LIKE  ITCPP.
DATA: DOCDATA LIKE SOLISTI1  OCCURS  10,
      OBJHEAD LIKE SOLISTI1  OCCURS  1,
      OBJBIN1 LIKE SOLISTI1  OCCURS 10,
      OBJBIN  LIKE SOLISTI1  OCCURS 10.
DATA: LISTOBJECT LIKE ABAPLIST  OCCURS  1 .
DATA: DOC_CHNG LIKE SODOCCHGI1.
DATA RECLIST    LIKE SOMLRECI1  OCCURS  1 WITH HEADER LINE.

DATA:
  LR_STR  TYPE RANGE OF STRING,
  LWA_STR LIKE LINE OF LR_STR.
LWA_STR-SIGN = 'I'.
LWA_STR-OPTION = 'CP'.
LWA_STR-LOW = '*bluecross*'.
APPEND LWA_STR TO LR_STR.
DATA RECLIST_E    LIKE SOMLRECI1-RECEIVER  OCCURS  0 WITH HEADER LINE.
DATA MCOUNT TYPE I.
DATA : V_WERKS TYPE WERKS_D.
DATA : V_TEXT(70) TYPE C.
DATA: LTX LIKE T247-LTX.

DATA : USRID_LONG LIKE PA0105-USRID_LONG.
DATA : W_USRID_LONG TYPE PA0105-USRID_LONG.
DATA RIGHE_ATTACHMENT TYPE I.
DATA RIGHE_TESTO TYPE I.
DATA TAB_LINES TYPE I.
DATA  BEGIN OF OBJPACK OCCURS 0 .
        INCLUDE STRUCTURE  SOPCKLSTI1.
DATA END OF OBJPACK.

DATA: IT_ADR6 TYPE TABLE OF ADR6    WITH HEADER LINE,
      WA_ADR6 TYPE ADR6.

DATA : BEGIN OF RITEXT1 OCCURS 0.
*   INCLUDE STRUCTURE SOLISTI1.
         INCLUDE STRUCTURE TLINE.
       DATA : END OF RITEXT1.

DATA: W_ITEXT3(135) TYPE C,
      R11(1200)     TYPE C.

DATA BEGIN OF OBJTXT OCCURS 0.
        INCLUDE STRUCTURE SOLISTI1.
DATA END OF OBJTXT.
DATA: V_MSG(125) TYPE C.
DATA : IT_ZDSMTER1 TYPE TABLE OF ZDSMTER,
       WA_ZDSMTER1 TYPE ZDSMTER.
DATA : MSG       TYPE STRING,
       WA_D1(10) TYPE C,
       WA_D2(10) TYPE C.
*-----------------------------------------------------------------------
*       Teil 1 : Einzelfelder
*-----------------------------------------------------------------------
DATA : BEGIN OF DKADR.
         INCLUDE STRUCTURE ADRC.
* INCLUDE STRUCTURE DKADR.
         DATA : EIKTO TYPE DKADR-EIKTO,
         ZSABE TYPE DKADR-ZSABE,
         LAND1 TYPE DKADR-LAND1,
         STRAS TYPE DKADR-STRAS,
         PSTLZ TYPE DKADR-PSTLZ,
         KONTO TYPE DKADR-KONTO,
         ANRED TYPE DKADR-ANRED,
         ORT01 TYPE DKADR-ORT01,
         ORT02 TYPE DKADR-ORT02,
         PSTL2 TYPE DKADR-PSTL2,
         PFACH TYPE DKADR-PFACH,
         PFORT TYPE DKADR-PFORT,
         REGIO TYPE DKADR-REGIO,
         INLND TYPE DKADR-INLND.
DATA : END OF DKADR.

DATA: BEWEGUNG(1)  TYPE C,             "Flag für Konto mit  Bewegung
      EXTRACT(1)   TYPE C,             "Flag für Datenextract
      NEGCHECK(1)  TYPE C,             "Flag für neg. Ausgang von Checks
      NEGBERCH(1)  TYPE C,             "Flag für neg. Berechtig. Check
      POSCHECK(1)  TYPE C,             "Flag für pos. Ausgang von Checks
      FPOCHECK(1)  TYPE C,             "Flag für BSIK-Satz gefunden
      KCHECKUZ(1)  TYPE C,             "Kein Umsatzcheck über LFC1 und
      "LFC3 bei Zentralen
      ZENTCHECK(1) TYPE C,             "Check ob Konto Zentrale ist
      FILICHECK(1) TYPE C,             "Check ob Konto filiale  ist
      NCHECKSO(1)  TYPE C,             "Flag für neg. Ausgang von Checks
      NCHECKUZ(1)  TYPE C,             "Flag für neg. Ausgang von Checks
*     NCHECKUK(1)  TYPE C,             "Flag für neg. Ausgang von Checks
      NULLSAZF(1)  TYPE C,             "Flag für Nullsaldo Zent./Fili.
      XOPEN(1)     TYPE C,             "Flag für Formulareröffnung
      XSTART(1)    TYPE C,             "Flag für Formularstart
      XSTART2(1)   TYPE C,             "Flag für Formularstart
      XSTART3(1)   TYPE C,             "Flag für Formularstart
      XSTART4(1)   TYPE C,             "Flag für Formularstart
      XSTART5(1)   TYPE C,             "Flag für Formularstart
      XSTART6(1)   TYPE C,             "Flag für Formularstart
      XKNID(1)     TYPE C,             "Flag für Open Form
      FLPROTECT(1) TYPE C,             "Flag für Seitenüberlauf
      FLBELEG(1)   TYPE C,             "Flag für Belegselektion
      FLSTAMM(1)   TYPE C,             "Flag für Stammextract
      KEINEXTR(1)  TYPE C,             "Flag für Extrakt von Teilnullsal
      FLZENTRAL(1) TYPE C,             "Flag für Zentrale mit Filiale
      FLDIREKT(1)  TYPE C,             "Flag für dir. Buchung Filiale
      FLDIRKOR(1)  TYPE C,             "Flag für dir. Korrep. Filiale
      FLFILDZV(1)  TYPE C,             "Flag für dezentralver. Filiale
      FLZENTCH(1)  TYPE C,             "Flag für check Zentrale
      FLFILICH(1)  TYPE C,             "Flag für check Filiale
      FLNULLSA(1)  TYPE C,             "Flag für Nullsaldo Bestätigung
      FLCPDEND(1)  TYPE C,             "Flag für Ende eines CPD-Konto's
      FLAS(1)      TYPE C,             "Flag für Anschreiben
*     FLZENVER(1)  TYPE C,             "Flag für zentrale Verarbeitung
      FLUNTTYP     LIKE RF130-UNTTYP,  "Feld für Zentralen/Filialen
      FLUNTTYP2    LIKE RF130-UNTTYP,  "Feld für Zentralen/Filialen
      FLHBSIK(1)   TYPE C,             "Feld Teilauswahl
      FLSPRAS(1)   TYPE C,             "Flag für Ausgabesprache
      FLKFORM(1)   TYPE C,             "Flag für Form. an KREDitor
*     FLREFBL(1)   TYPE C,             "Flag für Referenzbelnr gefüllt
      BLBEARB(1)   TYPE C,             "Flag für Bearbeitung  CpD-Beleg
      ENDE(1)      TYPE C,             "Flag Ende CpD-Konto-Bearbeitung
      PRINT(1)     TYPE C,             "flag für Print
      SATZCPDK(1)  TYPE C,             "Flag für neuen CPD-Lief.
      SATZFILI(1)  TYPE C,             "Flag für neue  Filiale
      AUSGABE(1)   TYPE C,             "Flag für Ausgabe Errorliste
      KFAUSGAB(1)  TYPE C,             "Flag für Ausgabe Errorliste
      FLFBUKRS(1)  TYPE C,             "Flag für Ausgabe Errorliste
      SORTERR(1)   TYPE C,             "flag für Sortierung von Fehlern
      UEB1ERR(1)   TYPE C,             "Flag für Überschrift von Fehlern
      UEB2ERR(1)   TYPE C,             "Flag für Überschrift von Fehlern
      UEB3ERR(1)   TYPE C,             "Flag für Überschrift von Fehlern
      UEB4ERR(1)   TYPE C,             "Flag für Überschrift von Fehlern
      FORMA(1)     TYPE C,             "Flag für Formular
      XPROT(1)     TYPE C,             "Flag für protect
      XBRIEF(1)    TYPE C,             "Flag für ausgegebene Schreiben

      FOUND(1)     TYPE C,             "Flag Formular gefunden
      OLDFORM(1)   TYPE C,             "Flag Formular alt

      EREIGNIS(4)  TYPE C,             "Ereignis für die Textverarbeit.
      DDEST        LIKE ITCPO-TDDEST,     "Hilfsfeld für Drucker
      PLIST        LIKE PRI_PARAMS-PLIST, "Hilfsfeld für Drucker
      DASET        LIKE ITCPO-TDDATASET,  "Hilfsfeld für Datasetname
      FORM         LIKE T001F-FORNR,      "Hilfsfeld für Messages
*     VORFORM      LIKE T001F-FORNR,      "Hilfsfeld für Messages
      WINDOW       LIKE RSSCF-TDELEMENT,  "Hilfsfeld für Messages
      FTEXT        LIKE RF130-TEXTE,      "Hilfsfeld für Messages
      STARTPAGE    LIKE ITCTA-TDFIRSTPAG, "Hilfsfeld für Messages
*     VORPAGE      LIKE ITCTA-TDFIRSTPAG, "Hilfsfeld für Messages
      NOZENT       LIKE LFA1-LIFNR,       "Hilfsfeld für Messages
      MBUKRS       LIKE LFB1-BUKRS,       "Hilfsfeld für Messages
      MFILIA       LIKE LFA1-LIFNR,       "Hilfsfeld für Messages
      FLFLIST      TYPE C,                "Hilfsfeld für Messages

      KBSIGN       TYPE  C,               "Hilfsfeld für Selection

      AKTGJAHR     LIKE BSIK-GJAHR,    "Hilfsfeld Eingabeprüfung

      LANGUAGE     LIKE LFA1-SPRAS,    "Hilfsfeld Korrespondenzsprache
      LANGUAGE2    LIKE LFA1-SPRAS,    "Hilfsfeld Korrespondenzsprache

      LAENGEP1(80) TYPE C,             "Hilfsfeld Textlängenprüfung
      LAENGEP2(80) TYPE C,             "Hilfsfeld Textlängenprüfung

      COMMIT_C(4)  TYPE N,             "count für Commit
      COMMIT_M(4)  TYPE N VALUE '20',  "max. Anzahl bis Commit
      TEILAUSW     LIKE RF130-TAUSD,   "count Teilauswahl
      LINECOUNT(8) TYPE P,             "count Zeile einer internen Tab
      COUNT(8)     TYPE P,             "count
      COUNT2(8)    TYPE P,             "count für Zeichen in String
      COUNT3(8)    TYPE P,             "count für Fehler
      COUNT4(8)    TYPE P,             "count für Fehler
      COUNT5(8)    TYPE P,             "count für Fehler
      COUNT6(8)    TYPE P,             "count für Fehler
      COUNTL(8)    TYPE P,             "count für loops
      COUNTFO(8)   TYPE P,             "count für Anschreiben Formulare
      LAENGE(8)    TYPE P,             "Länge eines Feldes
      REFE1(8)     TYPE P,             "Rechenfelder
      REFE2(8)     TYPE P,
*     REFE3(8)     TYPE P,

      INDEX        LIKE SY-TABIX,
      INDEX2       LIKE SY-TABIX,
      INDEX3       LIKE SY-TABIX,
      INDEXS       LIKE SY-TABIX,

      CHECK        TYPE P,             "Felder für Salden- und
      CHECK2(16)   TYPE C,             "Umsatzcheck

      SORTD1(16)   TYPE C,             "Dummy Sortierfelder
      SORTS1(16)   TYPE C,             "Sortierfelder Stammsatz
      SORTS2(16)   TYPE C,
      SORTS3(16)   TYPE C,
      SORTS4(16)   TYPE C,
      SORTS5(16)   TYPE C,
      SORTS6(16)   TYPE C,
      SORTS7(16)   TYPE C,
      SORTS8(16)   TYPE C,
      SORTSP(1)    TYPE C,             "Sortierung Stamm vor Posten
      SORTP1(16)   TYPE C,             "Sortierfelder Posten
      SORTP2(16)   TYPE C,
      SORTP3(16)   TYPE C,
      SORTP4(16)   TYPE C,
      SORTP5(16)   TYPE C,
      SORTP6(16)   TYPE C,
      SORTP7(16)   TYPE C,
* Felder für die Sortierung nach Belegsbuchungskreisen bei Posten
      SORTP8(18)   TYPE C,
      BBUKR        TYPE BUKRS,

      HDLAND1      LIKE LFA1-LAND1,     "Headerfeld bei Extrakt
      HDREGIO      LIKE LFA1-REGIO,     "Headerfeld bei Extrakt
      HDPSTL2      LIKE LFA1-PSTL2,     "Headerfeld bei Extrakt
      HDPSTLZ      LIKE LFA1-PSTLZ,     "Headerfeld bei Extrakt
      HDORT01      LIKE LFA1-ORT01,     "Headerfeld bei Extrakt
      DUMMY(1)     TYPE C,              "Headerfeld bei Extrakt
      ZENFILEX     LIKE LFA1-LIFNR,     "Feld bei Extrakt

      MOUGJU(6)    TYPE C,              "Monat und Gjahr Umsatz
      MONAT(2)     TYPE N,              "Count für Geschäftsper. LFC1
      HUMXXS       LIKE LFC1-UM01S,     "Hilfsfelder für Summation
      HUMXXH       LIKE LFC1-UM01H,     "       "
      HUMXXU       LIKE LFC1-UM01U,     "       "
      ESALD        LIKE RF130-SALDO,   "Gesamtsaldo Endsumme
      ESALDN       LIKE RF130-SALDO,   "Gesamtsaldo Endsumme negativ
      ESALDP       LIKE RF130-SALDO,   "Gesamtsaldo Endsumme positiv
      HWSALD       LIKE RF130-SALDO,   "Hauswährungssaldo eines KRED.
      HWSALDCP     LIKE RF130-SALDO,   "Hauswährungssaldo eines cpd-Kont
      DUMSATZ      LIKE RF130-UMSATZ,  "Umsatz
      SALDCHECK    LIKE RF130-GSALDD,
      PROZENT(8)   TYPE P DECIMALS 2,

      HBSIKLINE(6) TYPE N  VALUE '000000',  "Lines d.int. Tab. HBSIK

      GSLINES(6)   TYPE N  VALUE '000000',  "Lines d.int. Tab.f.gsaldod

      ULINES(6)    TYPE N  VALUE '000000',  "Lines d.int. Tab.f.umsatz
      UGLINES(6)   TYPE N  VALUE '000000',  "Lines d. int. Tab.f.umougj

      UKLINES(6)   TYPE N  VALUE '000000',  "Lines d. int. Tab.KD_umskz

      ERRLINE1(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. err_*

      ZFLINES(6)   TYPE N  VALUE '000000',  "Lines  int. Tab. zentufil
      FZLINES(6)   TYPE N  VALUE '000000',  "Lines  int. Tab. filuzent
      FILINES(6)   TYPE N  VALUE '000000',  "Lines  int. Tab. filialen
      ZELINES(6)   TYPE N  VALUE '000000',  "Lines  int. Tab. zentralen
      FBLINES(6)   TYPE N  VALUE '000000',  "Lines  int. Tab. fbukrs2
      FILLINES(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. filsal
      ZENLINES(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. zensal
      UKZLINES(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. sumskw
      GESLINES(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. gsaldo
      ENDLINES(6)  TYPE N  VALUE '000000',  "Lines d. int. Tab. endsumme

      LILINES(6)   TYPE N  VALUE '000000',  "Lines d. int. Tab. f. Index

      KONTONUM(10) TYPE N.

*-------SAVE-FELDER ----------------------------------------------------
DATA: SAVE_LIFNR    LIKE LFA1-LIFNR,
      SAVE2_LIFNR   LIKE LFA1-LIFNR,
      SAVE_ZENTRALE LIKE LFA1-LIFNR,
      SAVE2_ZENTRAL LIKE LFA1-LIFNR,
      SAVE3_ZENTRAL LIKE LFA1-LIFNR,
      SAVE_FILIALE  LIKE  *LFA1-LIFNR,
      SAVE2_FILIALE LIKE  *LFA1-LIFNR,
      SAVE3_FILIALE LIKE  *LFA1-LIFNR,
      SAVE4_FILIALE LIKE  *LFA1-LIFNR,
      SAVE5_FILIALE LIKE  *LFA1-LIFNR,
      SAVE6_FILIALE LIKE  *LFA1-LIFNR,
      SAVE_BUKRS    LIKE LFB1-BUKRS,
      SAVE2_BUKRS   LIKE LFB1-BUKRS,
      SAVE3_BUKRS   LIKE LFB1-BUKRS,
      SAVE4_BUKRS   LIKE LFB1-BUKRS,
      SAVE5_BUKRS   LIKE LFB1-BUKRS,
      SAVE6_BUKRS   LIKE LFB1-BUKRS,
      SAVE7_BUKRS   LIKE LFB1-BUKRS,
      SAVE8_BUKRS   LIKE LFB1-BUKRS,
      SAVE_GJAHR    LIKE LFC1-GJAHR,
      SAVE_BELNR    LIKE BSIK-BELNR,
      SAVE_BUZEI    LIKE BSIK-BUZEI,
      SAVE_GSBER    LIKE BSIK-GSBER,
      SAVE_SUBRC    LIKE SY-SUBRC,
      SAVE2_SUBRC   LIKE SY-SUBRC,
      SAVE_KONTO    LIKE LFA1-LIFNR,
      SAVE_CPDEMPFG LIKE BSEC-EMPFG,
      SAVE_EMPFG    LIKE BSEC-EMPFG,
      SAVE2_EMPFG   LIKE BSEC-EMPFG,
      SAVE_UNTTYP   LIKE RF130-UNTTYP,
      SAVE_BUSAB    LIKE LFB1-BUSAB,
      SAVE_UMSKZ    LIKE BSEG-UMSKZ.

*-------SAVE-FELDER für  Adressen und Formulare-------------------------
DATA: SAVE_BKADRNR  LIKE T001E-ADRNR,
      SAVE_RAADRNR  LIKE T001E-ADRNR,
      SAVE_BKNATIO  LIKE T001E-NATIO,
      SAVE_RANATIO  LIKE T001E-NATIO,

      SAVE_FORNR    LIKE T001F-FORNR,
      SAVE_LISTFORM LIKE T001F-FORNR,
      SAVE_RESUFORM LIKE T001F-FORNR,
      SAVE_ERROFORM LIKE T001F-FORNR,
      SAVE_FORMTYP  LIKE FLKFORM,

      SAVE_ASTXTKO  LIKE T001G-TXTKO,
      SAVE_ASTXTFU  LIKE T001G-TXTFU,
      SAVE_ASTXTUN  LIKE T001G-TXTUN,
      SAVE_ASTXTAB  LIKE T001G-TXTAB,

      SAVE_LANGU    LIKE T001-SPRAS.

DATA: ALW_WAERS     LIKE BSIK-WAERS.
DATA: PCC_WAERS     LIKE BSIK-WAERS.
*-------FELDER für  Zugallsauswahl--------------------------------------
DATA: GELESENE_SAETZE LIKE QF00-RAN_INT.
DATA: AUSTAUSCH_INDEX LIKE QF00-RAN_INT.

*-------FELDER für  Sortierung -----------------------------------------
DATA: SORTK1(18)    TYPE C.
DATA: SORTK2(18)    TYPE C.
DATA: SORTK3(18)    TYPE C.
DATA: SORTK4(18)    TYPE C.
DATA: SORTK5(18)    TYPE C.
DATA: HSORTK1(18)    TYPE C.
DATA: HSORTK2(18)    TYPE C.
DATA: HSORTK3(18)    TYPE C.
DATA: HSORTK4(18)    TYPE C.
DATA: HSORTK5(18)    TYPE C.
DATA: SSORTK1(18)    TYPE C.
DATA: SSORTK2(18)    TYPE C.
DATA: SSORTK3(18)    TYPE C.
DATA: SSORTK4(18)    TYPE C.
DATA: SSORTK5(18)    TYPE C.

DATA: SORTE1(18)    TYPE C.
DATA: SORTE2(18)    TYPE C.
DATA: SORTE3(18)    TYPE C.
DATA: SORTE4(18)    TYPE C.
DATA: SORTE5(18)    TYPE C.

DATA: SAVE_SORTVK   LIKE RFPDO1-KORDVARK.
DATA: SAVE_SORTVP   LIKE RFPDO1-KORDVARP.
DATA: HPUMSK(1)     TYPE N.
DATA: XUMSKZ        TYPE C.
DATA: G_HPBUKR TYPE N,
      G_XBUKR  TYPE C.

*-------FELDER für  zeitmessung-----------------------------------------
DATA: TIME    TYPE P,
      TIME1   TYPE P,
      TIME2   TYPE P,
      TIME3   TYPE P,
      TIME4   TYPE P,
      TIME5   TYPE P,
      TIME6   TYPE P,
      TIME7   TYPE P,
      LOOPCNT TYPE P,
      OPCNT   TYPE P.

*DATA: Xsubc(1)      TYPE C.                   "Flag ALW
DATA: FLDLINES      TYPE I.

*-------Internet--------------------------------------------------------
DATA:   X_SENT_TO_ALL LIKE SONV-FLAG.
DATA:   DOC_SIZE(12) TYPE C.

DATA:   HFELD(500) TYPE C.
DATA:   OFF1       TYPE P.
DATA:   FLE1(2)    TYPE P.
DATA:   FLE2(2)    TYPE P.
DATA:   HTABIX     LIKE SY-TABIX.

DATA:   HPROFIL      LIKE SOPRD.

DATA:   HFORMAT(10)  TYPE C.

DATA: DOCUMENT_TYPE LIKE SOODK-OBJTP.
DATA: LINECNT      TYPE P.

DATA:   HANSWER      TYPE C.          "Hilfsfeld
DATA:   HTDDEVICE    LIKE ITCPP-TDDEVICE.
DATA:   HDIALOG      TYPE C.
DATA:   HLTLINES     TYPE I.
DATA:   HKORA(50)    TYPE C.                                "N971204

*-------interne Tabelle Internet----------------------------------------
DATA:   BEGIN OF HOTFDATA OCCURS 10.
          INCLUDE STRUCTURE ITCOO.
        DATA:   END   OF HOTFDATA.

DATA:   BEGIN OF LT_SOLIX OCCURS 0.
          INCLUDE STRUCTURE SOLIX.
        DATA:   END OF LT_SOLIX.

*-SO_OBJECT_SEND
DATA:   BEGIN OF X_OBJECT_HD_CHANGE.
          INCLUDE STRUCTURE SOOD1.
        DATA:   END OF X_OBJECT_HD_CHANGE.

DATA:   BEGIN OF X_OBJCONT OCCURS 0.
          INCLUDE STRUCTURE SOLI.
        DATA:   END OF X_OBJCONT.

DATA: BEGIN OF X_OBJHEAD OCCURS 1.
        INCLUDE STRUCTURE SOLI.
      DATA: END   OF X_OBJHEAD.

DATA:   BEGIN OF X_RECEIVERS OCCURS 0.
          INCLUDE STRUCTURE SOOS1.
        DATA:   END OF X_RECEIVERS.

*-----------------------------------------------------------------------
*       Teil 2 : Strukturen
*-----------------------------------------------------------------------

DATA: SELECTION     LIKE ADDR1_SEL,
      ADDRESS_VALUE LIKE ADDR1_VAL.

*-------Structuren für Erzeugung BSEGH und BSEGA-----------------------
*-------analog BSEGH und BSEGA bei log. DAtenbank DDF-------------------

DATA: BEGIN OF BSEGI.
        INCLUDE STRUCTURE BSEGH.
      DATA: END   OF BSEGI.

*-------Hilfsstruktur für Extrakt von Daten-----------------------------
DATA: BEGIN OF HTABANF1,
        EMPFG LIKE BSEC-EMPFG,
        UNTYP LIKE RF130-UNTTYP,
*       ZVERA   LIKE FLZENVER,
      END   OF HTABANF1.

DATA: BEGIN OF HBSEC,
        NAME1 LIKE BSEC-NAME1,
        NAME2 LIKE BSEC-NAME2,
        NAME3 LIKE BSEC-NAME3,
        NAME4 LIKE BSEC-NAME4,
        PSTLZ LIKE BSEC-PSTLZ,
        ORT01 LIKE BSEC-ORT01,
        LAND1 LIKE BSEC-LAND1,
        STRAS LIKE BSEC-STRAS,
        PFACH LIKE BSEC-PFACH,
        PSTL2 LIKE BSEC-PSTL2,
        REGIO LIKE BSEC-REGIO,
        SPRA2 LIKE BSEC-SPRAS,                "Sprache CPD-Kunde
        SPRAS LIKE LFA1-SPRAS,
        ADRNR LIKE BSEC-ADRNR,
      END   OF HBSEC.

DATA: BEGIN OF HTABEND1,
        DMSHB   LIKE BSEGA-DMSHB,
        WRSHB   LIKE BSEGA-WRSHB,
        NETDT   LIKE BSEGA-NETDT,
        BELEGNU LIKE RF130-BELEGNUM,
        NULLSAL LIKE RF130-NULLSALD,
        NULLSA2 LIKE RF130-NULLSALD,
      END   OF HTABEND1.

DATA: BEGIN OF HBSIKH.
        INCLUDE STRUCTURE HTABANF1.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HBSEC.
        INCLUDE STRUCTURE HTABEND1.
      DATA: END   OF HBSIKH.

DATA: H_ARCHIVE_INDEX  LIKE TOA_DARA,
      H_ARCHIVE_PARAMS LIKE ARC_PARAMS.

*-----------------------------------------------------------------------
*       Teil 3 : Interne Tabellen
*-----------------------------------------------------------------------

*-------CPD-Lieferanten-------------------------------------------------
DATA: BEGIN OF CPDKUNDEN OCCURS 50,
        LIFNR  LIKE LFA1-LIFNR,
        SORTK1 LIKE SORTK1,
        SORTK2 LIKE SORTK2,
        SORTK3 LIKE SORTK3,
        SORTK4 LIKE SORTK4,
        SORTK5 LIKE SORTK5,
      END OF CPDKUNDEN.

*-------Zentralen-------------------------------------------------------
DATA: BEGIN OF ZENTRALEN OCCURS 50,
        LIFNR LIKE LFA1-LIFNR,
        ANRED LIKE LFA1-ANRED,
        NAME1 LIKE LFA1-NAME1,
        NAME2 LIKE LFA1-NAME2,
        NAME3 LIKE LFA1-NAME3,
        NAME4 LIKE LFA1-NAME4,
        STRAS LIKE LFA1-STRAS,
        PFACH LIKE LFA1-PFACH,
        PSTL2 LIKE LFA1-PSTL2,
        PFORT LIKE LFA1-PFORT,
        LAND1 LIKE LFA1-LAND1,
        PSTLZ LIKE LFA1-PSTLZ,
        ORT01 LIKE LFA1-ORT01,
        ORT02 LIKE LFA1-ORT02,
        REGIO LIKE LFA1-REGIO,
        EIKTO LIKE LFB1-EIKTO,
        BUSAB LIKE LFB1-BUSAB,
        ZSABE LIKE LFB1-ZSABE,
        SPRAS LIKE LFA1-SPRAS,
      END OF ZENTRALEN.

*-------Liste von Zentralen---------------------------------------------
DATA: BEGIN OF ZENTRALENL OCCURS 100,
        BUKRS    LIKE LFB1-BUKRS,
        KONTO    LIKE LFA1-LIFNR,
        FILIALE  LIKE LFA1-LIFNR,
        XDEZV    LIKE LFB1-XDEZV,
        BEARB,                                   "Status der Bearbeitung
        NEGCHECK,                                "Negativer Check
        NULLSALD,                                "Nullsaldo
*       KBEWEG,                                  "Keine Bewegung
        NO,
      END OF ZENTRALENL.

*-------Hilfsliste der ausgesonderten Zentralen-------------------------
*ATA: BEGIN OF ZENTRALENN OCCURS 100,
*       BUKRS   LIKE LFB1-BUKRS,
*       LIFNR   LIKE LFA1-LIFNR,
*       FILIALE LIKE LFA1-LIFNR,
*     END OF ZENTRALENN.

*-------Liste von Zentralen und Filialen--------------------------------
DATA: BEGIN OF ZENTUFILL OCCURS 100,
        BUKRS    LIKE LFB1-BUKRS,
        ZENTRALE LIKE LFA1-LIFNR,
        FILIALE  LIKE LFA1-LIFNR,
      END OF ZENTUFILL.

*-------Filialen--------------------------------------------------------
DATA: BEGIN OF FILIALEN OCCURS 50,
        LIFNR LIKE LFA1-LIFNR,
        ANRED LIKE LFA1-ANRED,
        NAME1 LIKE LFA1-NAME1,
        NAME2 LIKE LFA1-NAME2,
        NAME3 LIKE LFA1-NAME3,
        NAME4 LIKE LFA1-NAME4,
        STRAS LIKE LFA1-STRAS,
        PFACH LIKE LFA1-PFACH,
        PSTL2 LIKE LFA1-PSTL2,
        PFORT LIKE LFA1-PFORT,
        LAND1 LIKE LFA1-LAND1,
        PSTLZ LIKE LFA1-PSTLZ,
        ORT01 LIKE LFA1-ORT01,
        ORT02 LIKE LFA1-ORT02,
        REGIO LIKE LFA1-REGIO,
        EIKTO LIKE LFB1-EIKTO,
        BUSAB LIKE LFB1-BUSAB,
        ZSABE LIKE LFB1-ZSABE,
        SPRAS LIKE LFA1-SPRAS,
      END OF FILIALEN.

*-------Liste der möglichen Filialen für einen Lauf--------------------
DATA: BEGIN OF FILIALENL OCCURS 50,
        BUKRS    LIKE LFB1-BUKRS,
        KONTO    LIKE LFA1-LIFNR,
        ZENTRALE LIKE LFA1-LIFNR,
        XDEZV    LIKE LFB1-XDEZV,
        BEARB,                                   "Bearbeitungskennz.
        NEGCHECK,                                "Neg. Check
        NULLSALD,                                "Nullsaldo
*       KBEWEG,                                  "Keine Bewegung
      END OF FILIALENL.

*-------Hilfsliste der Ausgesonderten Filialen-------------------------
*ATA: BEGIN OF FILIALENN OCCURS 50,
*       BUKRS    LIKE LFB1-BUKRS,
*       LIFNR    LIKE LFA1-LIFNR,
*       ZENTRALE LIKE LFA1-LIFNR,
*     END OF FILIALENN.

*-------Tabelle zur Zwischenablage von Belegdaten von dezentral---------
*-------zu verarbeitenden Filialen--------------------------------------
DATA: BEGIN OF HTABANF2,
        FILIALE  LIKE  LFA1-KUNNR,
        ZENTRALE LIKE  LFA1-KUNNR,
        DIREKT   LIKE  FLDIREKT,
        BEARB,
      END   OF HTABANF2.

DATA: BEGIN OF HTABEND2,
        DMSHB   LIKE BSEGA-DMSHB,
        WRSHB   LIKE BSEGA-WRSHB,
        NETDT   LIKE BSEGA-NETDT,
        NULLSAL LIKE RF130-NULLSALD,
      END   OF HTABEND2.

DATA: BEGIN OF FILUZENT OCCURS 50.
        INCLUDE STRUCTURE HTABANF2.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HTABEND2.
      DATA: END OF FILUZENT.

*-------Tabelle zur Aussonderung einer dezentral zu verarbeitenden------
*-------Filiale für Checks und Abspeicherung----------------------------
DATA: BEGIN OF HTABANF3,
        FILIALE  LIKE  LFA1-KUNNR,
        ZENTRALE LIKE  LFA1-KUNNR,
        DIREKT   LIKE  FLDIREKT,
      END   OF HTABANF3.

DATA: BEGIN OF HTABEND3,
        DMSHB   LIKE BSEGA-DMSHB,
        WRSHB   LIKE BSEGA-WRSHB,
        NETDT   LIKE BSEGA-NETDT,
        NULLSAL LIKE RF130-NULLSALD,
        NULLSA2 LIKE RF130-NULLSALD,
      END   OF HTABEND3.

DATA: BEGIN OF FILUZENTH OCCURS 50.
        INCLUDE STRUCTURE HTABANF3.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HTABEND3.
      DATA: END OF FILUZENTH.

*-------Tabelle zur Zwischenablage von Belegdaten von Zentralen---------
*-------und zentral zu verarbeitenden Filialen--------------------------
DATA: BEGIN OF HTABANF4,
        ZENTRALE LIKE  LFA1-KUNNR,
        FILIALE  LIKE  LFA1-KUNNR,
      END   OF HTABANF4.

DATA: BEGIN OF ZENTUFIL OCCURS 50.
        INCLUDE STRUCTURE HTABANF4.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HTABEND2.
      DATA: END OF ZENTUFIL.

*-------filLFa1 (Filialdaten für Cecks)---------------------------------
DATA: BEGIN OF FILLFA1 OCCURS 10.
        INCLUDE STRUCTURE LFA1.
      DATA: END OF FILLFA1.

*-------filLFb1 (Filialdaten für Cecks)---------------------------------
DATA: BEGIN OF FILLFB1 OCCURS 10.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF FILLFB1.

*-------zenLFa1 (Daten von Zentralen für Sicherung)--------------------
DATA: BEGIN OF ZENLFA1 OCCURS 10.
        INCLUDE STRUCTURE LFA1.
      DATA: END OF ZENLFA1.

*-------zenLFb1 (Daten von Zentralen für Sicherung)---------------------
DATA: BEGIN OF ZENLFB1 OCCURS 10.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF ZENLFB1.

*-------saldo für ein Umsatzkennzeichen für einen Lieferanten oder -----
*-------Filiale unterteilt nach Währungen-------------------------------
DATA: BEGIN OF SUMSKW OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF SUMSKW.
DATA: BEGIN OF SUMSKWE OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF SUMSKWE.

* saldo für einen BelegsBukrs für einen Lieferanten oder Filiale bei
* Konzernversion ohne Einzelanforderung unterteilt nach Währungen
DATA: BEGIN OF GT_SUM_BBUKR OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF GT_SUM_BBUKR.

DATA: BEGIN OF GT_SUM_BBUKRE OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF GT_SUM_BBUKRE.

*-------saldo für ein Umsatzkennzeichen für eine Zentrale---------------
*-------oder Filialen die dezentral Verarbeitung aufweisen--------------
*-------unterteilt nach Währungen---------------------------------------
*ATA: BEGIN OF SUMSKZW OCCURS 10,
*       UMSKZ      LIKE BSIK-UMSKZ,
*       WAERS      LIKE BSIK-WAERS,
*       HWBETR(8)  TYPE P,
*       FWBETR(8)  TYPE P,
**      SALDO      LIKE RF130-SALDO,
*     END OF SUMSKZW.

*-------saldo für einen Reportlauf am Ende der Abstimmliste-------------
*-------unterteilt nach Währungen---------------------------------------
DATA: BEGIN OF ENDSUMME OCCURS 10,
        WAERS  LIKE RF130-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
        SALDO  LIKE RF130-SALDO,
      END OF ENDSUMME.
DATA: BEGIN OF ENDSUMMEE OCCURS 10,
        WAERS  LIKE RF130-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
        SALDO  LIKE RF130-SALDO,
      END OF ENDSUMMEE.

*-------Gesamtsaldo für einen KREDitor bzw. eine Zentrale mit Filialen--
*-------unterteilt nach Währungen---------------------------------------
DATA: BEGIN OF GSALDO OCCURS 10,
        HWAER  LIKE BSIK-WAERS,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF GSALDO.
DATA: BEGIN OF GSALDOE OCCURS 10,
        HWAER  LIKE BSIK-WAERS,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF GSALDOE.

*-------Gesamtsaldo für einer Filiale ----------------------------------
*-------unterteilt nach Währungen---------------------------------------
DATA: BEGIN OF FILSAL OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF FILSAL.
DATA: BEGIN OF FILSALE OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF FILSALE.

*-------Gesamtsaldo für eine Zentrale allein----------------------------
*-------unterteilt nach Währungen---------------------------------------
DATA: BEGIN OF ZENSAL OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF ZENSAL.
DATA: BEGIN OF ZENSALE OCCURS 10,
        WAERS  LIKE BSIK-WAERS,
        HWBETR LIKE RF130-SALDO,
        FWBETR LIKE RF130-SALDO,
      END OF ZENSALE.

*-------Abstimmliste----------------------------------------------------
DATA: BEGIN OF ABSTLI OCCURS 100,
        BUKRS      LIKE LFB1-BUKRS,
        KONTO      LIKE LFA1-LIFNR,          "Lieferant bzw. Zentrale
        ZENTRALE   LIKE LFA1-LIFNR,          "Filiale
        FILIALE    LIKE LFA1-LIFNR,          "Filiale
        CPDKUNDE   LIKE BSEC-EMPFG,          "CPD-Lieferant
        FLGSALD(1) TYPE C,                   "Ges.saldo vor restl. Daten
        NAME1Z     LIKE LFA1-NAME1,          "Lief. bzw. Zentrale/dezv.
        LAND1Z     LIKE LFA1-LAND1,          "Filiale
        PSTLZZ     LIKE LFA1-PSTLZ,
        ORT01Z     LIKE LFA1-ORT01,
        REGIOZ     LIKE LFA1-REGIO,
        NAME1K     LIKE LFA1-NAME1,          "Filiale/Zentrale
        LAND1K     LIKE LFA1-LAND1,
        PSTLZK     LIKE LFA1-PSTLZ,
        ORT01K     LIKE LFA1-ORT01,
        REGIOK     LIKE LFA1-REGIO,
        NAME1C     LIKE LFA1-NAME1,          "CPD-Lieferant
        LAND1C     LIKE LFA1-LAND1,
        PSTLZC     LIKE LFA1-PSTLZ,
        ORT01C     LIKE LFA1-ORT01,
        REGIOC     LIKE LFA1-REGIO,
        HWAER      LIKE T001-WAERS,         "Hauswährung
        WAERS      LIKE T001-WAERS,         "Belegwährung
        HWBETR     LIKE RF130-SALDO,
        FWBETR     LIKE RF130-SALDO,
        GSALDO     LIKE RF130-SALDO,
        UNTYP      LIKE RF130-UNTTYP,        "Debi./Kred.typ
        FLZEN(1)   TYPE C,                   "Flag Zentrale
      END OF ABSTLI.

*-------Hilfstabelle um BSIK und BSAK zu sichern------------------------
DATA: BEGIN OF HTABANF5,
        EMPFG   LIKE BSEC-EMPFG,
        BLBEARB,
        ZENTRAL LIKE FLZENTRAL,
      END   OF HTABANF5.

DATA: BEGIN OF HBSIK OCCURS 100.
        INCLUDE STRUCTURE HTABANF5.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HBSEC.
        INCLUDE STRUCTURE HTABEND2.
      DATA: END   OF HBSIK.

*-------Hilfstabelle um BSIK und BSAK zu sichern für CpD-Konten---------
*-------Auszug aus HBSIK für einen CpD-Lieferanten----------------------
DATA: BEGIN OF HTABANF6,
        EMPFG LIKE BSEC-EMPFG,
      END   OF HTABANF6.

DATA: BEGIN OF HBSIKCPD OCCURS 100.
        INCLUDE STRUCTURE HTABANF6.
        INCLUDE STRUCTURE BSIK.
        INCLUDE STRUCTURE HBSEC.
        INCLUDE STRUCTURE HTABEND2.
      DATA: END   OF HBSIKCPD.

*-------Hilfstabelle um die umsatzwirksamen Buchungschlüssel zu---------
*-------speichern für Umsatzcheck bei CPD-Konten------------------------
DATA: BEGIN OF UMSATZW OCCURS 50,
        BSCHL LIKE TBSL-BSCHL,
      END OF UMSATZW.

*-------Für Selection von Zentralen und Filialen------------------------
RANGES  SOZENFIL     FOR LFA1-LIFNR.

*-------Für Selection von "normalen" KREDitoren und CPD-Lieferanten-----
*-------oder Zentralen und Filialen-------------------------------------
RANGES  BUKRSSEL     FOR LFB1-BUKRS.

*-------Für Selection von Konten ohne Bewegung--------------------------
RANGES  KBWDT      FOR LFC1-GJAHR.

*-------Für Selection von Umsätze---------------------------------------
RANGES  GJAHRU     FOR LFC1-GJAHR.

*-------Für Selection von Umsätze---------------------------------------
RANGES  UMOUGJ     FOR MOUGJU.

*    Für Selection der Korrespondenzbuchungskreise
RANGES: GT_KBUKR FOR LFB1-BUKRS,
        GT_BBUKR FOR LFB1-BUKRS.

*-------Fehlertabellen--------------------------------------------------

*-------Fehler bei Buchungskreisen aufgetreten--------------------------
DATA: BEGIN OF FBUKRS OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
      END OF FBUKRS.

*-------Fehler bei Buchungskreisen ohne Daten aufgetreten---------------
DATA: BEGIN OF FBUKRS2 OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
      END OF FBUKRS2.

*-------Fehlertabellen für Berechtigungsprüfungen-----------------------
DATA: BEGIN OF ERR_AUTH_LFA1 OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
        LIFNR LIKE LFA1-LIFNR,
      END OF ERR_AUTH_LFA1.

DATA: BEGIN OF ERR_AUTH_LFB1 OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
        LIFNR LIKE LFA1-LIFNR,
      END OF ERR_AUTH_LFB1.

DATA: BEGIN OF ERR_AUTH_BUKRS OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
      END OF ERR_AUTH_BUKRS.

*-------Fehlertabellen für Formulare------------------------------------

DATA: BEGIN OF ERR_FORM OCCURS 10,
        BUKRS   LIKE LFB1-BUKRS,
        FORMTYP LIKE FLKFORM,
        SORT    LIKE SORTERR,
        FORM    LIKE FORM,
        STARTPA LIKE STARTPAGE,
        WINDOW  LIKE WINDOW,
        ELEMENT LIKE EREIGNIS,
        NOFORM  TYPE C,
        FTEXT   LIKE RF130-TEXTE,
      END OF ERR_FORM.

DATA: BEGIN OF ERR_FORM_LANGU1 OCCURS 10,
        BUKRS  LIKE LFB1-BUKRS,
        FORM   LIKE FORM,
        SORT   LIKE SORTERR,
        SPRASB LIKE T001-SPRAS,
        SPRASZ LIKE T001-SPRAS,
        SPRASK LIKE T001-SPRAS,
      END OF ERR_FORM_LANGU1.

DATA: BEGIN OF ERR_FORM_LANGU2 OCCURS 10,
        BUKRS  LIKE LFB1-BUKRS,
        FORM   LIKE FORM,
        SPRASZ LIKE T001-SPRAS,
        SPRASK LIKE T001-SPRAS,
        SPRASB LIKE T001-SPRAS,
      END OF ERR_FORM_LANGU2.

*-------Fehlertabellen für ATAB-Tabellen--------------------------------

DATA: BEGIN OF ERR_T001F OCCURS 0,
        BUKRS    LIKE T001F-BUKRS,
        PROGRAMM LIKE T001F-PROGRAMM,
        EVENT    LIKE T001F-EVENT,
        KOART    LIKE T001F-KOART,
      END OF ERR_T001F.

DATA: BEGIN OF ERR_T001G OCCURS 0,
        BUKRS    LIKE T001G-BUKRS,
        PROGRAMM LIKE T001G-PROGRAMM,
        TXTID    LIKE T001G-TXTID,
      END OF ERR_T001G.

DATA: BEGIN OF ERR_T001S OCCURS 0,
        BUKRS LIKE T001S-BUKRS,
        BUSAB LIKE T001S-BUSAB,
      END OF ERR_T001S.

DATA: BEGIN OF ERR_T003T OCCURS 0,
        BUKRS  LIKE LFB1-BUKRS,
        SORT   LIKE SORTERR,
        BLART  LIKE T003T-BLART,
        SPRASK LIKE T003T-SPRAS,
        SPRASZ LIKE T003T-SPRAS,
        SPRASB LIKE T003T-SPRAS,
      END OF ERR_T003T.

DATA: BEGIN OF ERR_T074T OCCURS 0,
        BUKRS  LIKE LFB1-BUKRS,
        KOART  LIKE T074T-KOART,
        SORT   LIKE SORTERR,
        SHBKZ  LIKE T074T-SHBKZ,
        SPRASK LIKE T074T-SPRAS,
        SPRASZ LIKE T074T-SPRAS,
        SPRASB LIKE T074T-SPRAS,
      END OF ERR_T074T.

*-------Fehlertabellen für Datenbanktabellen----------------------------

DATA: BEGIN OF ERR_LFA1 OCCURS 0,
        BUKRS    LIKE LFB1-BUKRS,
        ZENTRALE LIKE LFA1-LIFNR,
        FILIALE  LIKE LFA1-LIFNR,
      END OF ERR_LFA1.

DATA: BEGIN OF ERR_LFB1 OCCURS 0,
        BUKRS    LIKE LFB1-BUKRS,
        ZENTRALE LIKE LFA1-LIFNR,
        FILIALE  LIKE LFA1-LIFNR,
      END OF ERR_LFB1.

*-------Select-Optionen Deckblatt---------------------------------------

DATA: BEGIN OF INFO OCCURS 20,
        FLAG,
        OLENGTH TYPE X,
        LINE    LIKE RALDB-INFOLINE,
      END OF INFO.

*-------Zufallsauswahl--------------------------------------------------
DATA: BEGIN OF ZUFALL_BUKRS OCCURS 10,
        BUKRS LIKE LFB1-BUKRS,
        LIFNR LIKE LFA1-LIFNR,
        EMPFG LIKE BSEC-EMPFG,
      END   OF ZUFALL_BUKRS.

DATA: BEGIN OF ZUFALL OCCURS 10,
        LIFNR LIKE LFA1-LIFNR,
        EMPFG LIKE BSEC-EMPFG,
      END   OF ZUFALL.

*-------interne Tabelle fürSpool-ID-------------------------------------
DATA: BEGIN OF PROT_SPOOL OCCURS 10,
        BUKRS     LIKE T001-BUKRS,
        TDDATASET LIKE ITCPP-TDDATASET,
        TDDEVICE  LIKE ITCPP-TDDEVICE,
        TDSPOOLID LIKE ITCPP-TDSPOOLID,
      END OF PROT_SPOOL.
DATA: WA_PROT_SPOOL LIKE PROT_SPOOL.

*-------interne Tabelle für Formularanalyse-----------------------------
DATA: BEGIN OF HTLINE OCCURS 10.
        INCLUDE STRUCTURE TLINE.
      DATA: END   OF HTLINE.

DATA: BEGIN OF HITCTG OCCURS 10.
        INCLUDE STRUCTURE ITCTG.
      DATA: END   OF HITCTG.

DATA: BEGIN OF HITCTH OCCURS 10.
        INCLUDE STRUCTURE ITCTH.
      DATA: END   OF HITCTH.

DATA: BEGIN OF HITCDP OCCURS 10.
        INCLUDE STRUCTURE ITCDP.
      DATA: END   OF HITCDP.

DATA: BEGIN OF HITCDS OCCURS 10.
        INCLUDE STRUCTURE ITCDS.
      DATA: END   OF HITCDS.

DATA: BEGIN OF HITCDQ OCCURS 10.
        INCLUDE STRUCTURE ITCDQ.
      DATA: END   OF HITCDQ.

DATA: BEGIN OF HITCTW OCCURS 10.
        INCLUDE STRUCTURE ITCTW.
      DATA: END   OF HITCTW.

*-------Tabellen für Sortierung ----------------------------------------
DATA: BEGIN OF HLP_T021M_K.
        INCLUDE STRUCTURE T021M.
      DATA: END   OF HLP_T021M_K.

DATA: BEGIN OF HLP_T021M_P.
        INCLUDE STRUCTURE T021M.
      DATA: END   OF HLP_T021M_P.

*-------Tabellen für Buchungskreise------------------------------------
DATA: BEGIN OF HT001 OCCURS 10.
        INCLUDE STRUCTURE T001.
      DATA: END   OF HT001.
* int Tab für Kores.Bukrs und abhängige Bukrs bei Konzernversion
DATA: BEGIN OF GT_KBBUKR OCCURS 10,
        KBUKR TYPE KBUKR,
        BUKRS TYPE BUKRS,
      END OF GT_KBBUKR.

DATA: G_BUKRS         TYPE BUKRS,
      G_KBUKR         TYPE BUKRS,
      G_KBUKR1        TYPE BUKRS,
      G_SAVE_BBUKR    TYPE BUKRS,
      G_LFB1_DATA(1)  TYPE C,
      G_NO_POSTEN(1)  TYPE C,     "Flag für kein Posten
      G_NO_POSTEN_AUS TYPE C.     "einmalige Meldung, wenn kein Posten

DATA: BEGIN OF G_LFB1_KOR.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF G_LFB1_KOR.
DATA: BEGIN OF G_WA_LFB1.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF G_WA_LFB1.

DATA: BEGIN OF GT_LFA1 OCCURS 0.
        INCLUDE STRUCTURE LFA1.
      DATA: END OF GT_LFA1.
DATA: BEGIN OF GT_LFB1 OCCURS 0.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF GT_LFB1.
DATA: BEGIN OF GT_LFB1_KBUKR OCCURS 0.
        INCLUDE STRUCTURE LFB1.
      DATA: END OF GT_LFB1_KBUKR.

DATA: BEGIN OF GT_POSTEN_TAB OCCURS 0,
        LIFNR TYPE LIFNR,
        BUKRS TYPE BUKRS,
        DMSHB TYPE DMSHB,
        WRSHB TYPE WRSHB,
      END OF GT_POSTEN_TAB.

DATA: FIELDLIST_BSIK LIKE DDFLDNAM OCCURS 0 WITH HEADER LINE.
DATA: FIELDLIST_BSEG LIKE DDFLDNAM OCCURS 0 WITH HEADER LINE.
DATA: XDFIES         LIKE DFIES    OCCURS 0 WITH HEADER LINE.
DATA: XALW_BUKRS     TYPE C.
DATA: ALW_BUKRS      LIKE TCUR_BUKRS OCCURS 0 WITH HEADER LINE.
DATA: ALWLINES       TYPE I.
DATA: ALWCHECK       TYPE C.
DATA: PCCCHECK       TYPE C.

*-----------------------------------------------------------------------
*       Teil 4 : Konstanten
*-----------------------------------------------------------------------

*-----------------------------------------------------------------------
*       Teil 5 : Field-Symbols
*-----------------------------------------------------------------------
FIELD-SYMBOLS: <F1>, <F2>, <F3>, <F4>, <F5>, <F6>, <F7>, <F8>,
               <G1>, <G2>, <G3>, <G4>, <G5>, <G6>, <G7>,
               <S1>, <S2>, <S3>, <S4>, <S5>,
               <S51>, <G8>,
               <FELD>.

*-----------------------------------------------------------------------
*       Teil 6 : Select-Options und Parameter
*-----------------------------------------------------------------------
INCLUDE RFDBRMAC.

SELECT-OPTIONS: KD_LIFNR    FOR  LFA1-LIFNR MATCHCODE OBJECT KRED.
BEGIN_OF_BLOCK 0.
SELECT-OPTIONS: KD_BUKRS    FOR  LFB1-BUKRS.

*-------Analog Datenbank DDF jedoch hier nur intern verwendet-----------
SELECT-OPTIONS: KD_BUDAT    FOR  BSIK-BUDAT NO-DISPLAY.
PARAMETERS:     KD_STIDA    LIKE BSIK-BUDAT NO-DISPLAY.
SELECT-OPTIONS: KD_AUGDT    FOR  BSIK-AUGDT NO-DISPLAY.
*-----------------------------------------------------------------------

PARAMETERS:     ABSTITAG   LIKE    RFPDO-F130STAG.
END_OF_BLOCK 0.

BEGIN_OF_BLOCK 1.
PARAMETERS:     NORMKRE    LIKE RF130-XKRED.
PARAMETERS:     ZENTFIL    LIKE RF130-XZEFI.
PARAMETERS:     CPDKONTO   LIKE RF130-XCPDK.
PARAMETERS:     ABWZENT    LIKE RF130-ABWZE.
PARAMETERS: KONZVER LIKE RFPDO-DOPOKONZ,
            P_XBUKR LIKE RF022-XBUKR.
SELECT-OPTIONS: KD_UMSKZ   FOR  BSIK-UMSKZ.
PARAMETERS:     STATBL   LIKE RFPDO-BPETSBEL.
PARAMETERS:     XALWP    AS   CHECKBOX.
PARAMETERS:     KBEWES     LIKE    RF130-F130KBEW.
PARAMETERS:     KBEWEG     LIKE    BSIK-GJAHR.

SELECT-OPTIONS: GSALDOD     FOR     RF130-GSALDO.
PARAMETERS:     TEILNUSA    LIKE    RF130-XTNUS DEFAULT 'X'.

SELECT-OPTIONS: UMSATZ      FOR     RF130-UMSTZ.

*---- Monat und Geschäftsjahr für die Selektion der Umsätze-------------
SELECT-OPTIONS: UMSPER      FOR     RF130-F130UPER NO-EXTENSION.
*---- Ende Monat und Geschäftsjahr-------------------------------------

PARAMETERS:     ANZAHL     LIKE    RF130-TAUSK.
PARAMETERS:     ZUFAUS     LIKE    RFPDO1-F130KSTI.

PARAMETERS:     STIDS      LIKE    LFB1-ERDAT DEFAULT '99991231'.

*---- Include für generierte Select-Options-----------------------------
INCLUDE F130KSEL.
END_OF_BLOCK 1.

BEGIN_OF_BLOCK 2.
PARAMETERS : EMAIL AS CHECKBOX.
PARAMETERS: FORMSATZ LIKE    RFPDO1-ALLGEVFO,
            TEXTKOAS LIKE    RFPDO1-ALLGEVST.
PARAMETERS:     SORTVK     LIKE RFPDO1-KORDVARK.
PARAMETERS:     SORTVP     LIKE RFPDO1-KORDVARP.
PARAMETERS:     SORTVPZF   LIKE RFPDO2-F130VPZF.

PARAMETERS:     BESTVER    LIKE    RF130-BESTV.
PARAMETERS: AUSTDAT  LIKE    RF130-AUSSTDAT,
            UAUSTDAT LIKE    RF130-UAUSTDAT.

PARAMETERS: KANTWORT AS      CHECKBOX,
            RUECKDAT LIKE    RF130-RUECKDAT,
            URUECKDA LIKE    RF130-URUECKDA.
PARAMETERS:     ANTWORT    LIKE    T001E-ADRID.

PARAMETERS:     LAUFTXT    LIKE    RF130-LAUFI.
END_OF_BLOCK 2.

BEGIN_OF_BLOCK 8.
PARAMETERS: DDEST1 LIKE TSP01-RQDEST VISIBLE LENGTH 11.
PARAMETERS: DDEST2 LIKE TSP01-RQDEST VISIBLE LENGTH 11.
PARAMETERS: DDEST3 LIKE TSP01-RQDEST VISIBLE LENGTH 11.
PARAMETERS: DDEST4 LIKE TSP01-RQDEST VISIBLE LENGTH 11.
PARAMETERS: DDEST5 LIKE TSP01-RQDEST VISIBLE LENGTH 11.
END_OF_BLOCK 8.

INCLUDE RKASMAWF.

*-----------------------------------------------------------------------
*       Teil 7 : Field-Groups
*-----------------------------------------------------------------------
FIELD-GROUPS: HEADER,
              STAMM,
              DATEN.

INSERT
              SORTD1
              SORTS1
              SORTS2
              SORTS3
              SORTS4
              SORTS5
              SORTS6
              SORTS7
              SORTS8
              SORTSP
              SORTP1
              SORTP2
              SORTP3
              SORTP4
              SORTP5
              SORTP6
              SORTP7
                               INTO HEADER.

INSERT        LFA1-LIFNR
              LFA1-ANRED
              LFA1-BRSCH
              LFA1-DATLT
              LFA1-LNRZA
              LFA1-KONZS
              LFA1-LAND1
              LFA1-KUNNR                              "Debi-nummer
              LFA1-NAME1
              LFA1-NAME2
              LFA1-NAME3
              LFA1-NAME4
              LFA1-ORT01
              LFA1-ORT02
              LFA1-PFACH
              LFA1-PSTL2
              LFA1-PFORT
              LFA1-PSTLZ
              LFA1-REGIO
*             LFA1-COUNC
*             LFA1-CITYC
              LFA1-SPRAS
              LFA1-STRAS
              LFA1-TELBX
              LFA1-TELF1
              LFA1-TELF2
              LFA1-TELFX
              LFA1-TELTX
              LFA1-TELX1
              LFA1-XCPDK
              LFA1-VBUND
              LFA1-ADRNR
              LFB1-BUKRS
              LFB1-BUSAB
              LFB1-LNRZE
              LFB1-LNRZB
              LFB1-XVERR
              LFB1-EIKTO
              LFB1-ZSABE
              LFB1-XDEZV
              LFB1-TLFXS
              LFB1-INTAD
              HBSIKH-UNTYP      INTO STAMM.

INSERT        LFA1-LIFNR
              *LFA1-LIFNR
              ZENFILEX
              LFB1-BUKRS
              HBSIKH            INTO DATEN.

*----------------------------------------------------------------------
* declarations for SCMA
*----------------------------------------------------------------------
* global data
DATA: G_S_LOG      TYPE BAL_S_LOG,
      G_LOG_HANDLE TYPE BALLOGHNDL,
      G_DUMMY      TYPE C,
      G_SCMA       TYPE C,
      G_E_MSG      TYPE  BOOLEAN.
* priority clas
CONSTANTS:
  PROBCLASS_VERY_HIGH TYPE BAL_S_MSG-PROBCLASS VALUE '1',
  PROBCLASS_HIGH      TYPE BAL_S_MSG-PROBCLASS VALUE '2',
  PROBCLASS_MEDIUM    TYPE BAL_S_MSG-PROBCLASS VALUE '3',
  PROBCLASS_LOW       TYPE BAL_S_MSG-PROBCLASS VALUE '4',
  PROBCLASS_NONE      TYPE BAL_S_MSG-PROBCLASS VALUE ' '.
* message types
CONSTANTS:
  MSGTY_X    TYPE SY-MSGTY            VALUE 'X',
  MSGTY_A    TYPE SY-MSGTY            VALUE 'A',
  MSGTY_E    TYPE SY-MSGTY            VALUE 'E',
  MSGTY_W    TYPE SY-MSGTY            VALUE 'W',
  MSGTY_I    TYPE SY-MSGTY            VALUE 'I',
  MSGTY_S    TYPE SY-MSGTY            VALUE 'S',
  MSGTY_NONE TYPE SY-MSGTY            VALUE ' '.

DATA: T_SPONO LIKE SCHEDMAN_SPOOL .
DATA: WA_SPONO LIKE SCHEDMAN_SPOOL.
DATA: GT_SPONO LIKE WA_SPONO OCCURS 0.

INCLUDE F130KBKR.

*=======================================================================
*       Vor dem Selektionsbild
*=======================================================================
INITIALIZATION.
  CLEAR SY-SUBRC.
  AUTHORITY-CHECK OBJECT  'F_BKPF_KOA'
                  ID      'KOART' FIELD 'K'
                  ID      'ACTVT' FIELD '03'.
  IF SY-SUBRC NE 0.
    MESSAGE E335 WITH 'K'.
  ENDIF.
  GET_FRAME_TITLE: 0, 1, 2, 8.

*=======================================================================
*       Hauptablauf
*=======================================================================

*-----------------------------------------------------------------------
*       Eingabenkonvertierung und Eingabenprüfung
*-----------------------------------------------------------------------
AT SELECTION-SCREEN.
  GET RUN TIME FIELD TIME.
  PERFORM EINGABE_VOR_SOS.
* Einzelanforderung kann nur zusammen mit Konzernversion gewählt werden
*    at selection-screen on p_xbukr.
  IF KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MESSAGE E685.
  ENDIF.
* Wenn Konzernversion, Plausibilitätsprüfung der Bukrs-Eingabe
*    at selection-screen on konzver.
  PERFORM CHECK_EINGABE_BUKRS.

*-----------------------------------------------------------------------
*       Start-of-Selection
*-----------------------------------------------------------------------

  GET RUN TIME FIELD TIME.
  TIME1 = TIME.

  SET BLANK LINES ON.

START-OF-SELECTION.

  PERFORM SCHEDMAN_CHECK.
  IF NOT G_SCMA IS INITIAL.
    PERFORM LOG_ALMSG_INIT.
    PERFORM SCHEDMAN_START_STOP USING 'START'.
  ENDIF.

  IF NOT SY-BATCH IS INITIAL.
    CLEAR SY-SUBRC.
    AUTHORITY-CHECK OBJECT  'F_BKPF_KOA'
                    ID      'KOART' FIELD 'K'
                    ID      'ACTVT' FIELD '03'.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '335' 'K'
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E335 WITH 'K'.
    ENDIF.
  ENDIF.

  CLEAR COUNT.

  PERFORM EINGABE_NACH_SOS.
* relevante KorresBukrs mit den abhängigen Bukrs holen
  IF NOT KONZVER IS INITIAL.
    PERFORM SELECT_BUKRS.
  ENDIF.

*-------Mögliche Zentralen und Filialen auflisten-----------------------
  IF      NORMKRE  IS INITIAL
  AND NOT CPDKONTO IS INITIAL
  AND     ZENTFIL  IS INITIAL.
  ELSE.
* if not zentfil  is initial.
    PERFORM LIST_ZENTRALEN.
    PERFORM LIST_FILIALEN.
*   PERFORM LIST_ZENTUFIL.
  ENDIF.

  GET RUN TIME FIELD TIME.
  TIME2 = TIME - TIME1.

  IF NOT KONZVER IS INITIAL.
    PERFORM KD_BUKRS_FUELLEN.
  ENDIF.

  PERFORM CURRENCY_CHECK_FOR_PROCESS.
  IF  ALWCHECK IS INITIAL
  AND NOT ALWLINES IS INITIAL.
    LOOP AT ALW_BUKRS.
      IF ALW_BUKRS-BUKRS IN KD_BUKRS.
        ALWCHECK = 'X'.
      ENDIF.
    ENDLOOP.
  ENDIF.

*-----------------------------------------------------------------------
*       Datenselektion
*-----------------------------------------------------------------------
  SELECT * FROM T001 INTO TABLE HT001
    WHERE BUKRS IN KD_BUKRS.
  SORT HT001 BY BUKRS.

*-------Selektion  LFA1-------------------------------------------------
  SELECT * FROM LFA1
    WHERE LIFNR IN KD_LIFNR
    ORDER BY PRIMARY KEY.
    IF ZENTFIL = 'X'.
      MOVE-CORRESPONDING LFA1 TO GT_LFA1.
      APPEND GT_LFA1.
    ENDIF.

    IF CPDKONTO IS INITIAL.
      CHECK LFA1-XCPDK NE 'X'.
    ELSE.
      IF NOT LFA1-XCPDK IS INITIAL.
        REFRESH CPDKUNDEN.
        CLEAR   CPDKUNDEN.
      ENDIF.
    ENDIF.

    SAVE_LIFNR = LFA1-LIFNR.
    CLEAR SAVE2_LIFNR.
    IF NOT KONZVER IS INITIAL.
      LOOP AT GT_KBUKR.
* Prüfen ob der Lieferant im KorresBukrs existiert
        CLEAR G_WA_LFB1.
        SELECT SINGLE * FROM LFB1 INTO CORRESPONDING FIELDS OF G_WA_LFB1
                        WHERE LIFNR = SAVE_LIFNR
                          AND BUKRS = GT_KBUKR-LOW.
* wenn ja, Verarbeitung fortsetzen   > eventuell später eine
* Negativliste ausgeben
        CHECK SY-SUBRC EQ 0.
        MOVE-CORRESPONDING G_WA_LFB1 TO GT_LFB1_KBUKR.
        APPEND GT_LFB1_KBUKR.
        PERFORM DEPEND_BUKRS.
        IF P_XBUKR IS INITIAL.
          CLEAR SALDCHECK.                                  "N784982
          LFB1-BUKRS = GT_KBUKR-LOW.
          LFB1-LIFNR = SAVE_LIFNR.
          G_LFB1_DATA = '1'.
* bei Konzver ohne Einzelanfor werden zentcheck und filicheck einmal
          PERFORM MARK_ZENTRALEN.
          PERFORM MARK_FILIALEN.
          REFRESH HBSIK.
          CLEAR:   HBSIK, SAVE7_BUKRS, G_LFB1_DATA.
* Fehlermeldung, falls Hauswährung vom KorresBukrs und BelegsBukrs
* unterschiedlich
          PERFORM HAUSWAER_VERGLEICH.
* Warnungen ausgeben, falls Geschäfsjahr von BelegsBukrs
* anders als von Korres.Bukrs
          PERFORM GJAHR_VERGLEICH.
* Belege lesen und check
          PERFORM BELEG_AND_DATA.
* Daten extrahieren
          SORT GT_LFB1_KBUKR BY LIFNR BUKRS.
          LOOP AT HBSIK WHERE LIFNR = SAVE_LIFNR AND        "N789024
                              BUKRS IN KD_BUKRS.            "N789024
          ENDLOOP.                                          "N789024
          IF SY-SUBRC NE 0.                                 "N789024
            RF130-NULLSALD = 'X'.                           "N789024
            SALDCHECK = '0'.                                "N789024
          ELSE.                                             "N789024
            CLEAR RF130-NULLSALD.                           "N789024
          ENDIF.                                            "N789024
          PERFORM DATA.
          CLEAR ZENTCHECK.
          CLEAR FILICHECK.
        ELSE.
          PERFORM BELEG_AND_DATA.
        ENDIF.
      ENDLOOP.
    ELSE.
      PERFORM BELEG_AND_DATA.
    ENDIF.
    CLEAR SAVE_LIFNR.
*-------Endselect  LFA1-------------------------------------------------
  ENDSELECT.

  GET RUN TIME FIELD TIME.
  TIME3 = TIME - TIME2 - TIME1.
  CALL FUNCTION 'FI_MESSAGE_INIT'.

  IF ZENTFIL = 'X'.
    FLFILICH = 'X'.

*       Abarbeitung der gesammelten Filialinformationen
    SORT:  GT_LFA1       BY LIFNR,
           GT_LFB1       BY LIFNR BUKRS,
           GT_LFB1_KBUKR BY LIFNR BUKRS,
           GT_KBBUKR     BY BUKRS.
    CLEAR: G_WA_LFB1.

    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      LOOP AT GT_KBUKR.
        PERFORM DEPEND_BUKRS.
*       Abarbeitung der gesammelten Filialinformationen
        PERFORM FILIALEN.
      ENDLOOP.
    ELSE.
*-------Abarbeitung der gesammelten Filialinformationen-----------------
      PERFORM FILIALEN.
    ENDIF.

*-------Schlußrunde über Zentralen und Filialen-------------------------
    PERFORM ZENTFIL_END.

    CLEAR FLFILICH.
  ENDIF.

*-----------------------------------------------------------------------
*       End-of-Selection
*-----------------------------------------------------------------------

END-OF-SELECTION.

  CLEAR LFA1.
  CLEAR LFB1.
  CLEAR *LFA1.
  CLEAR *LFB1.
  CLEAR HBSIKH.
  CLEAR SORTSP.
  CLEAR SORTS1.
  CLEAR SORTS2.
  CLEAR SORTS3.
  CLEAR SORTS4.
  CLEAR SORTS5.
  CLEAR SORTS6.
  CLEAR SORTS7.
  CLEAR SORTS8.
  CLEAR SORTP1.
  CLEAR SORTP2.
  CLEAR SORTP3.
  CLEAR SORTP4.
  CLEAR SORTP5.
  CLEAR SORTP6.
  CLEAR SORTP7.

  GET RUN TIME FIELD TIME.
  TIME4 = TIME - TIME3 - TIME2 - TIME1.

*-----------------------------------------------------------------------
*       Sortierung
*-----------------------------------------------------------------------
  SORT.

  GET RUN TIME FIELD TIME.
  TIME5 = TIME - TIME4 - TIME3 - TIME2 - TIME1.

*-----------------------------------------------------------------------
*       Ausgabe
*-----------------------------------------------------------------------
*       Nur Ausgaben in die Mainfenster werden explizit über
*       den Funktionsbaustein WRITE_FORM angesprochen,
*       die restlichen Fenster werden nur gefüllt und am
*       Ende einer Seite automatisch ausgegeben
*-----------------------------------------------------------------------
  CLEAR RF130-ANZSALDB.
  CLEAR RF130-ANZNULLS.
* itab f. die Prüfung, ob ein Lieferant mindestens 1 offenen Posten hat
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL AND ZENTFIL EQ SPACE.
    LOOP.
      MOVE: LFA1-LIFNR     TO GT_POSTEN_TAB-LIFNR,
            HBSIKH-BUKRS   TO GT_POSTEN_TAB-BUKRS,
            HBSIKH-DMSHB TO GT_POSTEN_TAB-DMSHB,
            HBSIKH-WRSHB TO GT_POSTEN_TAB-WRSHB.
      APPEND GT_POSTEN_TAB.
    ENDLOOP.
  ENDIF.

*-------Stichprobenziehung falls erwünscht------------------------------
  IF NOT ZUFAUS IS INITIAL.

    LOOP.
      AT NEW <S1>.
        CLEAR ZUFALL.
        REFRESH ZUFALL.
        CLEAR GELESENE_SAETZE.
        CLEAR AUSTAUSCH_INDEX.
      ENDAT.

      AT NEW <S4>.
        IF SORTSP = '2'.
          IF NOT LFA1-XCPDK IS INITIAL.
            ADD 1 TO GELESENE_SAETZE.
            IF GELESENE_SAETZE <= ZUFAUS.
              CLEAR ZUFALL.
              MOVE <S2> TO ZUFALL-LIFNR.
              MOVE <S4> TO ZUFALL-EMPFG.
              APPEND ZUFALL.
            ELSE.
              CALL FUNCTION 'QF05_RANDOM_INTEGER'
                EXPORTING
                  RAN_INT_MAX = GELESENE_SAETZE
                IMPORTING
                  RAN_INT     = AUSTAUSCH_INDEX.
              IF AUSTAUSCH_INDEX <= ZUFAUS.
                CLEAR ZUFALL.
                MOVE <S2> TO ZUFALL-LIFNR.
                MOVE <S4> TO ZUFALL-EMPFG.
                MODIFY ZUFALL INDEX AUSTAUSCH_INDEX.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDAT.

      AT STAMM.
        IF LFA1-XCPDK IS INITIAL.
          ADD 1 TO GELESENE_SAETZE.
          IF GELESENE_SAETZE <= ZUFAUS.
            CLEAR ZUFALL.
            MOVE LFA1-LIFNR TO ZUFALL-LIFNR.
            APPEND ZUFALL.
          ELSE.
            CALL FUNCTION 'QF05_RANDOM_INTEGER'
              EXPORTING
                RAN_INT_MAX = GELESENE_SAETZE
              IMPORTING
                RAN_INT     = AUSTAUSCH_INDEX.
            IF AUSTAUSCH_INDEX <= ZUFAUS.
              CLEAR ZUFALL.
              MOVE LFA1-LIFNR TO ZUFALL-LIFNR.
              MODIFY ZUFALL INDEX AUSTAUSCH_INDEX.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDAT.

      AT END OF <S1>.
        LOOP AT ZUFALL.
          CLEAR ZUFALL_BUKRS.
          MOVE <S1> TO ZUFALL_BUKRS-BUKRS.
          MOVE ZUFALL-LIFNR TO ZUFALL_BUKRS-LIFNR.
          MOVE ZUFALL-EMPFG TO ZUFALL_BUKRS-EMPFG.
          APPEND ZUFALL_BUKRS.
        ENDLOOP.
      ENDAT.
    ENDLOOP.

    CALL FUNCTION 'QF05_RANDOM_SAVE_SEED'.

    RF130-ANZKONT = GELESENE_SAETZE.
    RF130-STICHPR = ZUFAUS.
  ENDIF.



*-------Ausgabe Selektionsdeckblatt-------------------------------------
  PERFORM REPORT_SELECTIONS.
  CLEAR G_KBUKR.
  SORT HT001 BY BUKRS SPRAS.

*-------Ausgabe Saldenbestätigungen und Listen--------------------------
  LOOP.
    AT NEW <S1>.                                      "LFB1-BUKRS.
      XKNID = ' '.
* Bei Konzernversion ohne Einzelanforderung abhängige Bukrs holen
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
        CLEAR GT_BBUKR. REFRESH GT_BBUKR.
        GT_BBUKR-SIGN   = 'I'.
        GT_BBUKR-OPTION = 'EQ'.
        LOOP AT GT_KBBUKR WHERE KBUKR EQ LFB1-BUKRS.
          GT_BBUKR-LOW = GT_KBBUKR-BUKRS.
          APPEND GT_BBUKR.
        ENDLOOP.
      ENDIF.
* Bei Konzernversion mit Einzelanforderung Adresse von KorresBukrs holen
      IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
* bei neuem BelegsBukrs, nach dem KorresBukrs schauen
        READ TABLE GT_KBBUKR WITH KEY BUKRS = LFB1-BUKRS
                                           BINARY SEARCH.
* wenn KorresBukrs ändert, Adressen ermitteln
        IF G_KBUKR NE GT_KBBUKR-KBUKR.
          G_KBUKR = GT_KBBUKR-KBUKR.
          PERFORM READ_T001_KBUKR.
          PERFORM FIND_BUKRS_ADRESSE_KBUKR.
          PERFORM SAVE_BUKRS_ADRESSE.              "für Formularausgabe
*   PERFORM AUFBEREITUNG_BUKRSADRESSE.
          IF KANTWORT IS INITIAL.
            PERFORM FIND_RUECKANTWORT_ADR_KBUKR.
            PERFORM SAVE_RUECKANTWORT_ADRESSE.       "für Formularausgabe
          ENDIF.
          PERFORM FIND_SALDB_FORMULAR_KBUKR.
        ENDIF.
      ELSE.
* Sonst pro neuem lfb1-bukrs adresse ermitteln
        PERFORM READ_T001.
        PERFORM FIND_BUKRS_ADRESSE.
        PERFORM SAVE_BUKRS_ADRESSE.                     "für Formularausgabe
*   PERFORM AUFBEREITUNG_BUKRSADRESSE.
        IF KANTWORT IS INITIAL.
          PERFORM FIND_RUECKANTWORT_ADRESSE.
          PERFORM SAVE_RUECKANTWORT_ADRESSE.            "für Formularausgabe
        ENDIF.

        PERFORM FIND_SALDB_FORMULAR.
      ENDIF.

      CLEAR FOUND.
      PERFORM FORM_READ USING SAVE_FORNR FOUND.
      IF NOT FOUND IS INITIAL.
        PERFORM FORM_CHECK.
      ENDIF.
      IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
        PERFORM FIND_LIST_FORMULAR_KBUKR.
        PERFORM FIND_RESULT_FORMULAR_KBUKR.
        PERFORM FIND_TEXTKONS_ANSCHREIB_KBUKR.     "für Formularausgabe
      ELSE.
        PERFORM FIND_LIST_FORMULAR.
        PERFORM FIND_RESULT_FORMULAR.
        PERFORM FIND_TEXTKONS_ANSCHREIBEN.              "für Formularausgabe
      ENDIF.
      CLEAR ESALD.
      CLEAR ESALDP.
      CLEAR ESALDN.
      CLEAR ENDSUMME.
      CLEAR ENDSUMMEE.
      REFRESH ENDSUMME.
      REFRESH ENDSUMMEE.
      CLEAR RF130-GSALDB.
      CLEAR RF130-ANZSALDB.
      CLEAR RF130-ANZNULLS.
      CLEAR XBRIEF.
      CLEAR ABSTLI.
      REFRESH ABSTLI.
      FORMA = 'S'.                                   "Formsatz
*    PERFORM FORM_OPEN.

      IF NOT ZUFAUS IS INITIAL.
        CLEAR   ZUFALL.
        REFRESH ZUFALL.
        LOOP AT ZUFALL_BUKRS
          WHERE BUKRS = <S1>.
          MOVE-CORRESPONDING ZUFALL_BUKRS TO ZUFALL.
          APPEND ZUFALL.
        ENDLOOP.
      ENDIF.
    ENDAT.

    AT NEW <S2>.                                        "LFA1-LIFNR.

      CLEAR SSORTK1.
      CLEAR SSORTK2.
      CLEAR SSORTK3.
      CLEAR SSORTK4.
      CLEAR SSORTK5.
      IF LFA1-XCPDK IS INITIAL.
        IF NOT ZUFAUS IS INITIAL.
          LOOP AT ZUFALL
            WHERE LIFNR =  LFA1-LIFNR
            AND   EMPFG IS INITIAL.
          ENDLOOP.
          IF SY-SUBRC = 0.
            CLEAR HWSALD.
            CLEAR HWSALDCP.
            CLEAR *LFA1.
            CLEAR *LFB1.
            CLEAR FILINES.
            CLEAR ZELINES.

            PERFORM PRUEFEN_ZENTFILI.
            IF NOT SAVE_ZENTRALE IS INITIAL
            OR NOT SAVE_FILIALE  IS INITIAL.
              REFRESH GSALDO.
              REFRESH GSALDOE.
              IF HBSIKH-UNTYP = 'Z'.
                REFRESH ZENSAL.
                REFRESH ZENSALE.
                REFRESH FILIALEN.
              ENDIF.
              IF HBSIKH-UNTYP = 'F'.
                REFRESH ZENTRALEN.
              ENDIF.
            ELSE.
              REFRESH GSALDO.
              REFRESH GSALDOE.
            ENDIF.
            XSTART = 'X'.
          ELSE.                                             "sy-subrc <> 0.
            CLEAR XSTART.
          ENDIF.
        ELSE.                                             "ZUFAUS = init
          CLEAR HWSALD.
          CLEAR HWSALDCP.
          CLEAR *LFA1.
          CLEAR *LFB1.
          CLEAR FILINES.
          CLEAR ZELINES.

          PERFORM PRUEFEN_ZENTFILI.
          IF NOT SAVE_ZENTRALE IS INITIAL
          OR NOT SAVE_FILIALE  IS INITIAL.
            REFRESH GSALDO.
            REFRESH GSALDOE.
            IF HBSIKH-UNTYP = 'Z'.
              REFRESH ZENSAL.
              REFRESH ZENSALE.
              REFRESH FILIALEN.
            ENDIF.
            IF HBSIKH-UNTYP = 'F'.
              REFRESH ZENTRALEN.
            ENDIF.
          ELSE.
            REFRESH GSALDO.
            REFRESH GSALDOE.
          ENDIF.
          XSTART = 'X'.
        ENDIF.                                            "ZUFAUS = init
      ELSE.
        CLEAR SAVE_ZENTRALE.
        CLEAR SAVE_FILIALE.
        CLEAR SAVE2_ZENTRAL.
        CLEAR SAVE2_FILIALE.
      ENDIF.

      SAVE_LIFNR  = LFA1-LIFNR.
      SAVE_UNTTYP = HBSIKH-UNTYP.
* Prüfen, ob in allen BelegsBukrs überhaupt 1 offenen Posten da
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL
                                AND XSTART = 'X' AND ZENTFIL EQ SPACE.
        LOOP AT GT_POSTEN_TAB WHERE LIFNR EQ LFA1-LIFNR
                                AND  ( DMSHB NE 0 OR WRSHB NE 0 )
                                AND BUKRS IN GT_BBUKR.
          EXIT.
        ENDLOOP.
        IF SY-SUBRC EQ 0.
          CLEAR: G_NO_POSTEN, G_NO_POSTEN_AUS.
        ELSE.
          G_NO_POSTEN     = 'X'.
          G_NO_POSTEN_AUS = 'X'.
        ENDIF.
      ENDIF.

    ENDAT.

*-------Gesonderter Angabe von Filialen im Einzeilnachweis -------------
*-------Zwischensummen werden ausgewiesen-------------------------------
    AT NEW <S3>.                                           "*LFA1-LIFNR.
      IF SORTSP = '2'.
        IF LFA1-XCPDK IS INITIAL.
          IF NOT <S3>        IS INITIAL.
            IF NOT *LFA1-LIFNR IS INITIAL.
              CLEAR SAVE3_ZENTRAL.
              CLEAR SAVE3_FILIALE.
              IF HBSIKH-UNTYP = 'Z'.
                SAVE3_FILIALE  = *LFA1-LIFNR.
                IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                  PERFORM FILIALE5_KBUKR.
                ELSE.
                  PERFORM FILIALE5.
                ENDIF.
                PERFORM SUMM_FILIAL_ADRESSEN.
              ENDIF.
              IF HBSIKH-UNTYP = 'F'.
*           SAVE3_ZENTRAL = *LFA1-LIFNR.
*           PERFORM ZENTRALE4.
*           PERFORM SUMM_ZENTRAL_ADRESSEN.
              ENDIF.
*         RF130-ANZSALDB = RF130-ANZSALDB + 1.
*         IF NOT HBSIKH-NULLSAL IS INITIAL.
*           RF130-ANZNULLS = RF130-ANZNULLS + 1.
*         ENDIF.
              IF NOT SORTVPZF IS INITIAL.
                IF HBSIKH-UNTYP = 'Z'.
                  REFRESH FILSAL.
                  REFRESH FILSALE.
                  SAVE_FILIALE = *LFA1-LIFNR.
                ENDIF.
                IF HBSIKH-UNTYP = 'F'.
*             REFRESH ZENSAL.
*             SAVE_ZENTRALE = *LFA1-LIFNR.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
        ELSE.
          IF NOT <S3> IS INITIAL.
            IF NOT G_SCMA IS INITIAL.
              PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '336' LFA1-LIFNR
                                           *LFA1-LIFNR ' ' ' '.
            ENDIF.
            MESSAGE E336 WITH LFA1-LIFNR *LFA1-LIFNR.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT NEW <S4>.                                      "HBSIKH-EMPFG.
      IF SORTSP = '2'.
        IF NOT LFA1-XCPDK IS INITIAL.
          IF NOT HBSIKH-EMPFG IS INITIAL.
*        CLEAR HWSALDCP.
            IF NOT ZUFAUS IS INITIAL.
              LOOP AT ZUFALL
                WHERE LIFNR =  LFA1-LIFNR
                AND   EMPFG =  HBSIKH-EMPFG.
              ENDLOOP.
              IF SY-SUBRC = 0.
                CLEAR HWSALD.
                REFRESH GSALDO.
                REFRESH GSALDOE.
                PERFORM SAVE_KUNDEN_ADRESSE.                "für Formularausgabe
                PERFORM AUFBEREITUNG_KUNDENADRESSE.
                CLEAR SAVE_EMPFG.
                SAVE_EMPFG = HBSIKH-EMPFG.
                XSTART = 'X'.
              ELSE.                                      "sy-subrc <> 0.
                CLEAR XSTART.
              ENDIF.                                     "sy-subrc = 0.
            ELSE.                                      "ZUFAUS = init
              CLEAR HWSALD.
              REFRESH GSALDO.
              REFRESH GSALDOE.
              PERFORM SAVE_KUNDEN_ADRESSE.                "für Formularausgabe
              PERFORM AUFBEREITUNG_KUNDENADRESSE.
              CLEAR SAVE_EMPFG.
              SAVE_EMPFG = HBSIKH-EMPFG.
              XSTART = 'X'.
            ENDIF.                                     "ZUFAUS = init
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT NEW <S5>.                                        "HBSIKH-UMSKZ.
      IF NOT XSTART IS INITIAL.
        IF SORTSP = '2'.
          REFRESH SUMSKW.
          REFRESH SUMSKWE.
          CLEAR RF130-UMSKZ.
          CLEAR SAVE_UMSKZ.
          RF130-UMSKZ = HBSIKH-UMSKZ.
          SAVE_UMSKZ  = HBSIKH-UMSKZ.
        ENDIF.
      ENDIF.
    ENDAT.
    AT NEW <S51>.                                        "HBSIKH-bukrs.
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
        IF NOT XSTART IS INITIAL.
          IF SORTSP = '2'.
            REFRESH GT_SUM_BBUKR.
            REFRESH GT_SUM_BBUKRE.
            CLEAR RF130-BUKRS.
            CLEAR G_SAVE_BBUKR.
            RF130-BUKRS  = HBSIKH-BUKRS.
            G_SAVE_BBUKR = HBSIKH-BUKRS.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT STAMM.
      IF LFA1-XCPDK IS INITIAL.
        PERFORM SAVE_KUNDEN_ADRESSE.                  "für Formularausgabe
        PERFORM AUFBEREITUNG_KUNDENADRESSE.
      ENDIF.
    ENDAT.

    AT DATEN.
      IF XSTART = 'X'.
        FLAS = 'X'.
        PERFORM FORM_OPEN.
        CLEAR FLAS.
        PERFORM FORM_START_AS.

        IF XSTART = 'J'.
          XBRIEF = 'X'.
        ENDIF.

        PERFORM AUSGABE_ANSCHREIBEN_TEXT.
      ENDIF.
      IF XSTART = 'J'.

        PERFORM CLEAR_RF130_PARTIAL.
        PERFORM FILL_RF130_PARTIAL.
        ALW_WAERS = RF130-WAERS.
        IF NOT ALW_WAERS IS INITIAL.
          PERFORM CURRENCY_GET_SUBSEQUENT
                USING
                   ABSTITAG
                   T001-BUKRS
                CHANGING
                   ALW_WAERS.
        ENDIF.
        IF BESTVER = ' '
        OR BESTVER = '1'.
          IF NOT SORTVPZF IS INITIAL.
            IF HBSIKH-UNTYP = 'Z'.
              IF SAVE2_FILIALE NE SAVE_FILIALE.
                IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                  PERFORM SAVE_FILIAL_ADRESSE_KBUKR. "f. Formularausgabe
                ELSE.
                  PERFORM SAVE_FILIAL_ADRESSE.      "für Formularausgabe
                ENDIF.
                PERFORM AUFBEREITUNG_FILIALADRESSE.
                PERFORM AUSGABE_FILIAL_ADRESSE.
                SAVE2_FILIALE = SAVE_FILIALE.
              ENDIF.
            ENDIF.
            IF HBSIKH-UNTYP = 'F'.
*           IF SAVE2_ZENTRAL NE SAVE_ZENTRALE.
*             PERFORM SAVE_ZENTRAL_ADRESSE.         "für Formularausgabe
*             PERFORM AUFBEREITUNG_ZENTRALEADRESS.
*             PERFORM AUSGABE_ZENTRALE_ADRESSE.
*             SAVE2_ZENTRAL = SAVE_ZENTRALE.
*           ENDIF.
            ENDIF.
          ENDIF.
          IF     SORTVPZF IS INITIAL.
            IF NOT ZENFILEX IS INITIAL.
              CLEAR SAVE3_ZENTRAL.
              CLEAR SAVE3_FILIALE.
              IF HBSIKH-UNTYP = 'Z'.
                SAVE3_FILIALE  = ZENFILEX.
                IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                  PERFORM FILIALE5_KBUKR.
                ELSE.
                  PERFORM FILIALE5.
                ENDIF.
                PERFORM SUMM_FILIAL_ADRESSEN.
              ENDIF.
            ENDIF.
          ENDIF.
          IF NOT ZENFILEX IS INITIAL.
            IF HBSIKH-UNTYP = 'F'.
              SAVE3_ZENTRAL = ZENFILEX.
              IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                PERFORM ZENTRALE4_KBUKR.
              ELSE.
                PERFORM ZENTRALE4.
              ENDIF.
              PERFORM SUMM_ZENTRAL_ADRESSEN.
            ENDIF.
          ENDIF.

          IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL
                                               AND ZENTFIL EQ SPACE.
            IF G_NO_POSTEN EQ 'X'.
              PERFORM AUSGABE_POSTEN_KBUKR_NOPOSTEN.
            ELSE.
              PERFORM AUSGABE_POSTEN_KBUKR.
            ENDIF.
          ELSE.
            PERFORM AUSGABE_POSTEN.
          ENDIF.
          PERFORM SUMM_GSALDO.
          IF  SAVE_ZENTRALE IS INITIAL
          AND SAVE_FILIALE  IS INITIAL.
            PERFORM SUMM_ABSTLI.
          ENDIF.
          PERFORM SUMM_HWSALD.
          PERFORM SUMM_SUMSKW.
          IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
            PERFORM SUMM_BBUKR.
          ENDIF.
          PERFORM SUMM_ENDSUMME.
          IF LFA1-XCPDK IS INITIAL.
            IF NOT ZENFILEX IS INITIAL.
              IF HBSIKH-UNTYP = 'Z'.
                PERFORM SUMM_FILSAL.
              ENDIF.
              IF HBSIKH-UNTYP = 'F'.
*             PERFORM SUMM_ZENSAL.
              ENDIF.
            ENDIF.
            IF  NOT SAVE_ZENTRALE IS INITIAL
            AND     ZENFILEX      IS INITIAL.
              PERFORM SUMM_ZENSAL.
            ENDIF.
            IF  NOT SAVE_FILIALE  IS INITIAL
            AND     ZENFILEX      IS INITIAL.
*             PERFORM SUMM_FILSAL.
            ENDIF.
          ELSE.
            PERFORM SUMM_HWSALDCP.
          ENDIF.
        ELSE.
          *RF130 = RF130.
          IF ALW_WAERS NE RF130-WAERS.
            PERFORM CONVERT_FOREIGN_TO_FOREIGN_CUR
                        USING
                           ABSTITAG
                           RF130-WAERS
                           T001-WAERS
                           ALW_WAERS
                         CHANGING
                           RF130-WRSHB.
            RF130-WAERS = ALW_WAERS.
          ENDIF.
* Process Currency Change
          IF NOT PCCCHECK IS INITIAL.
            MOVE-CORRESPONDING HBSIKH TO BSIK.
            *BSIK  = BSIK.
            PCC_WAERS = BSIK-WAERS.
            CALL FUNCTION 'FI_ITEMS_PROC_CURR_CHANGE'
              EXPORTING
                IV_PROCESS  = 'SAPF130'
                IV_DATE     = ABSTITAG
                IV_TABNAME  = 'BSIK'
*               IS_KNA1     =
*               IS_LFA1     =
*               IS_BSEC     =
*               IS_BKPF     =
*               IS_T001     =
*               IV_NOCHECK  =
*             TABLES
*               IT_FIELDLIST              =
              CHANGING
                CS_LINE     = BSIK
                CV_CURRENCY = BSIK-WAERS
              EXCEPTIONS
*               FIELD_NOT_AMOUNT          = 1
*               CURRENCY_MISSING          = 2
*               ERROR_IN_CONVERSION       = 3
                OTHERS      = 4.
            IF SY-SUBRC <> 0.
*        Implement suitable error handling here
            ELSE.
              IF PCC_WAERS NE BSIK-WAERS.
                RF130-WAERS = BSIK-WAERS.
                IF BSIK-SHKZG = 'S'.
                  RF130-WRSHB =  BSIK-WRBTR.
                ELSE.
                  RF130-WRSHB =  0 - BSIK-WRBTR.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
          PERFORM SUMM_GSALDO.
          PERFORM SUMM_HWSALD.
          PERFORM SUMM_ENDSUMME.
          IF  SAVE_ZENTRALE IS INITIAL
          AND SAVE_FILIALE  IS INITIAL.
            PERFORM SUMM_ABSTLI.
          ENDIF.
          IF NOT LFA1-XCPDK IS INITIAL.
            PERFORM SUMM_HWSALDCP.
          ENDIF.
          IF NOT ZENFILEX IS INITIAL.
            CLEAR SAVE3_ZENTRAL.
            CLEAR SAVE3_FILIALE.
            IF HBSIKH-UNTYP = 'Z'.
              SAVE3_FILIALE  = ZENFILEX.
              IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                PERFORM FILIALE5_KBUKR.
              ELSE.
                PERFORM FILIALE5.
              ENDIF.
              PERFORM SUMM_FILIAL_ADRESSEN.
            ENDIF.
            IF HBSIKH-UNTYP = 'F'.
              SAVE3_ZENTRAL = ZENFILEX.
              IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
                PERFORM ZENTRALE4_KBUKR.
              ELSE.
                PERFORM ZENTRALE4.
              ENDIF.
              PERFORM SUMM_ZENTRAL_ADRESSEN.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.
    AT END OF <S51>.                                        "HBSIKH-BUKRS.
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
        IF XSTART = 'J'.
          IF SORTSP = '2'.
            IF BESTVER = ' '
            OR BESTVER = '1'.
              PERFORM AUSGABE_SUM_BBUKR.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT END OF <S5>.                                         "HBSIKH-UMSKZ.
      IF XSTART = 'J'.
        IF SORTSP = '2'.
          IF BESTVER = ' '
          OR BESTVER = '1'.
            PERFORM AUSGABE_SUMSKW.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT END OF <S4>.                                      "HBSIKH-EMPFG.
      IF XSTART = 'J'.
        IF SORTSP = '2'.
          IF NOT LFA1-XCPDK IS INITIAL.
            IF BESTVER = ' '
            OR BESTVER = '1'.
              PERFORM AUSGABE_GSALDO.
            ENDIF.
            PERFORM APPEND_ABSTIMMLISTE.
            PERFORM FORM_END.

            IF KANTWORT IS INITIAL.
              PERFORM FORM_START_RA.
              PERFORM AUSGABE_RUECKANTWORT.
              PERFORM FORM_END_RA.
            ENDIF.
            PERFORM FORM_CLOSE.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT END OF <S3>.                                     "*LFA1-LIFNR.
      IF XSTART = 'J'.
        IF SORTSP = '2'.
          IF LFA1-XCPDK IS INITIAL.
            IF SAVE_UNTTYP = 'Z'.
              IF  NOT SAVE_ZENTRALE IS INITIAL
              AND NOT *LFA1-LIFNR IS INITIAL.
                IF BESTVER = ' '
                OR BESTVER = '1'.
                  IF NOT SORTVPZF IS INITIAL.
                    PERFORM AUSGABE_FILSAL.
                    CLEAR SAVE_FILIALE.
                    CLEAR SAVE2_FILIALE.
                  ENDIF.
                ENDIF.
              ENDIF.
              IF  NOT SAVE_ZENTRALE IS INITIAL
              AND     *LFA1-LIFNR IS INITIAL.
                IF BESTVER = ' '
                OR BESTVER = '1'.
                  IF NOT SORTVPZF IS INITIAL.
                    PERFORM AUSGABE_ZENSAL.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.
            IF SAVE_UNTTYP = 'F'.
*         IF  NOT SAVE_FILIALE  IS INITIAL
*         AND NOT *LFA1-LIFNR IS INITIAL.
*           IF BESTVER = ' '
*           OR BESTVER = '1'.
*             IF PSORT = '2'.
**            OR PSORT = '6'
**            OR PSORT = '7'
**            OR PSORT = '8'.
*               PERFORM AUSGABE_ZENSAL.
*               CLEAR SAVE_ZENTRALE.
*               CLEAR SAVE2_ZENTRAL.
*             ENDIF.
*           ENDIF.
*         ENDIF.
*         IF  NOT SAVE_FILIALE  IS INITIAL
*         AND     *LFA1-LIFNR IS INITIAL.
*           IF BESTVER = ' '
*           OR BESTVER = '1'.
*             IF PSORT = '2'.
**            OR PSORT = '6'
**            OR PSORT = '7'
**            OR PSORT = '8'.
*               PERFORM AUSGABE_FILSAL.
*             ENDIF.
*           ENDIF.
*         ENDIF.
            ENDIF.
          ENDIF.
          CLEAR *LFA1.
          CLEAR *LFB1.

          IF NOT SORTVPZF IS INITIAL.
            IF HBSIKH-UNTYP = 'Z'.
              CLEAR SAVE_FILIALE.
            ENDIF.
            IF HBSIKH-UNTYP = 'F'.
*         CLEAR SAVE_ZENTRALE.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDAT.

    AT END OF <S2>.                                        " LFA1-LIFNR.
      IF XSTART = 'J'.
        IF SORTSP = '2'.
          IF LFA1-XCPDK IS INITIAL.
            IF SAVE_UNTTYP = 'Z'.
              DESCRIBE TABLE FILIALEN LINES FILINES.
            ENDIF.
            IF SAVE_UNTTYP = 'F'.
              DESCRIBE TABLE ZENTRALEN LINES ZELINES.
            ENDIF.
            PERFORM AUSGABE_ENDE_POSTEN.

            PERFORM FORM_END.

            IF KANTWORT IS INITIAL.
              PERFORM FORM_START_RA.
              PERFORM AUSGABE_RUECKANTWORT.
              PERFORM FORM_END_RA.
            ENDIF.
            PERFORM FORM_CLOSE.
          ENDIF.

          IF NOT LFA1-XCPDK IS INITIAL.
            FLCPDEND = 'X'.
          ENDIF.
          PERFORM APPEND_ABSTIMMLISTE.
          CLEAR FLCPDEND.
          IF NOT LFA1-XCPDK IS INITIAL.
            CLEAR HWSALDCP.
          ENDIF.

          IF SAVE_UNTTYP = 'Z'.
            IF NOT SAVE_ZENTRALE IS INITIAL.
              PERFORM SUMM_ABSTLI_ZENTRALE.
            ENDIF.
          ENDIF.
          IF SAVE_UNTTYP = 'F'.
            IF NOT SAVE_FILIALE  IS INITIAL.
              PERFORM SUMM_ABSTLI_FILIALE.
            ENDIF.
          ENDIF.

          CLEAR LFA1.
          CLEAR SAVE_UNTTYP.
        ENDIF.
      ENDIF.
    ENDAT.

    AT END OF <S1>.                                        "LFB1-BUKRS.
      SET COUNTRY BKADR-LAND1.
*    PERFORM FORM_CLOSE.
      IF XBRIEF = 'X'.

        GET RUN TIME FIELD TIME.
        TIME6 = TIME - TIME5 - TIME4 - TIME3 - TIME2 - TIME1.

        FORMA = 'A'.                                  "Abstimmliste
        XKNID = ' '.
        PERFORM FORM_OPEN.
        PERFORM FORM_START_LIST.
        PERFORM AUSGABE_ABSTIMMLISTE.
        PERFORM FORM_END.
        PERFORM FORM_CLOSE.

        FORMA = 'E'.                                  "Ergebnistabelle
        XKNID = ' '.
        PERFORM FORM_OPEN.
        PERFORM FORM_START_ET.
        PERFORM AUSGABE_ERGEBNISTABELLE.
        PERFORM FORM_END.
        PERFORM FORM_CLOSE.
      ENDIF.

      PERFORM PRUEFEN_AUSGABE.
      IF AUSGABE = 'X'.
        IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
          PERFORM FIND_ERROR_FORMULAR_KBUKR.
        ELSE.
          PERFORM FIND_ERROR_FORMULAR.
        ENDIF.

        FORMA = 'F'.                                  "Fehlerliste
        XKNID = ' '.
        PERFORM FORM_OPEN.
        PERFORM FORM_START_ER2.
        FLFBUKRS = 'X'.
        PERFORM AUSGABE_ERRORLISTE.
        CLEAR FLFBUKRS.
        PERFORM FORM_END.
        PERFORM FORM_CLOSE.
      ENDIF.
      CLEAR LFB1.
    ENDAT.

  ENDLOOP.

*------ Errorlisten für selektierte Buchungskreise ohne Daten-----------
  PERFORM PRUEFEN_AUSGABE2.
  DESCRIBE TABLE FBUKRS2 LINES FBLINES.
  IF FBLINES GT '000000'.
    LOOP AT FBUKRS2.
      SELECT SINGLE * FROM T001
        WHERE BUKRS = FBUKRS2-BUKRS.
      IF SY-SUBRC = 0.
        PERFORM PRUEFEN_AUSGABE.
        IF AUSGABE = 'X'.
          IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
            GT_KBBUKR-KBUKR = T001-BUKRS.
            PERFORM FIND_ERROR_FORMULAR_KBUKR.
          ELSE.
            PERFORM FIND_ERROR_FORMULAR.
          ENDIF.

          FORMA = 'F'.                         "Fehlerliste
          XKNID = ' '.
          PERFORM FORM_OPEN.
          PERFORM FORM_START_ER2.
          PERFORM AUSGABE_ERRORLISTE.
          IF XSTART IS INITIAL.
            FLFLIST = 'X'.
          ENDIF.
          PERFORM FORM_END.
          PERFORM FORM_CLOSE.
        ENDIF.
      ELSE.
*           Message ?
      ENDIF.
    ENDLOOP.
  ENDIF.

  GET RUN TIME FIELD TIME.
  TIME7 = TIME - TIME6 - TIME5 - TIME4 - TIME3 - TIME2 - TIME1.

  IF NOT SY-BATCH IS INITIAL.
    CALL FUNCTION 'FI_MESSAGE_PROTOCOL'
      EXCEPTIONS
        OTHERS = 1.
  ELSE.
    CALL FUNCTION 'FI_MESSAGE_PRINT'
      EXPORTING
        I_XAUSN = 'X'
        I_COMSG = 0
      EXCEPTIONS
        OTHERS  = 1.
  ENDIF.

  PERFORM ENDE.

*------ Fertigmeldung --------------------------------------------------
  IF SY-SUBRC = 0.
    IF FLFLIST IS INITIAL.
*   IF RF130-LAUFI IS INITIAL.
      IF  UAUSTDAT IS INITIAL
      AND URUECKDA IS INITIAL.
        CASE BESTVER.
          WHEN ' '.
            MESSAGE S337 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                             SY-SLSET(4).
          WHEN '1'.
            MESSAGE S338 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                             SY-SLSET(4).
          WHEN '2'.
            MESSAGE S339 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                             SY-SLSET(4).
        ENDCASE.
      ELSE.
        CASE BESTVER.
          WHEN ' '.
            MESSAGE S340 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                             SY-SLSET(4).
          WHEN '1'.
          WHEN '2'.
            MESSAGE S341 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                             SY-SLSET(4).
        ENDCASE.
      ENDIF.
    ELSE.
      MESSAGE S424 WITH RF130-ABSTIDAT 'SAPF130K'  'F130K'
                                       SY-SLSET(4).
    ENDIF.
  ENDIF.

  IF NOT G_SCMA IS INITIAL.
    PERFORM LOG_ALMSG.
    PERFORM SCHEDMAN_START_STOP USING 'STOP'.
  ENDIF.

*=======================================================================
*       Interne Perform-Routinen
*=======================================================================

*----------------------------------------------------------------------*
* Saldenbestätigung Kreditor Formulardruck                             *
*----------------------------------------------------------------------*
  INCLUDE F130KIA0.

*----------------------------------------------------------------------*
* FORM ADRESSE_KUNDE                                                   *
*----------------------------------------------------------------------*
*ORM ADRESSE_KUNDE.
* SELECT SINGLE * FROM LFA1
*   WHERE LIFNR = LFA1-LIFNR.
*   IF SY-SUBRC NE 0.
*     MESSAGE E356 WITH LFA1-LIFNR.
*   ENDIF.
*
* SELECT SINGLE * FROM LFB1
*   WHERE LIFNR = LFA1-LIFNR
*   AND   BUKRS = LFB1-BUKRS.
*   IF SY-SUBRC NE 0.
*     MESSAGE E357 WITH LFB1-BUKRS LFA1-LIFNR.
*   ENDIF.
*NDFORM.

*----------------------------------------------------------------------*
* FORM APPEND_ABSTIMMLISTE                                             *
*
*----------------------------------------------------------------------*
FORM APPEND_ABSTIMMLISTE.
  CLEAR ABSTLI.
  ABSTLI-FLGSALD    =    '1'.
  IF SAVE_ZENTRALE IS INITIAL.
    IF SAVE_FILIALE IS INITIAL.
      IF FLCPDEND IS INITIAL.
        ABSTLI-KONTO      =    LFA1-LIFNR.          "Lief. bzw. Zentrale
        ABSTLI-NAME1Z     =    LFA1-NAME1.
        ABSTLI-LAND1Z     =    LFA1-LAND1.
        ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        ABSTLI-REGIOZ     =    LFA1-REGIO.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        ABSTLI-CPDKUNDE   =    RF130-EMPFG.         "CPD-Lieferant
        ABSTLI-NAME1C     =    RF130-NAME1.
        ABSTLI-LAND1C     =    RF130-LAND1.
        ABSTLI-PSTLZC     =    RF130-PSTLZ.
        ABSTLI-ORT01C     =    RF130-ORT01.
        ABSTLI-REGIOC     =    RF130-REGIO.
        IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
          ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
        ELSE.
          ABSTLI-BUKRS      =    LFB1-BUKRS.
        ENDIF.
        ABSTLI-HWAER      =    T001-WAERS.
        ABSTLI-GSALDO     =    HWSALD.
        IF HWSALD = 0.
          RF130-ANZNULLS = RF130-ANZNULLS + 1.
        ENDIF.
      ELSE.
        ABSTLI-KONTO      =    LFA1-LIFNR.          "CPD-Konto insgesamt
        ABSTLI-NAME1Z     =    LFA1-NAME1.
        ABSTLI-LAND1Z     =    LFA1-LAND1.
        ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        ABSTLI-REGIOZ     =    LFA1-REGIO.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        ABSTLI-ORT01Z     =    LFA1-ORT01.
        CLEAR ABSTLI-CPDKUNDE.
        CLEAR ABSTLI-NAME1C.
        CLEAR ABSTLI-LAND1C.
        CLEAR ABSTLI-PSTLZC.
        CLEAR ABSTLI-ORT01C.
        CLEAR ABSTLI-REGIOC.
        IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
          ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
        ELSE.
          ABSTLI-BUKRS      =    LFB1-BUKRS.
        ENDIF.
        ABSTLI-HWAER      =    T001-WAERS.
        ABSTLI-GSALDO     =    HWSALDCP.
      ENDIF.
    ELSE.
      ABSTLI-KONTO      =    LFA1-LIFNR.          "dezv. Filiale
      ABSTLI-NAME1Z     =    LFA1-NAME1.
      ABSTLI-LAND1Z     =    LFA1-LAND1.
      ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
      ABSTLI-ORT01Z     =    LFA1-ORT01.
      ABSTLI-REGIOZ     =    LFA1-REGIO.
      ABSTLI-ORT01Z     =    LFA1-ORT01.
      ABSTLI-ORT01Z     =    LFA1-ORT01.
      ABSTLI-UNTYP      =    'F'.
      ABSTLI-FLZEN      =    'F'.
      IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
        ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
      ELSE.
        ABSTLI-BUKRS      =    LFB1-BUKRS.
      ENDIF.
      ABSTLI-HWAER      =    T001-WAERS.
      ABSTLI-GSALDO     =    HWSALD.
      IF HWSALD = 0.
        RF130-ANZNULLS = RF130-ANZNULLS + 1.
      ENDIF.
    ENDIF.
  ELSE.
    ABSTLI-KONTO      =    LFA1-LIFNR.          " Zentrale
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-UNTYP      =    'Z'.
    ABSTLI-FLZEN      =    'Z'.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-HWAER      =    T001-WAERS.
    ABSTLI-GSALDO     =    HWSALD.
    IF HWSALD = 0.
      RF130-ANZNULLS = RF130-ANZNULLS + 1.
    ENDIF.
  ENDIF.
  COLLECT ABSTLI.
ENDFORM.                    "APPEND_ABSTIMMLISTE

*----------------------------------------------------------------------*
* FORM AUFBEREITUNG_BUKRSADRESSE
* Aufbereitung der Buchungskreisadresse je nach Heimatland des Lieferant
*----------------------------------------------------------------------*
FORM AUFBEREITUNG_BUKRSADRESSE.
  MOVE DKADR-LAND1         TO BKADR-INLND.
ENDFORM.                    "AUFBEREITUNG_BUKRSADRESSE

*----------------------------------------------------------------------*
* FORM AUFBEREITUNG_FILIALADRESSE
* Aufbereitung der Filialadresse je nach Heimatland des Buchungskreise
*----------------------------------------------------------------------*
FORM AUFBEREITUNG_FILIALADRESSE.
  IF LFA1-XCPDK IS INITIAL.
    MOVE T001-LAND1         TO FIADR-INLND.
  ENDIF.
ENDFORM.                    "AUFBEREITUNG_FILIALADRESSE

*----------------------------------------------------------------------*
* FORM AUFBEREITUNG_ZENTRALEADRESS
* Aufbereitung der Adresse einer Zentrale je nach Heimatland
* des Buchungskreise
*----------------------------------------------------------------------*
FORM AUFBEREITUNG_ZENTRALEADRESS.
  IF LFA1-XCPDK IS INITIAL.
    MOVE T001-LAND1         TO ADRZE-INLND.
  ENDIF.
ENDFORM.                    "AUFBEREITUNG_ZENTRALEADRESS

*----------------------------------------------------------------------*
* FORM AUFBEREITUNG_KUNDENADRESSE
* Aufbereitung der Lieferantenadresse je nach Heimatland des
* Buchungskreise
*----------------------------------------------------------------------*
FORM AUFBEREITUNG_KUNDENADRESSE.
  MOVE T001-LAND1         TO DKADR-INLND.

  SET COUNTRY DKADR-LAND1.
ENDFORM.                    "AUFBEREITUNG_KUNDENADRESSE

*----------------------------------------------------------------------*
* FORM AUFBEREITUNG_RUECKANTWORT
* Aufbereitung der Rückantwortadresse je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM AUFBEREITUNG_RUECKANTWORT.
  MOVE DKADR-LAND1         TO RAADR-INLND.
ENDFORM.                    "AUFBEREITUNG_RUECKANTWORT

*----------------------------------------------------------------------*
* FORM AUTHORITYCHECK_LFA1                                             *
*----------------------------------------------------------------------*
FORM AUTHORITYCHECK_LFA1.
  IF NOT ( LFA1-BEGRU IS INITIAL ).
    AUTHORITY-CHECK OBJECT 'F_LFA1_BEK'
                    ID     'BRGRU' FIELD LFA1-BEGRU
                    ID      'ACTVT' FIELD '03'.
    IF SY-SUBRC NE 0.
      PERFORM MESSAGE_AUTH_LFA1.
      REJECT.
    ENDIF.
    AUTHORITY-CHECK OBJECT 'F_BKPF_BEK'
                    ID     'BRGRU' FIELD LFA1-BEGRU
                    ID      'ACTVT' FIELD '03'.
    IF SY-SUBRC NE 0.
      PERFORM MESSAGE_AUTH_LFA1.
      REJECT.
    ENDIF.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'F_LFA1_GEN'
           ID 'ACTVT' FIELD '03'.
  IF SY-SUBRC NE 0.
    PERFORM MESSAGE_AUTH_LFA1.
    REJECT.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'F_LFA1_GRP'
           ID 'KTOKK' FIELD LFA1-KTOKK
           ID 'ACTVT' FIELD '03'.
  IF SY-SUBRC NE 0.
    PERFORM MESSAGE_AUTH_LFA1.
    REJECT.
  ENDIF.
ENDFORM.                    "AUTHORITYCHECK_LFA1


*----------------------------------------------------------------------*
* FORM AUTHORITYCHECK_LFB1
*----------------------------------------------------------------------*
FORM AUTHORITYCHECK_LFB1.
  IF NOT ( LFB1-BEGRU IS INITIAL ).
    AUTHORITY-CHECK OBJECT 'F_LFA1_BEK'
                    ID     'BRGRU' FIELD LFB1-BEGRU
                    ID     'ACTVT' FIELD '03'.
    IF SY-SUBRC NE 0.
      PERFORM MESSAGE_AUTH_LFB1.
      REJECT.
    ENDIF.
    AUTHORITY-CHECK OBJECT 'F_BKPF_BEK'
                    ID     'BRGRU' FIELD LFB1-BEGRU
                    ID     'ACTVT' FIELD '03'.
    IF SY-SUBRC NE 0.
      PERFORM MESSAGE_AUTH_LFB1.
      REJECT.
    ENDIF.
  ENDIF.
  AUTHORITY-CHECK OBJECT 'F_LFA1_BUK'
                  ID     'BUKRS' FIELD SAVE_BUKRS
                  ID     'ACTVT' FIELD '03'.
  IF SY-SUBRC NE 0.
    PERFORM MESSAGE_AUTH_BUKRS.
    REJECT.
  ENDIF.
ENDFORM.                    "AUTHORITYCHECK_LFB1

*----------------------------------------------------------------------*
* FORM CHECK_BEWEGUNG                                                  *
* Checks ob Konten in der in Tabelle KBWDT angegebenen Zeit            *
* bewegt wurden                                                        *
*----------------------------------------------------------------------*
FORM CHECK_BEWEGUNG.
  CLEAR REFE1.
  IF NOT LFA1-XCPDK IS INITIAL.
    LOOP AT HBSIKCPD.
      IF NOT KBEWEG IS INITIAL.
        IF SAVE5_BUKRS NE LFB1-BUKRS.
          SAVE5_BUKRS = LFB1-BUKRS.
          PERFORM AKTYEAR.
        ENDIF.
        IF HBSIKCPD-GJAHR IN KBWDT.
          IF NOT HBSIKCPD-GJAHR GT KBWDT-HIGH.   " nötig bei Sign = E
            REFE1 = REFE1 + 1.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ELSE.
    IF FLZENTCH = 'X'.
      LOOP AT ZENTUFIL.
        IF NOT KBEWEG IS INITIAL.
          IF SAVE5_BUKRS NE ZENTUFIL-BUKRS.
            SAVE5_BUKRS = ZENTUFIL-BUKRS.
            PERFORM AKTYEAR.
          ENDIF.
          IF ZENTUFIL-GJAHR IN KBWDT.
            IF NOT ZENTUFIL-GJAHR GT KBWDT-HIGH.
              REFE1 = REFE1 + 1.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.
    IF FLFILICH = 'X'.
      LOOP AT FILUZENTH.
        IF NOT KBEWEG IS INITIAL.
          IF SAVE5_BUKRS NE FILUZENTH-BUKRS.
            SAVE5_BUKRS = FILUZENTH-BUKRS.
            PERFORM AKTYEAR.
          ENDIF.
          IF FILUZENTH-GJAHR IN KBWDT.
            IF NOT FILUZENTH-GJAHR GT KBWDT-HIGH.
              REFE1 = REFE1 + 1.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.

  IF NOT KBEWEG IS INITIAL.
    IF NOT REFE1 IS INITIAL.
      BEWEGUNG = 'X'.
    ENDIF.
  ENDIF.
ENDFORM.                    "CHECK_BEWEGUNG

*----------------------------------------------------------------------*
* FORM CHECK_CPD_KUNDE                                                 *
* Checks für CPD-Lieferanten analog der Checks für Nicht-CPD-Lieferanten
*----------------------------------------------------------------------*
FORM CHECK_CPD_KUNDE.
  CLEAR NEGCHECK.
  IF ULINES GT '000000'.
    PERFORM CHECK_UMSATZ.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

  IF GSLINES GT '000000'.
    PERFORM CHECK_SALDEN.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

* PERFORM MARK_NULLSALDO.


  IF NOT KBEWEG IS INITIAL.
    CLEAR BEWEGUNG.
    PERFORM CHECK_BEWEGUNG.
  ENDIF.


  IF NEGCHECK NE 'X'.
*-------Check ob Sonderhauptbuchkennzeichen-----------------------------
*-------hier vorgenommen, damit Logik gleich bei allen Konten-----------
    IF NOT KBEWEG IS INITIAL.
*-------Check ob Lieferant Bewegungen hatte-----------------------------
      IF KBEWES = '1'.
        IF BEWEGUNG NE 'X'.
*-------Weiterverarbeitung des LFA1 und HBSIK---------------------------
          PERFORM HBSIKCPD_VERARBEITEN.
        ENDIF.
      ENDIF.
      IF KBEWES = '2'.
        IF BEWEGUNG = 'X'.
*-------Weiterverarbeitung des LFA1 und HBSIK---------------------------
          PERFORM HBSIKCPD_VERARBEITEN.
        ENDIF.
      ENDIF.
    ELSE.
*-------Weiterverarbeitung des LFA1 und HBSIK---------------------------
      PERFORM HBSIKCPD_VERARBEITEN.
    ENDIF.
  ENDIF.
ENDFORM.                    "CHECK_CPD_KUNDE

*----------------------------------------------------------------------*
* FORM CHECK_FILIALE                                                   *
* Checks für Filialen mit dezentraler Verarbeitung                     *
* analog der Checks für Nicht-CPD-Lieferanten                          *
*----------------------------------------------------------------------*
FORM CHECK_FILIALE.
  CLEAR NEGCHECK.

  IF      FILUZENTH-DIREKT  IS INITIAL
  AND NOT FILUZENTH-NULLSAL IS INITIAL.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      PERFORM FILIALE3_KBUKR.
    ELSE.
      PERFORM FILIALE3.
    ENDIF.

    CLEAR NCHECKSO.

    INCLUDE F130KA1C.

    INCLUDE F130KB1C.

    IF NOT NCHECKSO IS INITIAL.
      NEGCHECK = 'X'.
    ENDIF.
  ENDIF.

  IF ULINES GT '000000'.
    PERFORM CHECK_UMSATZ.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

  IF GSLINES GT '000000'.
    PERFORM CHECK_SALDEN.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

* PERFORM MARK_NULLSALDO.

  IF NOT KBEWEG IS INITIAL.
    CLEAR BEWEGUNG.
    PERFORM CHECK_BEWEGUNG.
  ENDIF.

  CLEAR SALDCHECK.
  LOOP AT FILUZENTH.
    SALDCHECK = SALDCHECK + FILUZENTH-DMSHB.
  ENDLOOP.
  IF SALDCHECK = 0.
    LOOP AT FILUZENTH.
      FILUZENTH-NULLSA2 = 'X'.
      MODIFY FILUZENTH.
    ENDLOOP.
  ENDIF.
  CLEAR SALDCHECK.

  IF NEGCHECK NE 'X'.
*-------Check ob Sonderhauptbuchkennzeichen-----------------------------
*-------hier vorgenommen, damit Logik gleich bei allen Konten-----------
    IF NOT KBEWEG IS INITIAL.
*-------Check ob Lieferant Bewegungen hatte-----------------------------
      IF KBEWES = '1'.
        IF BEWEGUNG NE 'X'.
*-------Weiterverarbeitung der Teabelle FILUZENTH-----------------------
          IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
            PERFORM FILUZENTH_KBUKRS_VERARBEITEN.
          ELSE.
            PERFORM FILUZENTH_VERARBEITEN.
          ENDIF.
        ELSE.
          LOOP AT FILUZENTH.
            PERFORM MARK_ZENFIL7.
          ENDLOOP.
        ENDIF.
      ENDIF.
      IF KBEWES = '2'.
        IF BEWEGUNG = 'X'.
*-------Weiterverarbeitung der Teabelle FILUZENTH-----------------------
          IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
            PERFORM FILUZENTH_KBUKRS_VERARBEITEN.
          ELSE.
            PERFORM FILUZENTH_VERARBEITEN.
          ENDIF.
        ELSE.
          LOOP AT FILUZENTH.
            PERFORM MARK_ZENFIL7.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ELSE.
*-------Weiterverarbeitung der Teabelle FILUZENTH-----------------------
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
        PERFORM FILUZENTH_KBUKRS_VERARBEITEN.
      ELSE.
        PERFORM FILUZENTH_VERARBEITEN.
      ENDIF.
    ENDIF.
  ELSE.
    LOOP AT FILUZENTH.
      PERFORM MARK_ZENFIL7.
    ENDLOOP.
  ENDIF.
ENDFORM.                    "CHECK_FILIALE

*----------------------------------------------------------------------*
* FORM CHECK_ZENTRALE                                                  *
* Checks für Zentralen die nicht nur zentral verwaltete Filialen haben *
* analog der Checks für Nicht-CPD-Lieferanten                          *
*----------------------------------------------------------------------*
FORM CHECK_ZENTRALE.
  CLEAR NEGCHECK.
  IF ULINES GT '000000'.
    PERFORM CHECK_UMSATZ.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

  IF GSLINES GT '000000'.
    PERFORM CHECK_SALDEN.
*   CHECK NEGCHECK NE 'X'.
  ENDIF.

* PERFORM MARK_NULLSALDO.


  IF NOT KBEWEG IS INITIAL.
    CLEAR BEWEGUNG.
    PERFORM CHECK_BEWEGUNG.
  ENDIF.


  IF NEGCHECK NE 'X'.
*-------Check ob Sonderhauptbuchkennzeichen-----------------------------
*-------hier vorgenommen, damit Logik gleich bei allen Konten-----------
    IF NOT KBEWEG IS INITIAL.
*-------Check ob Lieferant Bewegungen hatte-----------------------------
      IF KBEWES = '1'.
        IF BEWEGUNG NE 'X'.
*-------Weiterverarbeitung der Tabelle ZENTUFIL-------------------------
          PERFORM ZENTUFIL_VERARBEITEN.
        ELSE.
          PERFORM MARK_ZENFIL8.
        ENDIF.
      ENDIF.
      IF KBEWES = '2'.
        IF BEWEGUNG = 'X'.
*-------Weiterverarbeitung der Tabelle ZENTUFIL-------------------------
          PERFORM ZENTUFIL_VERARBEITEN.
        ELSE.
          PERFORM MARK_ZENFIL8.
        ENDIF.
      ENDIF.
    ELSE.
*-------Weiterverarbeitung der Tabelle ZENTUFIL-------------------------
      PERFORM ZENTUFIL_VERARBEITEN.
    ENDIF.
  ELSE.
    PERFORM MARK_ZENFIL8.
  ENDIF.
ENDFORM.                    "CHECK_ZENTRALE

*----------------------------------------------------------------------*
* FORM CHECK_SALDEN                                                    *
* Checks für CPD-Lieferanten analog der Checks für Nicht-CPD-Lieferanten
*----------------------------------------------------------------------*
FORM CHECK_SALDEN.
  CLEAR SALDCHECK.
  IF NOT LFA1-XCPDK IS INITIAL.
    LOOP AT HBSIKCPD.
      SALDCHECK = SALDCHECK + HBSIKCPD-DMSHB.
      IF ( NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL )
                                         OR KONZVER IS INITIAL.
        SAVE8_BUKRS = HBSIKCPD-BUKRS.
      ENDIF.
    ENDLOOP.
  ELSE.
    IF FLZENTCH = 'X'.
      LOOP AT ZENTUFIL.
        SALDCHECK = SALDCHECK + ZENTUFIL-DMSHB.
        IF ( NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL )
           OR KONZVER IS INITIAL.
          SAVE8_BUKRS = ZENTUFIL-BUKRS.
        ENDIF.
      ENDLOOP.
    ENDIF.
    IF FLFILICH = 'X'.
      LOOP AT FILUZENTH.
        SALDCHECK = SALDCHECK + FILUZENTH-DMSHB.
        IF ( NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL )
           OR KONZVER IS INITIAL.
          SAVE8_BUKRS = FILUZENTH-BUKRS.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    SAVE8_BUKRS = GT_KBUKR-LOW.
  ENDIF.
* MOVE SAVE8_BUKRS TO HT001-BUKRS.
  READ TABLE HT001
    WITH KEY BUKRS = SAVE8_BUKRS.
  WRITE SALDCHECK TO CHECK2 DECIMALS 0 CURRENCY HT001-WAERS.
  TRANSLATE CHECK2 USING '. , '.
  CONDENSE  CHECK2 NO-GAPS.
  MOVE  CHECK2 TO CHECK.
*- Bei 0,xxx Werten wird immer auf-/abgerundet------------------------*
*- ansonsten wird kaufmännisch gerundet-------------------------------*
  IF  CHECK      =  0
  AND SALDCHECK  NE 0.
    IF SALDCHECK GT 0.
      CHECK      = 1.
    ELSE.
      CHECK      = -1.
    ENDIF.
  ENDIF.
  IF NOT CHECK IN GSALDOD.
    NEGCHECK = 'X'.
  ENDIF.
ENDFORM.                    "CHECK_SALDEN

*----------------------------------------------------------------------*
* FORM CHECK_UMSATZ                                                    *
* Checks für CPD-Lieferanten analog der Checks für Nicht-CPD-Lieferanten
*----------------------------------------------------------------------*
FORM CHECK_UMSATZ.
  CLEAR DUMSATZ.
  IF NOT LFA1-XCPDK IS INITIAL.
    LOOP AT HBSIKCPD.
      IF ULINES GT '000000'.
        SAVE8_BUKRS = HBSIKCPD-BUKRS.
        MOVE HBSIKCPD-BSCHL TO UMSATZW-BSCHL.
        READ TABLE UMSATZW.
        IF SY-SUBRC = '0'.
          MOVE HBSIKCPD-GJAHR TO MOUGJU.
          MOVE HBSIKCPD-MONAT TO MOUGJU+4(2).

          IF MOUGJU IN UMOUGJ.
            DUMSATZ =  DUMSATZ + HBSIKCPD-DMSHB.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ELSE.
    IF FLZENTCH = 'X'.
      LOOP AT ZENTUFIL.
        IF ULINES GT '000000'.
          SAVE8_BUKRS = ZENTUFIL-BUKRS.
          MOVE ZENTUFIL-BSCHL TO UMSATZW-BSCHL.
          READ TABLE UMSATZW.
          IF SY-SUBRC = '0'.
            MOVE ZENTUFIL-GJAHR TO MOUGJU.
            MOVE ZENTUFIL-MONAT TO MOUGJU+4(2).

            IF MOUGJU IN UMOUGJ.
              DUMSATZ =  DUMSATZ + ZENTUFIL-DMSHB.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.
    IF FLFILICH = 'X'.
      LOOP AT FILUZENTH.
        IF ULINES GT '000000'.
          SAVE8_BUKRS = FILUZENTH-BUKRS.
          MOVE FILUZENTH-BSCHL TO UMSATZW-BSCHL.
          READ TABLE UMSATZW.
          IF SY-SUBRC = '0'.
            MOVE FILUZENTH-GJAHR TO MOUGJU.
            MOVE FILUZENTH-MONAT TO MOUGJU+4(2).


            IF MOUGJU IN UMOUGJ.
              DUMSATZ =  DUMSATZ + FILUZENTH-DMSHB.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    SAVE8_BUKRS = GT_KBUKR-LOW.
  ENDIF.

  READ TABLE HT001
    WITH KEY BUKRS = SAVE8_BUKRS.
  WRITE DUMSATZ TO CHECK2 DECIMALS 0 CURRENCY HT001-WAERS.
  TRANSLATE CHECK2 USING '. , '.
  CONDENSE  CHECK2 NO-GAPS.
  MOVE  CHECK2 TO CHECK.
*- Bei 0,xxx Werten wird immer auf-/abgerundet------------------------*
*- ansonsten wird kaufmännisch gerundet-------------------------------*
  IF  CHECK      =  0
  AND DUMSATZ    NE 0.
    IF DUMSATZ   GT 0.
      CHECK      = 1.
    ELSE.
      CHECK      = -1.
    ENDIF.
  ENDIF.
  IF NOT CHECK IN UMSATZ.
    NEGCHECK = 'X'.
  ENDIF.

ENDFORM.                    "CHECK_UMSATZ

*----------------------------------------------------------------------*
* FORM CPD_Konten.                                                     *
* Checks und weiterverarbeitung bei CpD-Konten                       *
*----------------------------------------------------------------------*
FORM CPD_KONTEN.
  SORT HBSIK BY EMPFG BLBEARB.
  CLEAR ENDE.
  REFRESH CPDKUNDEN.
  CLEAR   CPDKUNDEN.

  WHILE ENDE NE 'X'.

    LOOP AT HBSIK.
      IF HBSIK-BLBEARB = ' ' AND SATZCPDK IS INITIAL.
        SAVE_EMPFG = HBSIK-EMPFG.
        SATZCPDK = 'X'.
      ENDIF.

      IF NOT SAVE_EMPFG IS INITIAL.
        IF HBSIK-EMPFG = SAVE_EMPFG.
          MOVE-CORRESPONDING HBSIK TO HBSIKCPD.
          APPEND HBSIKCPD.
          HBSIK-BLBEARB = 'X'.
          MODIFY HBSIK.
        ELSE.
          EXIT.
        ENDIF.
      ENDIF.
    ENDLOOP.

    IF NOT SATZCPDK IS INITIAL.
      PERFORM CHECK_CPD_KUNDE.
    ELSE.
      ENDE = 'X'.
    ENDIF.

    CLEAR SATZCPDK.
    CLEAR SAVE_EMPFG.
    REFRESH HBSIKCPD.
    CLEAR   HBSIKCPD.
  ENDWHILE.
ENDFORM.                    "CPD_KONTEN

*----------------------------------------------------------------------*
* FORM ENDE
*----------------------------------------------------------------------*
FORM ENDE.
  IF XOPEN = ' '.
    MESSAGE S359.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG.
    ENDIF.
  ENDIF.
  IF XOPEN = 'Y'.
    CLEAR SY-SUBRC.
  ENDIF.
ENDFORM.                    "ENDE

*----------------------------------------------------------------------*
* FORM FORM_CHECK
*----------------------------------------------------------------------*
FORM FORM_CHECK.
  LOOP AT HITCTG
    WHERE TDPAGE = 'AS_FIRST'.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    OLDFORM = 'X'.
  ENDIF.
ENDFORM.                    "FORM_CHECK

*----------------------------------------------------------------------*
* FORM FORM_CLOSE
*----------------------------------------------------------------------*
FORM FORM_CLOSE.
******************** JK- EMAIL*****************

*CALL FUNCTION 'READ_TEXT'
*  EXPORTING
**   CLIENT                        = SY-MANDT
*    ID                            = 'ST'
*    LANGUAGE                      = SY-LANGU
*    NAME                          = 'ZCUS_BAL_CONF'
*    OBJECT                        = 'TEXT'
**   ARCHIVE_HANDLE                = 0
**   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        = LS_HEAD
**   OLD_LINE_COUNTER              =
*  TABLES
*    LINES                         = LT_LINES
* EXCEPTIONS
*   ID                            = 1
*   LANGUAGE                      = 2
*   NAME                          = 3
*   NOT_FOUND                     = 4
*   OBJECT                        = 5
*   REFERENCE_CHECK               = 6
*   WRONG_ACCESS_TO_ARCHIVE       = 7
*   OTHERS                        = 8
*          .
*IF SY-SUBRC <> 0.
** Implement suitable error handling here
*ENDIF.

*  DATA : t_fimsg type fimsg occurs 0 ,
*        c_itcpo type itcpo.
*   DATA : I_BKORM TYPE BKORM,
*          I_KOART TYPE KOART.
*   CALL FUNCTION 'ZPROCESS_00002310'
*   EXPORTING
*      I_BKORM                = I_BKORM
*      I_KOART                = I_KOART
**      I_KNA1                 =
**      I_KNB1                 =
**      I_LFA1                 =
**      I_LFB1                 =
*    TABLES
*       T_FIMSG                = T_FIMSG
*    CHANGING
*       C_FINAA                = FINAA
*       C_ITCPO                = ITCPO.
**      C_ARCHIVE_INDEX        =
**      C_ARCHIVE_PARAMS       =
**                      ******************************************.

  CASE FINAA-NACHA.
    WHEN 'I'.
      CLEAR HANSWER.
      CLEAR LINECNT.
      IF NOT DDEST IS INITIAL.
        CLEAR   HOTFDATA.
        REFRESH HOTFDATA.
        CALL FUNCTION 'CLOSE_FORM'
          IMPORTING
            RESULT   = ITCPP
          TABLES
            OTFDATA  = HOTFDATA
          EXCEPTIONS
            UNOPENED = 3.
        IF NOT ITCPP-TDPAGES IS INITIAL.
          IF NOT ITCPO-TDPREVIEW IS INITIAL.
            ITCPP-TDNOPRINT = 'X'.
            CALL FUNCTION 'DISPLAY_OTF'
              EXPORTING
                CONTROL = ITCPP
              IMPORTING
                RESULT  = ITCPP
              TABLES
                OTF     = HOTFDATA
              EXCEPTIONS
                OTHERS  = 1.

            CALL FUNCTION 'CORRESPONDENCE_POPUP_EMAIL'
              EXPORTING
                I_INTAD  = FINAA-INTAD
              IMPORTING
                E_ANSWER = HANSWER
                E_INTAD  = FINAA-INTAD
              EXCEPTIONS
                OTHERS   = 1.
          ENDIF.

          IF HANSWER = SPACE OR HANSWER = 'J'.
            HFORMAT = FINAA-TEXTF.
            IF HFORMAT IS INITIAL.
              HFORMAT = 'PDF'.               "PDF als Default
            ENDIF.
            CLEAR HTLINE. REFRESH HTLINE.
            DATA : LD_TEXT_EXISTING, LT_LINES TYPE SOLI_TAB,
            LT_SOLIX_DUMMY TYPE SOLIX_TAB,
            LD_ERROR.
            PERFORM CHECK_MAIL_TEXT IN PROGRAM SAPF130D USING LANGUAGE FINAA
                  CHANGING LD_TEXT_EXISTING LT_LINES.
            REFRESH LT_SOLIX_DUMMY[].
            PERFORM SEND_MAIL_WITH_ATTACHM IN PROGRAM SAPF130D
                                           TABLES HOTFDATA
                                                  LT_SOLIX_DUMMY LT_LINES
                                           USING ' ' FINAA FSABE-USRNAM
                                           CHANGING LD_ERROR.
            IF  LD_ERROR = ' '.
              IF ITCPO-TDARMOD = '3'. " note 1493574
                CALL FUNCTION 'CONVERT_OTF_AND_ARCHIVE'
                  EXPORTING
                    ARC_P  = H_ARCHIVE_PARAMS
                    ARC_I  = H_ARCHIVE_INDEX
                  TABLES
                    OTF    = HOTFDATA
                  EXCEPTIONS
                    OTHERS = 1.
              ENDIF.
              COMMIT WORK.
              IF NOT G_SCMA IS INITIAL.   " Schedule Manager
                PERFORM LOG_ALMSG_VAR USING 'FB' 'S' '696' FINAA-INTAD
                      ' ' ' ' ' '.
              ENDIF.
            ELSE.
*           error message
              DATA LS_ERROR TYPE STRING.
              CONCATENATE LFA1-LIFNR LFB1-BUKRS FINAA-INTAD TEXT-997
                           INTO LS_ERROR SEPARATED BY SPACE.
              DATA LS_FIMSG LIKE FIMSG.
              LS_FIMSG-MSGID =  'FB'. LS_FIMSG-MSGTY = 'W'.
              LS_FIMSG-MSGNO = 696.   LS_FIMSG-MSGV1 = LS_ERROR.
              CONDENSE LS_FIMSG-MSGV1.
              CALL FUNCTION 'FI_MESSAGE_COLLECT'
                EXPORTING
                  I_FIMSG = LS_FIMSG
                  I_XAPPN = 'X'
                EXCEPTIONS
                  OTHERS  = 1.
            ENDIF.
          ENDIF.
        ENDIF.
      ELSE.
        CALL FUNCTION 'CLOSE_FORM'
          EXCEPTIONS
            UNOPENED = 3.
      ENDIF.
    WHEN OTHERS.
      IF NOT DDEST IS INITIAL.

        IF EMAIL NE 'X'.

          CALL FUNCTION 'CLOSE_FORM'
            IMPORTING
              RESULT = ITCPP.
          IF FINAA-NACHA = 2.
            COMMIT WORK.
          ENDIF.
************************************************************************
        ELSE.
          IF SY-HOST EQ 'SAPQLT' OR SY-HOST EQ 'SAPDEV'.  "22.2.22
            MESSAGE 'EMAIL NOT ALLOWED' TYPE 'E'.
          ELSE.
            CALL FUNCTION 'CLOSE_FORM'
              IMPORTING
                RESULT  = ITCPP
              TABLES
                OTFDATA = L_OTF_DATA.

            CALL FUNCTION 'CONVERT_OTF'
              EXPORTING
                FORMAT       = 'PDF'
              IMPORTING
                BIN_FILESIZE = L_BIN_FILESIZE
              TABLES
                OTF          = L_OTF_DATA
                LINES        = L_ASC_DATA.

            CALL FUNCTION 'SX_TABLE_LINE_WIDTH_CHANGE'
              EXPORTING
                LINE_WIDTH_DST = '255'
              TABLES
                CONTENT_IN     = L_ASC_DATA
                CONTENT_OUT    = OBJBIN.

*        WRITE S_BUDAT-LOW TO WA_D1 DD/MM/YYYY.
*        WRITE S_BUDAT-HIGH TO WA_D2 DD/MM/YYYY.

            DESCRIBE TABLE OBJBIN LINES RIGHE_ATTACHMENT.
*          OBJTXT = 'You are requested to mail your confirmation directly to our auditors at "bcllauditor1@gmail.com"'.
*          APPEND OBJTXT.
*          CONDENSE OBJTXT.
*          OBJTXT = 'Option 1 - Take printout of the attached PDF sign and stamp the confirmation and mail the scan copy of the same to "bcllauditor1@gmail.com".'.
*          CONDENSE OBJTXT.
*          APPEND OBJTXT.
*          CONDENSE OBJTXT.
*          OBJTXT = 'Option 2 - Provide your confirmation in the body of the mail and send to our auditors at "bcllauditor1@gmail.com" alongiwth below attached PDF file.'.
*          APPEND OBJTXT.
*          OBJTXT = 'While reverting back, please do not use "reply/reply all" options. You are requested to "forward" your confirmation along with below attached file, directly to our auditors email id - "bcllauditor1@gmail.com"'.
*          CONDENSE OBJTXT.
*          APPEND OBJTXT.

*          OBJTXT = '                                 '.APPEND OBJTXT.
*          OBJTXT = 'BLUE CROSS LABORATORIES LTD.'.APPEND OBJTXT.

            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                CLIENT                  = SY-MANDT
                ID                      = 'FIKO'
                LANGUAGE                = SY-LANGU
                NAME                    = 'ZVEN_BAL_CONF'
                OBJECT                  = 'TEXT'
*               ARCHIVE_HANDLE          = 0
*               LOCAL_CAT               = ' '
* IMPORTING
*               HEADER                  = LS_HEAD
*               OLD_LINE_COUNTER        =
              TABLES
                LINES                   = RITEXT1
              EXCEPTIONS
                ID                      = 1
                LANGUAGE                = 2
                NAME                    = 3
                NOT_FOUND               = 4
                OBJECT                  = 5
                REFERENCE_CHECK         = 6
                WRONG_ACCESS_TO_ARCHIVE = 7
                OTHERS                  = 8.
            IF SY-SUBRC <> 0.
* Implement suitable error handling here
            ENDIF.

*
*          BREAK-POINT.
*
            LOOP AT RITEXT1."WHERE tdline NE ' '.
**            CONDENSE RITEXT1-TDLINE.
*
*            IF RITEXT1-LINE IS NOT  INITIAL   .
*
              REPLACE '<(>' WITH SPACE INTO RITEXT1-TDLINE .
              REPLACE '<)>' WITH SPACE INTO RITEXT1-TDLINE .
              MOVE RITEXT1-TDLINE TO OBJTXT.
              APPEND OBJTXT.
*              MOVE RITEXT1-LINE TO W_ITEXT3.
*              CONCATENATE R11 W_ITEXT3  INTO R11.
**                  SEPARATED BY SPACE.
*
*            ENDIF.
            ENDLOOP.



            DESCRIBE TABLE OBJTXT LINES RIGHE_TESTO.
            DOC_CHNG-OBJ_NAME = 'URGENT'.
            DOC_CHNG-EXPIRY_DAT = SY-DATUM + 10.
            CONDENSE LTX.
            CONDENSE OBJTXT.
*      CONCATENATE 'SR9 for the period' ltx '-' INTO doc_chng-obj_descr SEPARATED BY space.
            CONCATENATE 'VENDOR BALANCE CONFIRMATION: ' '.' INTO DOC_CHNG-OBJ_DESCR SEPARATED BY SPACE.
            DOC_CHNG-SENSITIVTY = 'F'.
            DOC_CHNG-DOC_SIZE = RIGHE_TESTO * 255 .

            CLEAR OBJPACK-TRANSF_BIN.
            OBJPACK-TRANSF_BIN = ''.
            OBJPACK-HEAD_START = 000000000000001.
            OBJPACK-HEAD_NUM = 000000000000001.
            OBJPACK-BODY_START = 000000000000002.
            OBJPACK-BODY_NUM = 000000000000028.
            OBJPACK-DOC_TYPE = 'RAW'.
            APPEND OBJPACK.

            OBJPACK-TRANSF_BIN = 'X'.
            OBJPACK-HEAD_START = 1.
            OBJPACK-HEAD_NUM = 0.
            OBJPACK-BODY_START = 1.
            OBJPACK-BODY_NUM = RIGHE_ATTACHMENT.
            OBJPACK-DOC_TYPE = 'PDF'.
            OBJPACK-OBJ_NAME = 'TEST'.
            CONDENSE LTX.



*      CONCATENATE 'SR9 ' ltx  'FOR THE PERIOD' wa_d1 'TO' wa_d2 INTO objpack-obj_descr SEPARATED BY space.
            CONCATENATE 'Balance confirmation' '.' INTO OBJPACK-OBJ_DESCR SEPARATED BY SPACE.
            OBJPACK-DOC_SIZE = RIGHE_ATTACHMENT * 255.
            APPEND OBJPACK.
            CLEAR OBJPACK.

*      LOOP AT it_TAM2 INTO wa_TAM2 WHERE ZPERNR = wa_TAd2-ZPERNR.
*    READ TABLE it_mail1 INTO wa_mail1 WITH KEY lifnr = wa_tab4-lifnr.
*    IF sy-subrc EQ 0.
*      MESSAGE 'EMAIL SENT' TYPE 'I'.
            SELECT SINGLE * FROM LFA1 WHERE LIFNR EQ LFA1-LIFNR.
            IF SY-SUBRC EQ 0.
              SELECT * FROM ADR6 INTO TABLE IT_ADR6 WHERE ADDRNUMBER EQ LFA1-ADRNR.
*  loop at it_mail1 into wa_mail1.
*        RECLIST-RECEIVER =   UEMAIL.
              LOOP AT IT_ADR6 INTO WA_ADR6 WHERE ADDRNUMBER EQ LFA1-ADRNR.
*            SELECT SINGLE * FROM ADR6 WHERE ADDRNUMBER EQ WA_LFA1-ADRNR.
*            IF SY-SUBRC EQ 0.
*          RECLIST-RECEIVER =   'jyotsna@bluecrosslabs.com'.
*              if wa_adr6-smtp_addr ne  'h.shet@bluecrosslabs.com'.
                RECLIST-RECEIVER =   WA_ADR6-SMTP_ADDR.
*                 RECLIST-RECEIVER =   'sabu@bluecrosslabs.com'.
                RECLIST-EXPRESS = 'X'.
                RECLIST-REC_TYPE = 'U'.
                RECLIST-NOTIF_DEL = 'X'. " request delivery notification
                RECLIST-NOTIF_NDEL = 'X'. " request not delivered notification
                APPEND RECLIST.
                CLEAR RECLIST.
*            ENDIF.
              ENDLOOP.
*            select receiver into table receiver_e from  reclist where receiver like 'BLUECROSS%'.
              DELETE RECLIST WHERE RECEIVER IN LR_STR.
*            RECLIST-RECEIVER =   'jyotsnakumbhare@gmail.com'.
*              reclist-receiver =   'bcllauditor1@gmail.com'.
              RECLIST-RECEIVER =   'audit.bluecross@bansimehta.com'.
              RECLIST-EXPRESS = 'X'.
              RECLIST-REC_TYPE = 'U'.
              RECLIST-NOTIF_DEL = 'X'. " request delivery notification
              RECLIST-NOTIF_NDEL = 'X'. " request not delivered notification
              RECLIST-COPY = 'X'.
              APPEND RECLIST.
              CLEAR RECLIST.

*              reclist-receiver =   'amit.p@bluecrosslabs.com'.
              RECLIST-RECEIVER =   'sandeep.s@bluecrosslabs.com'.  "4.3.25
              RECLIST-EXPRESS = 'X'.
              RECLIST-REC_TYPE = 'U'.
              RECLIST-NOTIF_DEL = 'X'. " request delivery notification
              RECLIST-NOTIF_NDEL = 'X'. " request not delivered notification
              RECLIST-BLIND_COPY = 'X'.
              APPEND RECLIST.
              CLEAR RECLIST.
            ENDIF.
*  endif.
*      ENDLOOP.

            DESCRIBE TABLE RECLIST LINES MCOUNT.
            IF MCOUNT > 0.
              DATA: SENDER LIKE SOEXTRECI1-RECEIVER.
**ADDED BY SATHISH.B
              TYPES: BEGIN OF T_USR21,
                       BNAME      TYPE USR21-BNAME,
                       PERSNUMBER TYPE USR21-PERSNUMBER,
                       ADDRNUMBER TYPE USR21-ADDRNUMBER,
                     END OF T_USR21.

              TYPES: BEGIN OF T_ADR6,
                       ADDRNUMBER TYPE USR21-ADDRNUMBER,
                       PERSNUMBER TYPE USR21-PERSNUMBER,
                       SMTP_ADDR  TYPE ADR6-SMTP_ADDR,
                     END OF T_ADR6.

              DATA: IT_USR21 TYPE TABLE OF T_USR21,
                    WA_USR21 TYPE T_USR21,
                    IT_ADR6  TYPE TABLE OF T_ADR6,
                    WA_ADR6  TYPE T_ADR6.
              SELECT  BNAME PERSNUMBER ADDRNUMBER FROM USR21 INTO TABLE IT_USR21
                  WHERE BNAME = SY-UNAME.
              IF SY-SUBRC = 0.
                SELECT ADDRNUMBER PERSNUMBER SMTP_ADDR FROM ADR6 INTO TABLE IT_ADR6
                  FOR ALL ENTRIES IN IT_USR21 WHERE ADDRNUMBER = IT_USR21-ADDRNUMBER
                                              AND   PERSNUMBER = IT_USR21-PERSNUMBER.
              ENDIF.

              LOOP AT IT_USR21 INTO WA_USR21.
                READ TABLE IT_ADR6 INTO WA_ADR6 WITH KEY ADDRNUMBER = WA_USR21-ADDRNUMBER.
                IF SY-SUBRC = 0.
                  SENDER = WA_ADR6-SMTP_ADDR.
                ENDIF.
              ENDLOOP.
              CALL FUNCTION 'SO_DOCUMENT_SEND_API1'
                EXPORTING
                  DOCUMENT_DATA              = DOC_CHNG
                  PUT_IN_OUTBOX              = 'X'
                  SENDER_ADDRESS             = SENDER
                  SENDER_ADDRESS_TYPE        = 'SMTP'
*                 COMMIT_WORK                = ' '
* IMPORTING
*                 SENT_TO_ALL                =
*                 NEW_OBJECT_ID              =
*                 SENDER_ID                  =
                TABLES
                  PACKING_LIST               = OBJPACK
*                 OBJECT_HEADER              =
                  CONTENTS_BIN               = OBJBIN
                  CONTENTS_TXT               = OBJTXT
*                 CONTENTS_HEX               =
*                 OBJECT_PARA                =
*                 OBJECT_PARB                =
                  RECEIVERS                  = RECLIST
                EXCEPTIONS
                  TOO_MANY_RECEIVERS         = 1
                  DOCUMENT_NOT_SENT          = 2
                  DOCUMENT_TYPE_NOT_EXIST    = 3
                  OPERATION_NO_AUTHORIZATION = 4
                  PARAMETER_ERROR            = 5
                  X_ERROR                    = 6
                  ENQUEUE_ERROR              = 7
                  OTHERS                     = 8.
              IF SY-SUBRC <> 0.
                MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
              ENDIF.

              COMMIT WORK.
              IF SY-SUBRC EQ 0.
*            WRITE : / 'email sent on email id: ',UEMAIL.
                WRITE : / 'email sent on email id: '.
*                ,'jyotsna@bluecrosslabs.com'.
              ENDIF.

**modid ver1.0 starts

              CLEAR   : OBJPACK,
                        OBJHEAD,
                        OBJTXT,
                        OBJBIN,
                        RECLIST.

              REFRESH : OBJPACK,
                        OBJHEAD,
                        OBJTXT,
                        OBJBIN,
                        RECLIST.
            ENDIF.
          ENDIF.
        ENDIF.

*****************************************************************************
        IF  NOT ITCPP-TDDEVICE  IS INITIAL
        AND ( NOT ITCPP-TDSPOOLID IS INITIAL
        OR NOT ITCPP-TDFAXID IS INITIAL ) .
          LOOP AT PROT_SPOOL INTO WA_PROT_SPOOL
            WHERE TDSPOOLID = ITCPP-TDSPOOLID.
          ENDLOOP.
          IF SY-SUBRC NE 0.
            CLEAR WA_PROT_SPOOL.
            WA_PROT_SPOOL-BUKRS = T001-BUKRS.
            WA_PROT_SPOOL-TDDATASET = ITCPP-TDDATASET.
            WA_PROT_SPOOL-TDDEVICE  = ITCPP-TDDEVICE.
            WA_PROT_SPOOL-TDSPOOLID = ITCPP-TDSPOOLID.
            APPEND WA_PROT_SPOOL TO PROT_SPOOL.
          ENDIF.
          IF NOT G_SCMA IS INITIAL.
            IF NOT ITCPP-TDSPOOLID IS INITIAL.
              LOOP AT GT_SPONO INTO WA_SPONO
                WHERE SPOOLID = ITCPP-TDSPOOLID.
              ENDLOOP.
              IF SY-SUBRC NE 0.
                CLEAR WA_SPONO.
                WA_SPONO-SPOOLID         = ITCPP-TDSPOOLID.
                WA_SPONO-SPOOLTXT(6)     = ITCPP-TDDATASET.
                WA_SPONO-SPOOLTXT+6(4)   = ITCPP-TDSUFFIX1.
                WA_SPONO-SPOOLTXT+10(12) = ITCPP-TDSUFFIX2.
                APPEND WA_SPONO TO GT_SPONO.
              ENDIF.
            ELSE.
              IF NOT ITCPP-TDFAXID IS INITIAL.
                IF NOT G_SCMA IS INITIAL.
                  PERFORM LOG_ALMSG_VAR USING 'FB' 'S' '695' ITCPP-TDFAXID
                                      ITCPP-TDTELELAND ITCPP-TDTELENUM ' '.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
        ELSE.
          IF FINAA-NACHA = '1'.
            LOOP AT PROT_SPOOL
              WHERE BUKRS      = T001-BUKRS
              AND   TDDATASET  = 'F130D1'
              AND   TDDEVICE   = 'PRINTER'.
              EXIT.
            ENDLOOP.
            IF SY-SUBRC NE 0.
              IF NOT XKNID IS INITIAL.
                CLEAR XKNID.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
  ENDCASE.
ENDFORM.                    "FORM_CLOSE

*----------------------------------------------------------------------*
* FORM FORM_END
*----------------------------------------------------------------------*
FORM FORM_END.
  IF NOT FORMA = 'E'.
    CALL FUNCTION 'END_FORM'.
  ELSE.
    IF NOT XSTART3 IS INITIAL.
      CALL FUNCTION 'END_FORM'.
    ENDIF.
  ENDIF.
ENDFORM.                    "FORM_END

*----------------------------------------------------------------------*
* FORM FORM_END_RA
* Formularende der Rückantwort mit Commit
*----------------------------------------------------------------------*
FORM FORM_END_RA.
  CALL FUNCTION 'END_FORM'.
  COMMIT_C = COMMIT_C + 1.
  IF COMMIT_C = COMMIT_M.
    COMMIT WORK.
    CLEAR COMMIT_C.
  ENDIF.
ENDFORM.                    "FORM_END_RA

*----------------------------------------------------------------------*
* FORM FORM_OPEN
*----------------------------------------------------------------------*
FORM FORM_OPEN.
  CLEAR DDEST.
  CLEAR ITCPO.
  CLEAR ITCPP.
  CLEAR ITCFX.                                              "N1119965
  CLEAR HTDDEVICE.
  CLEAR HDIALOG.
  CLEAR FINAA.
  CLEAR H_ARCHIVE_INDEX.
  CLEAR H_ARCHIVE_PARAMS.

  CASE FORMA.
    WHEN 'S'.
      DDEST = DDEST1.
      DASET = 'F130K1'.
    WHEN 'A'.
      DDEST = DDEST2.
      DASET = 'F130K2'.
    WHEN 'E'.
      DDEST = DDEST3.
      DASET = 'F130K3'.
    WHEN 'F'.
      DDEST = DDEST4.
      DASET = 'F130K4'.
  ENDCASE.

  IF NOT DDEST IS INITIAL.
    PERFORM FILL_ITCPO.

    RF130-KOART_F130 = 'K'.
    IF NOT FLAS IS INITIAL.
      PERFORM OUTPUT_OPENFI.
    ENDIF.

    IF NOT LFA1-XCPDK IS INITIAL.
      FINAA-NACHA = '1'.
    ELSE.
      PERFORM OUTPUT_CHECK.
    ENDIF.

    CASE FINAA-NACHA.
      WHEN '1'.
        PERFORM PRINTER.
      WHEN '2'.
        PERFORM TELEFAX.
      WHEN 'I'.
        PERFORM INTERNET.
    ENDCASE.

    IF EMAIL EQ 'X'.

      OPTIONS-TDGETOTF = 'X'.

      CALL FUNCTION 'OPEN_FORM'
        EXPORTING
*         ARCHIVE_INDEX  = H_ARCHIVE_INDEX
*         ARCHIVE_PARAMS = H_ARCHIVE_PARAMS
          DEVICE  = HTDDEVICE
*         DIALOG  = HDIALOG
          DIALOG  = ''
*         FORM    = '      ' "Space schon Default
*         OPTIONS = ITCPO
          OPTIONS = OPTIONS
***      IMPORTING
***        RESULT         = ITCPP
        EXCEPTIONS
          FORM    = 5.
*                             UNCLOSED = 6.
      IF SY-SUBRC = '5'.
*     Da hier noch kein Formular übergeben wird, muß die Fehlermeldung
*     abgefagen werden. Erst bei Start_Form wird Formular und Seite
*     angegeben.
      ENDIF.

    ELSE.

      CALL FUNCTION 'OPEN_FORM'
        EXPORTING
          ARCHIVE_INDEX  = H_ARCHIVE_INDEX
          ARCHIVE_PARAMS = H_ARCHIVE_PARAMS
          DEVICE         = HTDDEVICE
          DIALOG         = HDIALOG
          FORM           = '      ' "Space schon Default
*         form           = 'ZFI_CONFIRM_VC6' "Space schon Default
          OPTIONS        = ITCPO
        IMPORTING
          RESULT         = ITCPP
        EXCEPTIONS
          FORM           = 5.
*                             UNCLOSED = 6.
      IF SY-SUBRC = '5'.
*     Da hier noch kein Formular übergeben wird, muß die Fehlermeldung
*     abgefagen werden. Erst bei Start_Form wird Formular und Seite
*     angegeben.
      ENDIF.

    ENDIF.

*begin of note 1119965
    IF FINAA-NACHA = '2' AND NOT FINAA-FORMC IS INITIAL.
      CALL FUNCTION 'START_FORM'
        EXPORTING
          ARCHIVE_INDEX = H_ARCHIVE_INDEX
          FORM          = FINAA-FORMC
          LANGUAGE      = SAVE_LANGU
          STARTPAGE     = 'FIRST'
        IMPORTING
          LANGUAGE      = LANGUAGE.

      IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
        PERFORM READ_T001S_KBUKR.
      ELSE.
        PERFORM READ_T001S.
      ENDIF.

      PERFORM FILL_ITCFX.

      CALL FUNCTION 'WRITE_FORM'
        EXPORTING
          WINDOW = 'RECEIVER'.

      CALL FUNCTION 'END_FORM'.
    ENDIF.
*end of note 1119965

  ENDIF.                                      "ddest initial
ENDFORM.                    "FORM_OPEN

*----------------------------------------------------------------------*
*       FORM FILL_ITCPO
*----------------------------------------------------------------------*
FORM FILL_ITCPO.

  ITCPO-TDCOPIES = '1'.

  ITCPO-TDDEST     = DDEST.          "Drucker
  ITCPO-TDIMMED    = ' '.            "KZ sofort drucken
  ITCPO-TDDELETE   = ' '.            "KZ freigabe nach Druck
  ITCPO-TDDATASET  = DASET.          "Datasetname
  ITCPO-TDSUFFIX1  = SY-SLSET(4).                           "Suffix1
  ITCPO-TDSUFFIX2(8)   = ABSTITAG.                          "Suffix2
  ITCPO-TDSUFFIX2+8(4) = T001-BUKRS.                        "Suffix2
  ITCPO-TDLIFETIME = '7'.            "Verfalltage
  IF XKNID IS INITIAL.
    ITCPO-TDNEWID    = 'X'.            "Neue Liste
  ENDIF.
  IF PRINT IS INITIAL.
    ITCPO-TDPREVIEW  = 'X'.          "Druckansicht
  ENDIF.
ENDFORM.                    "FILL_ITCPO

*----------------------------------------------------------------------*
*       FORM OUTPUT_OPENFI
*----------------------------------------------------------------------*
*       ........
*----------------------------------------------------------------------*
FORM OUTPUT_OPENFI.
  DATA: T_FIMSG LIKE FIMSG OCCURS 10 WITH HEADER LINE.
  DATA: L_LFB1 LIKE LFB1.
  CLEAR L_LFB1.

  IF KONZVER IS INITIAL.
    MOVE-CORRESPONDING LFB1 TO L_LFB1.
  ELSE.
    LOOP AT GT_LFB1_KBUKR WHERE LIFNR = LFA1-LIFNR.
      MOVE-CORRESPONDING GT_LFB1_KBUKR TO L_LFB1.
      EXIT.
    ENDLOOP.
  ENDIF.

  CALL FUNCTION 'OPEN_FI_PERFORM_00002410_P'
    EXPORTING
      I_RF130          = RF130
*     I_KNA1           = KNA1
*     I_KNB1           = KNB1
      I_LFA1           = LFA1
      I_LFB1           = L_LFB1
    TABLES
      T_FIMSG          = T_FIMSG
    CHANGING
      C_FINAA          = FINAA
      C_ITCPO          = ITCPO
      C_ARCHIVE_INDEX  = H_ARCHIVE_INDEX
      C_ARCHIVE_PARAMS = H_ARCHIVE_PARAMS.

  LOOP AT T_FIMSG.
    CALL FUNCTION 'FI_MESSAGE_COLLECT'
      EXPORTING
        I_FIMSG       = T_FIMSG
        I_XAPPN       = 'X'
      EXCEPTIONS
        MSGID_MISSING = 1
        MSGNO_MISSING = 2
        MSGTY_MISSING = 3
        OTHERS        = 4.
  ENDLOOP.
ENDFORM.                    "OUTPUT_OPENFI

*----------------------------------------------------------------------*
*       FORM OUTPUT_CHECK
*----------------------------------------------------------------------*
*       ........
*----------------------------------------------------------------------*
FORM OUTPUT_CHECK.
  CASE FINAA-NACHA.                    "Ausgabe auf Fax
    WHEN SPACE.
* User-Exit inaktiv
* -> Ausgabe auf Drucker
      FINAA-NACHA = '1'.
    WHEN '1'.
* -> Ausgabe auf Drucker
    WHEN '2'.                          "Ausgabe auf Fax gewünscht
*       CALL FUNCTION 'SK_NUMBER_TO_DEST' "Faxgerät bestimmen
*            EXPORTING  SERVICE                = 'TELEFAX'
*                       NUMBER                 = FINAA-TDTELENUM
*                       COUNTRY                = FINAA-TDTELELAND
*            EXCEPTIONS COUNTRY_NOT_CONFIGURED = 1
*                       SERVICE_NOT_SUPPORTED  = 2
*                       SERVER_NOT_FOUND       = 3
*                       NUMBER_EMPTIED         = 4
*                       NUMBER_EMPTY           = 5
*                       NUMBER_NOT_LEGAL       = 6.
      CALL FUNCTION 'TELECOMMUNICATION_NUMBER_CHECK'
        EXPORTING
          SERVICE = 'TELEFAX'
          NUMBER  = FINAA-TDTELENUM
          COUNTRY = FINAA-TDTELELAND
        EXCEPTIONS
          OTHERS  = 4.
      IF SY-SUBRC NE 0.
* Bei Bestimmung des Faxgerätes trat ein Fehler auf
* -> doch Ausgabe auf Drucker
        FINAA-NACHA = '1'.
      ENDIF.
    WHEN 'I'.                          "Ausgabe über Internet gewünscht
      CALL FUNCTION 'SO_PROFILE_READ'
*            EXPORTING
*                 LOCAL                 = ' '
        IMPORTING
          PROFILE               = HPROFIL
        EXCEPTIONS
          COMMUNICATION_FAILURE = 1
          PROFILE_NOT_EXIST     = 2
          SYSTEM_FAILURE        = 3
          OTHERS                = 4.
      IF SY-SUBRC NE 0
      OR HPROFIL-SMTP_EXIST NE 'X'.
* Beim Prüfen des Internetgateways trat ein Fehler auf
* -> doch Ausgabe auf Drucker
        FINAA-NACHA = '1'.
      ENDIF.
    WHEN OTHERS.
* Das Feld FINAA-NACHA wurde im User-Exit mit einem falschen Wert
* versorgt
* -> Ausgabe auf Drucker
      FINAA-NACHA = '1'.
  ENDCASE.
ENDFORM.                    "OUTPUT_CHECK
*----------------------------------------------------------------------*
*       FORM PRINTER
*----------------------------------------------------------------------*
*       ........
*----------------------------------------------------------------------*
FORM PRINTER.
  HTDDEVICE = 'PRINTER'.
  HDIALOG = ' '.
  IF XKNID IS INITIAL.
    XKNID = 'X'.
  ENDIF.
ENDFORM.                    "PRINTER

*----------------------------------------------------------------------*
*       FORM TELEFAX
*----------------------------------------------------------------------*
*       ........
*----------------------------------------------------------------------*
FORM TELEFAX.
  HTDDEVICE = 'TELEFAX'.

  IF ITCPO-TDSCHEDULE IS INITIAL.
    ITCPO-TDSCHEDULE = FINAA-TDSCHEDULE.
  ENDIF.
  IF ITCPO-TDTELELAND IS INITIAL.
    ITCPO-TDTELELAND = FINAA-TDTELELAND.
  ENDIF.
  IF ITCPO-TDTELENUM  IS INITIAL.
    ITCPO-TDTELENUM  = FINAA-TDTELENUM.
  ENDIF.
  IF ITCPO-TDFAXUSER  IS INITIAL.
    ITCPO-TDFAXUSER  = FINAA-TDFAXUSER.
  ENDIF.
*  IF ITCPO-TDSCHEDULE = SAVE_TDDEST.
  IF ITCPO-TDSUFFIX1 IS INITIAL.
    ITCPO-TDSUFFIX1  = 'FAX'.                               "Suffix1
  ENDIF.
  ITCPO-TDNEWID    = 'X'.              "Neue Liste

  IF SY-BATCH IS INITIAL.
    HDIALOG = 'X'.
  ENDIF.
ENDFORM.                    "TELEFAX

*----------------------------------------------------------------------*
*       FORM INTERNET
*----------------------------------------------------------------------*
*       ........
*----------------------------------------------------------------------*
FORM INTERNET.
*  CLEAR COUNTP.
  HTDDEVICE = 'PRINTER'.
  ITCPO-TDGETOTF   = 'X'.              "OTF Ausgabe für Internet
ENDFORM.                    "INTERNET

*----------------------------------------------------------------------*
* FORM FORM_TABLE_SHIFT
*----------------------------------------------------------------------*
FORM TABLE_SHIFT.
*-Itab 134 Zeichen nach 255 zeichen überführen
  DESCRIBE TABLE HTLINE    LINES  HLTLINES.
  DESCRIBE FIELD HTLINE    LENGTH FLE1 IN CHARACTER MODE.
  DESCRIBE FIELD X_OBJCONT LENGTH FLE2 IN CHARACTER MODE.
  CLEAR   X_OBJCONT.
  REFRESH X_OBJCONT.
  CLEAR OFF1.
  CLEAR HFELD.
  LOOP AT HTLINE.
    HTABIX = SY-TABIX.
    MOVE HTLINE TO HFELD+OFF1.
    IF HTABIX = HLTLINES.
      FLE1 = STRLEN( HTLINE ).
    ENDIF.
    OFF1 = OFF1 + FLE1.
    IF OFF1 GE FLE2.
      CLEAR X_OBJCONT.
      X_OBJCONT = HFELD(FLE2).
      APPEND X_OBJCONT.
      SHIFT HFELD BY FLE2 PLACES.
      OFF1 = OFF1 - FLE2.
    ENDIF.

    IF HTABIX = HLTLINES.
      IF OFF1 GT 0.
        CLEAR X_OBJCONT.
        X_OBJCONT = HFELD(OFF1).
        APPEND X_OBJCONT.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDFORM.                    "TABLE_SHIFT

*----------------------------------------------------------------------*
* FORM FORM_READ
*----------------------------------------------------------------------*
FORM FORM_READ USING FORM FOUND.
  CLEAR             OLDFORM.
  CLEAR             HTLINE.
  CLEAR             HITCTG.
  CLEAR             HITCTH.
  CLEAR             HITCDP.
  CLEAR             HITCDS.
  CLEAR             HITCDQ.
  CLEAR             HITCTW.
  REFRESH           HTLINE.
  REFRESH           HITCTG.
  REFRESH           HITCTH.
  REFRESH           HITCDP.
  REFRESH           HITCDS.
  REFRESH           HITCDQ.
  REFRESH           HITCTW.

  CALL FUNCTION 'READ_FORM'
    EXPORTING
      FORM         = FORM
    IMPORTING
      FOUND        = FOUND
    TABLES
      FORM_LINES   = HTLINE
      PAGES        = HITCTG
      PAGE_WINDOWS = HITCTH
      PARAGRAPHS   = HITCDP
      STRINGS      = HITCDS
      TABS         = HITCDQ
      WINDOWS      = HITCTW.
ENDFORM.                    "FORM_READ

*----------------------------------------------------------------------*
* FORM FORM_START_AS
*----------------------------------------------------------------------*
FORM FORM_START_AS.

  IF XOPEN = 'X'.                 "beim ersten Aufruf wird Form eröffnet
    XOPEN = 'Y'.
  ENDIF.
  IF XOPEN = 'Y'.
    CLEAR FORM.
    FORM = SAVE_FORNR.
    IF OLDFORM IS INITIAL.
      STARTPAGE = 'FIRST'.
    ELSE.
      STARTPAGE = 'AS_FIRST'.
    ENDIF.
    IF LFA1-XCPDK IS INITIAL.
      LANGUAGE = LFA1-SPRAS.
      SAVE_LANGU = LFA1-SPRAS.
    ELSE.
      IF NOT HBSIKH-SPRA2 IS INITIAL.
        LANGUAGE = HBSIKH-SPRA2.
        SAVE_LANGU = HBSIKH-SPRA2.
      ELSE.
        LANGUAGE = HBSIKH-SPRAS.
        SAVE_LANGU = HBSIKH-SPRAS.
      ENDIF.
    ENDIF.
    FLKFORM = 'A'.
    CLEAR FLSPRAS.

    CALL FUNCTION 'START_FORM'
      EXPORTING
        ARCHIVE_INDEX = H_ARCHIVE_INDEX
        FORM          = SAVE_FORNR
        LANGUAGE      = LANGUAGE
        STARTPAGE     = STARTPAGE
      IMPORTING
        LANGUAGE      = LANGUAGE
      EXCEPTIONS
        FORM          = 5.
    IF SY-SUBRC = '5'.
      PERFORM MESSAGE_FORM.
    ENDIF.
    IF SY-SUBRC = '0'.
      IF LANGUAGE NE SAVE_LANGU.
        XSTART = 'J'.      "language <> lfa1
        RF130-ANZSALDB = RF130-ANZSALDB + 1.
        FLSPRAS = 'X'.
        PERFORM MESSAGE_LANGUAGE.
      ELSE.
        XSTART = 'J'.
        RF130-ANZSALDB = RF130-ANZSALDB + 1.
      ENDIF.              "language = lfa1
    ELSE.
      CLEAR XSTART.
    ENDIF.                "sy-subrc
  ENDIF.                  "xopen

  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    PERFORM READ_T001S_KBUKR.
  ELSE.
    PERFORM READ_T001S.
  ENDIF.
ENDFORM.                    "FORM_START_AS

*----------------------------------------------------------------------*
* FORM FORM_START_RA
*----------------------------------------------------------------------*
FORM FORM_START_RA.

  CLEAR FORM.
  FORM = SAVE_FORNR.
  IF OLDFORM IS INITIAL.
    STARTPAGE = 'FIRST_B'.
  ELSE.
    STARTPAGE = 'RA_FIRST'.
  ENDIF.
  FLKFORM = 'R'.

  CALL FUNCTION 'START_FORM'
    EXPORTING
      ARCHIVE_INDEX = H_ARCHIVE_INDEX
      FORM          = SAVE_FORNR
      LANGUAGE      = LANGUAGE
      STARTPAGE     = STARTPAGE
    IMPORTING
      LANGUAGE      = LANGUAGE
    EXCEPTIONS
      FORM          = 5.
  IF SY-SUBRC = '5'.
    PERFORM MESSAGE_FORM.
  ENDIF.
*  if sy-subrc = '0'.
*    xstart2 = 'J'.
*  else.
*    clear xstart2.
*  endif.
ENDFORM.                    "FORM_START_RA

*----------------------------------------------------------------------*
* FORM FORM_START_ET
*----------------------------------------------------------------------*
FORM FORM_START_ET.

  IF NOT DDEST IS INITIAL.
    CLEAR FORM.
    FORM = SAVE_RESUFORM.
    LANGUAGE = T001-SPRAS.
    SAVE_LANGU = T001-SPRAS.
    FLKFORM = 'G'.

    IF NOT SAVE_RESUFORM IS INITIAL.
      CALL FUNCTION 'START_FORM'
        EXPORTING
          FORM      = SAVE_RESUFORM
          LANGUAGE  = LANGUAGE
          STARTPAGE = 'ET_FIRST'
        IMPORTING
          LANGUAGE  = LANGUAGE
        EXCEPTIONS
          FORM      = 5.
      IF SY-SUBRC = '5'.
        PERFORM MESSAGE_FORM.
      ENDIF.
      IF SY-SUBRC = '0'.
        IF LANGUAGE NE T001-SPRAS.
          PERFORM MESSAGE_LANGUAGE.
        ENDIF.
        IF LANGUAGE NE SY-LANGU.
          PERFORM MESSAGE_LANGUAGE2.
        ENDIF.
        XSTART3 = 'J'.
      ELSE.
        CLEAR XSTART3.
      ENDIF.
    ELSE .
      CLEAR XSTART3.
      PERFORM MESSAGE_FORM.
    ENDIF.
  ELSE .
    CLEAR XSTART3.
  ENDIF.
* VORFORM = FORM.
* CLEAR VORPAGE.
ENDFORM.                    "FORM_START_ET

*----------------------------------------------------------------------*
* FORM FORM_START_ER
*----------------------------------------------------------------------*
FORM FORM_START_ER.

  CLEAR FORM.
  FORM = SAVE_ERROFORM.
  LANGUAGE = T001-SPRAS.
  SAVE_LANGU = T001-SPRAS.
  FLKFORM = 'E'.

  CALL FUNCTION 'START_FORM'
    EXPORTING
      FORM      = SAVE_ERROFORM
      LANGUAGE  = LANGUAGE
      STARTPAGE = 'ER_FIRST'
    IMPORTING
      LANGUAGE  = LANGUAGE
    EXCEPTIONS
      FORM      = 5.
  IF SY-SUBRC = '5'.
    IF SAVE_ERROFORM IS INITIAL.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '400' T001-BUKRS
                                     'SAPF130K' ' ' ' '.
      ENDIF.
      MESSAGE E400 WITH T001-BUKRS
                        'SAPF130K'.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '401' SAVE_ERROFORM
                             T001-BUKRS LANGUAGE 'SAPF130K'.
      ENDIF.
      MESSAGE E401 WITH SAVE_ERROFORM
                        T001-BUKRS
                        LANGUAGE
                        'SAPF130K'.
    ENDIF.
  ENDIF.
ENDFORM.                    "FORM_START_ER

*----------------------------------------------------------------------*
* FORM FORM_START_ER2
*----------------------------------------------------------------------*
FORM FORM_START_ER2.

  CLEAR FORM.
  FORM = SAVE_ERROFORM.
  LANGUAGE = T001-SPRAS.
  SAVE_LANGU = T001-SPRAS.
  FLKFORM = 'E'.

  CALL FUNCTION 'START_FORM'
    EXPORTING
      FORM      = SAVE_ERROFORM
      LANGUAGE  = LANGUAGE
      STARTPAGE = 'ER_FIRST'
    IMPORTING
      LANGUAGE  = LANGUAGE
    EXCEPTIONS
      FORM      = 5
      UNOPENED  = 3.
  IF SY-SUBRC = '3'.
    XKNID = ' '.
    PERFORM FORM_OPEN.
    IF SY-SUBRC = '0'
    OR SY-SUBRC = '5'.
      XOPEN = 'Y'.
    ENDIF.
    PERFORM FORM_START_ER.
  ENDIF.
  IF SY-SUBRC = 0.
    IF LANGUAGE NE T001-SPRAS.
      MESSAGE I410 WITH T001-BUKRS.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG.
      ENDIF.
      MESSAGE I411 WITH LANGUAGE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG.
      ENDIF.
      MESSAGE I442.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "FORM_START_ER2

*----------------------------------------------------------------------*
* FORM FORM_START_LIST
*----------------------------------------------------------------------*
FORM FORM_START_LIST.

  CLEAR FORM.
  FORM = SAVE_LISTFORM.
  LANGUAGE = T001-SPRAS.
  SAVE_LANGU = T001-SPRAS.
  FLKFORM = 'L'.

  CALL FUNCTION 'START_FORM'
    EXPORTING
      FORM      = SAVE_LISTFORM
      LANGUAGE  = LANGUAGE
      STARTPAGE = 'LI_FIRST'
    EXCEPTIONS
      FORM      = 5.
  IF SY-SUBRC = '5'.
    PERFORM MESSAGE_FORM.
  ENDIF.
  IF SY-SUBRC = '0'.
    IF LANGUAGE NE T001-SPRAS.
      PERFORM MESSAGE_LANGUAGE.
    ENDIF.
    IF LANGUAGE NE SY-LANGU.
      PERFORM MESSAGE_LANGUAGE2.
    ENDIF.
    XSTART4 = 'J'.
  ELSE.
    CLEAR XSTART4.
  ENDIF.
* VORFORM = FORM.
* CLEAR VORPAGE.
ENDFORM.                    "FORM_START_LIST

*----------------------------------------------------------------------*
* FORM GOT_BSEGA
* BSEGA aufbauen (entspricht BSEGA bei log. Datenbank DDF)
*----------------------------------------------------------------------*
FORM GOT_BSEGA.
  DATA: WORK01 TYPE P.

  CLEAR BSEGA.
  CLEAR FAEDE.
  CASE BSEGH-SHKZG.
    WHEN 'S'.
      BSEGA-DMSOL = BSEGH-DMBTR.
      BSEGA-DMSHB = BSEGH-DMBTR.
      BSEGA-WRSOL = BSEGH-WRBTR.
      BSEGA-WRSHB = BSEGH-WRBTR.
      BSEGA-MDSHB = BSEGH-MWSTS.
      BSEGA-MWSHB = BSEGH-WMWST.
      BSEGA-FDSHB = BSEGH-FDBTR.
      BSEGA-BLSHB = BSEGH-BLNBT.
      BSEGA-MENSH = BSEGH-MENGE.
    WHEN 'H'.
      BSEGA-DMHAB = BSEGH-DMBTR.
      BSEGA-DMSHB = BSEGH-DMBTR * -1.
      BSEGA-WRHAB = BSEGH-WRBTR.
      BSEGA-WRSHB = BSEGH-WRBTR * -1.
      BSEGA-MDSHB = BSEGH-MWSTS * -1.
      BSEGA-MWSHB = BSEGH-WMWST * -1.
      BSEGA-FDSHB = BSEGH-FDBTR * -1.
      BSEGA-BLSHB = BSEGH-BLNBT * -1.
      BSEGA-MENSH = BSEGH-MENGE * -1.
  ENDCASE.
  MOVE-CORRESPONDING BSEGH TO FAEDE.
  CALL FUNCTION 'DETERMINE_DUE_DATE'
    EXPORTING
      I_FAEDE = FAEDE
    IMPORTING
      E_FAEDE = FAEDE
    EXCEPTIONS
      OTHERS  = 1.
  BSEGA-NETDT = FAEDE-NETDT.
ENDFORM.                    "GOT_BSEGA

*----------------------------------------------------------------------*
* FORM HBSIK_VERARBEITEN                                               *
* Weiterverarbeitung der gesicherten BSIK-Sätze                        *
*----------------------------------------------------------------------*
FORM HBSIK_VERARBEITEN.
  CLEAR *LFA1.
  CLEAR *LFB1.
  CLEAR HBSIKH.
  CLEAR NEGBERCH.
  CLEAR SY-SUBRC.

  PERFORM AUTHORITYCHECK_LFA1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    LFB1-BEGRU = G_WA_LFB1-BEGRU.
    SAVE_BUKRS = GT_KBUKR-LOW.
  ENDIF.
  PERFORM AUTHORITYCHECK_LFB1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.

  IF NEGBERCH IS INITIAL.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      SORT GT_LFB1 BY BUKRS.
      LOOP AT GT_KBBUKR WHERE KBUKR = GT_KBUKR-LOW.
        READ TABLE GT_LFB1 WITH KEY BUKRS = GT_KBBUKR-BUKRS
                                              BINARY SEARCH.
        LFB1-BEGRU = GT_LFB1-BEGRU.
        SAVE_BUKRS = GT_LFB1-BUKRS.
        PERFORM AUTHORITYCHECK_LFB1.
        IF SY-SUBRC NE 0.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '691' SAVE_BUKRS
                                         ' ' ' ' ' '.
          ENDIF.
          MESSAGE E691 WITH SAVE_BUKRS.
        ENDIF.
      ENDLOOP.
    ENDIF.
    LOOP AT HBSIK.
      CLEAR *LFA1.
      CLEAR *LFB1.
      CLEAR HBSIKH.
      IF NOT HBSIK-XBLNR IS INITIAL.
        MOVE HBSIK-XBLNR TO HBSIKH-BELEGNU.
      ELSE.
        MOVE HBSIK-BELNR TO HBSIKH-BELEGNU.
      ENDIF.
      IF NOT ZENTCHECK IS INITIAL.
        MOVE 'Z'         TO HBSIKH-UNTYP.
      ENDIF.
      MOVE-CORRESPONDING HBSIK TO HBSIKH.

      IF NOT ZENTCHECK IS INITIAL.
        FLUNTTYP2         =  'Z'.
      ENDIF.
      FLHBSIK = 'X'.
      PERFORM TEILAUSWAHL.
      CLEAR FLHBSIK.
      CLEAR FLUNTTYP2.
      CLEAR ZENFILEX.
      IF NOT HBSIK-FILKD IS INITIAL.
        IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
          PERFORM FILIALE2_KBUKR.
        ELSE.
          PERFORM FILIALE2.
        ENDIF.
        ZENFILEX = HBSIK-FILKD.
      ENDIF.
      IF NOT ANZAHL IS INITIAL.
        IF EXTRACT = 'X'.
          PERFORM HEADER_DATEN.
          PERFORM DATEN_EXTRACT.
          IF NOT ZENTCHECK IS INITIAL.
            IF HBSIK-NULLSAL IS INITIAL.
              PERFORM MARK_ZENFIL4.
            ELSE.
              PERFORM MARK_ZENFIL10.
            ENDIF.
          ENDIF.
        ENDIF.
      ELSE.
        PERFORM HEADER_DATEN.
        PERFORM DATEN_EXTRACT.
        IF NOT ZENTCHECK IS INITIAL.
          IF HBSIK-NULLSAL IS INITIAL.
            PERFORM MARK_ZENFIL4.
          ELSE.
            PERFORM MARK_ZENFIL10.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.                    "HBSIK_VERARBEITEN

*----------------------------------------------------------------------*
* FORM HBSIKCPD_VERARBEITEN                                            *
* Weiterverarbeitung der gesicherten BSIK-Sätze pro CPD-Lieferanten    *
*----------------------------------------------------------------------*
FORM HBSIKCPD_VERARBEITEN.
  CLEAR *LFA1.
  CLEAR *LFB1.
  CLEAR HBSIKH.
  CLEAR NEGBERCH.
  CLEAR SY-SUBRC.

  PERFORM AUTHORITYCHECK_LFA1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    LFB1-BEGRU = G_WA_LFB1-BEGRU.
    SAVE_BUKRS = GT_KBUKR-LOW.
  ENDIF.
  PERFORM AUTHORITYCHECK_LFB1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.
  IF NEGBERCH IS INITIAL.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      SORT GT_LFB1 BY BUKRS.
      LOOP AT GT_KBBUKR WHERE KBUKR = GT_KBUKR-LOW.
        READ TABLE GT_LFB1 WITH KEY BUKRS = GT_KBBUKR-BUKRS
                                              BINARY SEARCH.
        LFB1-BEGRU = GT_LFB1-BEGRU.
        SAVE_BUKRS = GT_LFB1-BUKRS.
        PERFORM AUTHORITYCHECK_LFB1.
        IF SY-SUBRC NE 0.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '691' SAVE_BUKRS
                                         ' ' ' ' ' '.
          ENDIF.
          MESSAGE E691 WITH SAVE_BUKRS.
        ENDIF.
      ENDLOOP.
    ENDIF.
    LOOP AT HBSIKCPD.
      CLEAR HBSIKH.

      IF NOT HBSIKCPD-XBLNR IS INITIAL.
        MOVE HBSIKCPD-XBLNR TO HBSIKH-BELEGNU.
      ELSE.
        MOVE HBSIKCPD-BELNR TO HBSIKH-BELEGNU.
      ENDIF.
      MOVE 'C'                    TO HBSIKH-UNTYP.
      MOVE-CORRESPONDING HBSIKCPD TO HBSIKH.
      PERFORM TEILAUSWAHL.

      IF NOT ANZAHL IS INITIAL.
        IF EXTRACT = 'X'.
          PERFORM HEADER_DATEN.
          PERFORM DATEN_EXTRACT.
        ENDIF.
      ELSE.
        PERFORM HEADER_DATEN.
        PERFORM DATEN_EXTRACT.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.                    "HBSIKCPD_VERARBEITEN

*----------------------------------------------------------------------*
* FORM ZENTUFIL_VERARBEITEN                                            *
* Weiterverarbeitung der gesicherten ZENTUFIL-Sätze                    *
* (einzelne Zentralen)
*----------------------------------------------------------------------*
FORM ZENTUFIL_VERARBEITEN.
  CLEAR *LFA1.
  CLEAR *LFB1.
  CLEAR HBSIKH.
  CLEAR NEGBERCH.
  CLEAR SY-SUBRC.

  PERFORM AUTHORITYCHECK_LFA1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    LFB1-BEGRU = G_WA_LFB1-BEGRU.
    SAVE_BUKRS = GT_KBUKR-LOW.
  ENDIF.
  PERFORM AUTHORITYCHECK_LFB1.
  IF SY-SUBRC NE 0.
    NEGBERCH = 'X'.
  ENDIF.
  IF NEGBERCH IS INITIAL.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      SORT GT_LFB1 BY BUKRS.
      LOOP AT GT_KBBUKR WHERE KBUKR = GT_KBUKR-LOW.
        READ TABLE GT_LFB1 WITH KEY BUKRS = GT_KBBUKR-BUKRS
                                              BINARY SEARCH.
        LFB1-BEGRU = GT_LFB1-BEGRU.
        SAVE_BUKRS = GT_LFB1-BUKRS.
        PERFORM AUTHORITYCHECK_LFB1.
        IF SY-SUBRC NE 0.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '691' SAVE_BUKRS
                                         ' ' ' ' ' '.
          ENDIF.
          MESSAGE E691 WITH SAVE_BUKRS.
        ENDIF.
      ENDLOOP.
    ENDIF.
    LOOP AT ZENTUFIL.
      CLEAR *LFA1.
      CLEAR *LFB1.
      CLEAR HBSIKH.

      IF NOT ZENTUFIL-XBLNR IS INITIAL.
        MOVE ZENTUFIL-XBLNR TO HBSIKH-BELEGNU.
      ELSE.
        MOVE ZENTUFIL-BELNR TO HBSIKH-BELEGNU.
      ENDIF.
      MOVE 'Z'                    TO HBSIKH-UNTYP.
      MOVE-CORRESPONDING ZENTUFIL TO HBSIKH.
      CLEAR ZENFILEX.
      IF NOT ZENTUFIL-FILKD IS INITIAL.
        IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
          PERFORM FILIALE2_KBUKR.
        ELSE.
          PERFORM FILIALE2.
        ENDIF.
        ZENFILEX = ZENTUFIL-FILKD.
      ENDIF.
      FLUNTTYP2 = 'Z'.
      PERFORM TEILAUSWAHL.
      CLEAR FLUNTTYP2.

      IF NOT ANZAHL IS INITIAL.
        IF EXTRACT = 'X'.
          PERFORM HEADER_DATEN.
          PERFORM DATEN_EXTRACT.
          IF ZENTUFIL-NULLSAL IS INITIAL.
            PERFORM MARK_ZENFIL2.
          ELSE.
            PERFORM MARK_ZENFIL12.
          ENDIF.
        ENDIF.
      ELSE.
        PERFORM HEADER_DATEN.
        PERFORM DATEN_EXTRACT.
        IF ZENTUFIL-NULLSAL IS INITIAL.
          PERFORM MARK_ZENFIL2.
        ELSE.
          PERFORM MARK_ZENFIL12.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.                    "ZENTUFIL_VERARBEITEN

*----------------------------------------------------------------------*
* FORM FILUZENTH_VERARBEITEN                                           *
* Weiterverarbeitung der gesicherten FILUZENTH-Sätze
* (einzelne Filialen)
*----------------------------------------------------------------------*
FORM FILUZENTH_VERARBEITEN.
  CLEAR *LFA1.
  CLEAR *LFB1.
  CLEAR HBSIKH.
  CLEAR SAVE2_LIFNR.
  CLEAR SAVE7_BUKRS.
  CLEAR SAVE6_FILIALE.
  CLEAR SAVE4_BUKRS.
  CLEAR NEGBERCH.

  LOOP AT FILUZENTH.
    CLEAR *LFA1.
    CLEAR *LFB1.
    CLEAR HBSIKH.
    IF SAVE6_FILIALE NE FILUZENTH-FILIALE.
      IF NOT SAVE6_FILIALE IS INITIAL.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '402' FILUZENTH-BUKRS
                                    SAVE6_FILIALE FILUZENTH-FILIALE ' '.
        ENDIF.
        MESSAGE E402 WITH FILUZENTH-BUKRS SAVE6_FILIALE
                                          FILUZENTH-FILIALE.
      ENDIF.
      PERFORM FILIALE3.

      CLEAR SY-SUBRC.
      PERFORM AUTHORITYCHECK_LFA1.
      IF SY-SUBRC NE 0.
        NEGBERCH = 'X'.
      ENDIF.
      SAVE_BUKRS = FILUZENTH-BUKRS.
      PERFORM AUTHORITYCHECK_LFB1.
      IF SY-SUBRC NE 0.
        NEGBERCH = 'X'.
      ENDIF.
      MOVE FILUZENTH-FILIALE TO SAVE6_FILIALE.
      MOVE FILUZENTH-BUKRS    TO SAVE4_BUKRS.
    ELSE.
      IF SAVE4_BUKRS NE FILUZENTH-BUKRS.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '402' FILUZENTH-BUKRS
                                      SAVE4_BUKRS FILUZENTH-FILIALE ' '.
        ENDIF.
        MESSAGE E402 WITH FILUZENTH-BUKRS SAVE4_BUKRS
                                          FILUZENTH-FILIALE.
      ENDIF.
    ENDIF.
    IF NEGBERCH IS INITIAL.
      IF NOT FILUZENTH-XBLNR IS INITIAL.
        MOVE FILUZENTH-XBLNR TO HBSIKH-BELEGNU.
      ELSE.
        MOVE FILUZENTH-BELNR TO HBSIKH-BELEGNU.
      ENDIF.
      MOVE 'F'                    TO HBSIKH-UNTYP.
      MOVE-CORRESPONDING FILUZENTH TO HBSIKH.
      CLEAR ZENFILEX.
      IF NOT FILUZENTH-ZENTRALE IS INITIAL.
        PERFORM ZENTRALE2.
        ZENFILEX = FILUZENTH-ZENTRALE.
      ENDIF.
      FLUNTTYP2 = 'F'.
      PERFORM TEILAUSWAHL.
      CLEAR FLUNTTYP2.

      IF NOT ANZAHL IS INITIAL.
        IF EXTRACT = 'X'.
          PERFORM HEADER_DATEN.
          PERFORM DATEN_EXTRACT.
          PERFORM MARK_FILIALE2.
        ENDIF.
      ELSE.
        PERFORM HEADER_DATEN.
        PERFORM DATEN_EXTRACT.
        PERFORM MARK_FILIALE2.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                    "FILUZENTH_VERARBEITEN

*----------------------------------------------------------------------*
* FORM HEADER_DATEN.                                                   *
* Füller der Headerfelder                                              *
*----------------------------------------------------------------------*
FORM HEADER_DATEN.

*-------Sortierreihenfolge---------------------------------------------
  PERFORM SORTIERUNG USING 'K' 'K' LFA1-XCPDK.
  HSORTK1 = SORTK1.
  HSORTK2 = SORTK2.
  HSORTK3 = SORTK3.
  HSORTK4 = SORTK4.
  HSORTK5 = SORTK5.

  PERFORM SORTIERUNG USING 'P' '1' ' '.
  SORTK1 = HSORTK1.
  SORTK2 = HSORTK2.
  SORTK3 = HSORTK3.
  SORTK4 = HSORTK4.
  SORTK5 = HSORTK5.

*-------Feldzuweisung in Abhängigkeit von der gewünschten--------------
*-------Sortierreihenfolge---------------------------------------------
  ASSIGN LFB1-BUKRS    TO <F1>.
  ASSIGN SORTK1        TO <F2>.
  ASSIGN SORTK2        TO <F3>.
  ASSIGN SORTK3        TO <F4>.
  ASSIGN SORTK4        TO <F5>.
  ASSIGN SORTK5        TO <F6>.
  ASSIGN LFA1-LIFNR    TO <F7>.       "Zentrale/ Kunde/dez. Filiale
  ASSIGN HBSIKH-EMPFG  TO <F8>.       "cpd-Konto
  IF NOT SORTVPZF IS INITIAL.
    IF HBSIKH-UNTYP = 'Z'.
      ASSIGN *LFA1-LIFNR   TO <G1>.      "Filiale /      /Zentrale
    ELSE.
      ASSIGN DUMMY         TO <G1>.
    ENDIF.
  ELSE.
    ASSIGN DUMMY         TO <G1>.
  ENDIF.
*       ASSIGN LFB1-BUSAB    TO <G2>.
  ASSIGN SORTE1        TO <G2>.
  ASSIGN SORTE2        TO <G3>.
  ASSIGN SORTE3        TO <G4>.
  ASSIGN SORTE4        TO <G5>.
  ASSIGN SORTE5        TO <G6>.
  ASSIGN DUMMY         TO <G7>.
ENDFORM.                    "HEADER_DATEN

*----------------------------------------------------------------------*
* FORM HEADER_DATEN2.                                                  *
* Füller der Headerfelder bei Stammextract                             *
*----------------------------------------------------------------------*
FORM HEADER_DATEN2.

*-------Sortierreihenfolge---------------------------------------------
  PERFORM SORTIERUNG USING 'K' 'K' LFA1-XCPDK.

*-------Feldzuweisung in Abhängigkeit von der gewünschten--------------
*-------Sortierreihenfolge---------------------------------------------
  ASSIGN LFB1-BUKRS    TO <F1>.
  ASSIGN SORTK1        TO <F2>.
  ASSIGN SORTK2        TO <F3>.
  ASSIGN SORTK3        TO <F4>.
  ASSIGN SORTK4        TO <F5>.
  ASSIGN SORTK5        TO <F6>.
  ASSIGN LFA1-LIFNR    TO <F7>.      "Zentrale/ Lief./dez. Filiale
  ASSIGN DUMMY         TO <F8>.      "kein cpd-Konto

  ASSIGN DUMMY         TO <G1>.
  ASSIGN DUMMY         TO <G2>.
  ASSIGN DUMMY         TO <G3>.
  ASSIGN DUMMY         TO <G4>.
  ASSIGN DUMMY         TO <G5>.
  ASSIGN DUMMY         TO <G6>.
  ASSIGN DUMMY         TO <G7>.
ENDFORM.                    "HEADER_DATEN2

*----------------------------------------------------------------------*
* FORM HEADER_DATEN3.                                                  *
* Füller der Headerfelder bei Stammextract                             *
*----------------------------------------------------------------------*
*ORM HEADER_DATEN3.
*-------Feldzuweisung in Abhängigkeit von der gewünschten--------------
*-------Sortierreihenfolge---------------------------------------------
* CASE SSORT.
*   WHEN '1'.
*     ASSIGN lfB1-BUKRS    TO <F1>.
*     ASSIGN SORTK1        TO <F2>.
*     ASSIGN SORTK2        TO <F3>.
*     ASSIGN SORTK3        TO <F4>.
*     ASSIGN SORTK4        TO <F5>.
*     ASSIGN SORTK5        TO <F6>.
*     ASSIGN lfA1-lifnr    TO <F7>.       "Zentrale/ Lief./dez. Filiale
*     ASSIGN DUMMY         TO <F8>.       "kein cpd-Konto
*
*   WHEN '5'.
*     ASSIGN LFB1-BUKRS    TO <F1>.
*     ASSIGN LFB1-BUSAB    TO <F2>.      "Buchhaltungssachbearbeiter
*     ASSIGN LFA1-LIFNR    TO <F3>.      "Zentrale/ Lief./ dez. Filiale
*     ASSIGN DUMMY         TO <F4>.      "kein Cpd-konto
*     ASSIGN DUMMY         TO <F5>.
*     ASSIGN DUMMY         TO <F6>.
*     ASSIGN DUMMY         TO <F7>.
*     ASSIGN DUMMY         TO <F8>.
* ENDCASE.
*
*     ASSIGN DUMMY         TO <G1>.
*     ASSIGN DUMMY         TO <G2>.
*     ASSIGN DUMMY         TO <G3>.
*     ASSIGN DUMMY         TO <G4>.
*     ASSIGN DUMMY         TO <G5>.
*     ASSIGN DUMMY         TO <G6>.
*     ASSIGN DUMMY         TO <G7>.
*
*NDFORM.

*----------------------------------------------------------------------*
* FORM DATEN_EXTRACT                                                   *
* Extrahieren der Daten                                                *
*----------------------------------------------------------------------*
FORM DATEN_EXTRACT.
  CLEAR SY-SUBRC.
* CLEAR NEGBERCH.
  CLEAR KEINEXTR.
  IF TEILNUSA IS INITIAL.
    IF HBSIKH-UNTYP = 'Z'.
      IF SALDCHECK NE 0.
        IF  HBSIKH-DMSHB IS INITIAL
        AND HBSIKH-WRSHB IS INITIAL.
          KEINEXTR = 'X'.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

  IF KEINEXTR IS INITIAL.
*   IF NEGBERCH IS INITIAL.
    SORTS1  = <F1>.
    SORTS2  = <F2>.
    SORTS3  = <F3>.
    SORTS4  = <F4>.
    SORTS5  = <F5>.
    SORTS6  = <F6>.
    SORTS7  = <F7>.
    SORTS8  = <F8>.
    SORTSP  = '2'.
    SORTP1  = <G1>.
    SORTP2  = <G2>.
    SORTP3  = <G3>.
    SORTP4  = <G4>.
    SORTP5  = <G5>.
    SORTP6  = <G6>.
    SORTP7  = <G7>.

    EXTRACT DATEN.

*-------Falls mindestens ein Datensatz extrahiert wurde----------------
*-------soll die Formularerstellung eröffnet werden--------------------
    XOPEN = 'X'.

*-------Extract Stamm -------------------------------------------------
    IF LFA1-XCPDK IS INITIAL.
      IF SAVE2_LIFNR NE LFA1-LIFNR
      OR SAVE7_BUKRS NE LFB1-BUKRS.
        PERFORM HEADER_DATEN2.
        PERFORM STAMM_EXTRACT.
      ENDIF.
      SAVE2_LIFNR = LFA1-LIFNR.
      SAVE7_BUKRS = LFB1-BUKRS.
    ELSE.
      IF SAVE2_EMPFG NE HBSIKH-EMPFG
      OR SAVE2_LIFNR NE LFA1-LIFNR
      OR SAVE7_BUKRS NE LFB1-BUKRS
      OR SSORTK1     NE SORTK1
      OR SSORTK2     NE SORTK2
      OR SSORTK3     NE SORTK3
      OR SSORTK4     NE SORTK4
      OR SSORTK5     NE SORTK5.
        CLEAR FLSTAMM.
        PERFORM HEADER_DATEN2.
        PERFORM PRUEFEN_CPDKUNDE.
        IF FLSTAMM = 'X'.
          PERFORM STAMM_EXTRACT.
        ENDIF.
      ENDIF.
      SAVE2_EMPFG = HBSIKH-EMPFG.
      SAVE2_LIFNR = LFA1-LIFNR.
      SAVE7_BUKRS = LFB1-BUKRS.
      SSORTK1     =  SORTK1.
      SSORTK2     =  SORTK2.
      SSORTK3     =  SORTK3.
      SSORTK4     =  SORTK4.
      SSORTK5     =  SORTK5.
    ENDIF.
  ENDIF.

*-------initialisieren Extract-Flag, bei Teilauswahl nötig-------------
  CLEAR EXTRACT.
ENDFORM.                    "DATEN_EXTRACT


*----------------------------------------------------------------------*
* FORM Stamm_EXTRACT                                                   *
* Extrahieren der Stammdaten                                           *
*----------------------------------------------------------------------*
FORM STAMM_EXTRACT.

  SORTS1  = <F1>.
  SORTS2  = <F2>.
  SORTS3  = <F3>.
  SORTS4  = <F4>.
  SORTS5  = <F5>.
  SORTS6  = <F6>.
  SORTS7  = <F7>.
  SORTS8  = <F8>.
  SORTSP  = '1'.

  EXTRACT STAMM.

ENDFORM.                    "STAMM_EXTRACT

*----------------------------------------------------------------------*
* FORM FILL_RF130_PARTIAL
*----------------------------------------------------------------------*
FORM FILL_RF130_PARTIAL.
  MOVE HBSIKH-EMPFG    TO  RF130-EMPFG.  "nur selektives Füllen, da
  MOVE HBSIKH-UNTYP    TO  RF130-UNTTYP. "die restlichen Felder immer
  MOVE HBSIKH-NAME1    TO  RF130-NAME1.  "gebraucht werden
  MOVE HBSIKH-NAME2    TO  RF130-NAME2.
  MOVE HBSIKH-NAME3    TO  RF130-NAME3.
  MOVE HBSIKH-NAME4    TO  RF130-NAME4.
  MOVE HBSIKH-STRAS    TO  RF130-STRAS.
  MOVE HBSIKH-PFACH    TO  RF130-PFACH.
  MOVE HBSIKH-PSTL2    TO  RF130-PSTL2.
  MOVE HBSIKH-LAND1    TO  RF130-LAND1.
  MOVE HBSIKH-PSTLZ    TO  RF130-PSTLZ.
  MOVE HBSIKH-ORT01    TO  RF130-ORT01.
  MOVE HBSIKH-REGIO    TO  RF130-REGIO.
  IF LFA1-XCPDK IS INITIAL.
    MOVE LFA1-SPRAS      TO  RF130-SPRAS.
  ELSE.
    IF NOT HBSIKH-SPRA2 IS INITIAL.
      MOVE HBSIKH-SPRA2    TO  RF130-SPRAS.
    ELSE.
      MOVE HBSIKH-SPRAS    TO  RF130-SPRAS.
    ENDIF.
  ENDIF.
  MOVE HBSIKH-BLART    TO  RF130-BLART.
  MOVE HBSIKH-BLDAT    TO  RF130-BLDAT.
  MOVE HBSIKH-DMSHB    TO  RF130-DMSHB.
  MOVE HBSIKH-WRSHB    TO  RF130-WRSHB.
  MOVE HBSIKH-WAERS    TO  RF130-WAERS.
  MOVE HBSIKH-GSBER    TO  RF130-GSBER.
  MOVE HBSIKH-BELNR    TO  RF130-BELNR.
  MOVE HBSIKH-XBLNR    TO  RF130-XBLNR.
  MOVE HBSIKH-BELEGNU  TO  RF130-BELEGNUM.
  IF HBSIKH-SGTXT(1) NE '*'.
    HBSIKH-SGTXT = SPACE.
  ELSE.
    HBSIKH-SGTXT = HBSIKH-SGTXT+1.
  ENDIF.
  MOVE HBSIKH-SGTXT    TO  RF130-SGTXT.
  MOVE HBSIKH-NULLSAL  TO  RF130-NULLSALD.
  MOVE HBSIKH-UMSKZ    TO  RF130-UMSKZ.
  MOVE HBSIKH-MONAT    TO  RF130-MONAT.
  MOVE HBSIKH-GJAHR    TO  RF130-GJAHR.
  MOVE HBSIKH-BSCHL    TO  RF130-BSCHL.
  MOVE HBSIKH-BSTAT    TO  RF130-BSTAT.
  MOVE HBSIKH-ZUONR    TO  RF130-ZUONR.
  MOVE HBSIKH-NETDT    TO  RF130-NETDT.
ENDFORM.                    "FILL_RF130_PARTIAL

*----------------------------------------------------------------------*
* FORM FIND_BUKRS_ADRESSE.
* Buchungskreisadressnummer und KZ intern Adr. lesen und sichern
*----------------------------------------------------------------------*
FORM FIND_BUKRS_ADRESSE.
  IF NOT T001-ADRNR IS INITIAL.
    SELECTION-ADDRNUMBER = T001-ADRNR.
    CALL FUNCTION 'ADDR_GET'
      EXPORTING
        ADDRESS_SELECTION = SELECTION
        ADDRESS_GROUP     = 'CA01'
      IMPORTING
        ADDRESS_VALUE     = ADDRESS_VALUE
        SADR              = SADR
      EXCEPTIONS
        ADDRESS_NOT_EXIST = 1
        OTHERS            = 2.                              "SADR40A

    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '361' T001-ADRNR
                                     LFB1-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E361 WITH T001-ADRNR LFB1-BUKRS.
    ENDIF.
  ELSE.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '360' LFB1-BUKRS
                                   ' ' ' ' ' '.
    ENDIF.
    MESSAGE E360 WITH LFB1-BUKRS.
  ENDIF.
ENDFORM.                    "FIND_BUKRS_ADRESSE

*----------------------------------------------------------------------*
* FORM FIND_RUECKANTWORT_ADRESSE
* Rückantwortadressnummer und KZ intern Adr. lesen und sichern
*----------------------------------------------------------------------*
FORM FIND_RUECKANTWORT_ADRESSE.
  SELECT SINGLE * FROM T001E
    WHERE BUKRS = LFB1-BUKRS
    AND   EVENT = 'SALBR'
    AND   ADRID = ANTWORT.

  IF SY-SUBRC = 0.
    SAVE_RAADRNR = T001E-ADRNR.
    SAVE_RANATIO = T001E-NATIO.
    SELECTION-ADDRNUMBER = T001E-ADRNR.
    CALL FUNCTION 'ADDR_GET'
      EXPORTING
        ADDRESS_SELECTION = SELECTION
        ADDRESS_GROUP     = 'CA01'
      IMPORTING
        ADDRESS_VALUE     = ADDRESS_VALUE
        SADR              = SADR
      EXCEPTIONS
        ADDRESS_NOT_EXIST = 1
        OTHERS            = 2.                              "SADR40A

    IF SY-SUBRC NE 0.
      IF ANTWORT IS INITIAL.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '362' LFB1-BUKRS
                                       ' ' ' ' ' '.
        ENDIF.
        MESSAGE E362 WITH LFB1-BUKRS.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '363' ANTWORT
                                       LFB1-BUKRS ' ' ' '.
        ENDIF.
        MESSAGE E363 WITH ANTWORT LFB1-BUKRS.
      ENDIF.
    ENDIF.
  ELSE.
    IF NOT ANTWORT IS INITIAL.
      SELECT SINGLE * FROM T001E
        WHERE BUKRS = LFB1-BUKRS
        AND   EVENT = 'SALBR'
        AND   ADRID = '     '.

      IF SY-SUBRC = 0.
        SAVE_RAADRNR = T001E-ADRNR.
        SAVE_RANATIO = T001E-NATIO.
        SELECTION-ADDRNUMBER = T001E-ADRNR.
        CALL FUNCTION 'ADDR_GET'
          EXPORTING
            ADDRESS_SELECTION = SELECTION
            ADDRESS_GROUP     = 'CA01'
          IMPORTING
            ADDRESS_VALUE     = ADDRESS_VALUE
            SADR              = SADR
          EXCEPTIONS
            ADDRESS_NOT_EXIST = 1
            OTHERS            = 2.                          "SADR40A

        IF SY-SUBRC NE 0.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '364' ANTWORT
                                         LFB1-BUKRS ' ' ' '.
          ENDIF.
          MESSAGE E364 WITH ANTWORT LFB1-BUKRS.
        ENDIF.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '365' ANTWORT
                                       LFB1-BUKRS ' ' ' '.
        ENDIF.
        MESSAGE E365 WITH ANTWORT LFB1-BUKRS.
      ENDIF.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '366' LFB1-BUKRS
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E366 WITH LFB1-BUKRS.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_RUECKANTWORT_ADRESSE

*----------------------------------------------------------------------*
* FORM FIND_SALDB_FORMULAR
* Formularsatz für Saldenbestätigungen lesen
*----------------------------------------------------------------------*
FORM FIND_SALDB_FORMULAR.
  CLEAR SAVE_FORNR.
*  IF email EQ 'X'.
  SELECT SINGLE * FROM T001F
   WHERE BUKRS    = LFB1-BUKRS
   AND   PROGRAMM = 'ZSAPF130K_1'  "JYOTSNA 29.1.21
   AND   EVENT    = FORMSATZ
   AND   KOART    = ' '.
*  ELSE.
*    SELECT SINGLE * FROM t001f
*      WHERE bukrs    = lfb1-bukrs
*      AND   programm = 'SAPF130K'
*      AND   event    = formsatz
*      AND   koart    = ' '.

*  ENDIF.

  IF SY-SUBRC = 0.
    IF NOT T001F-FORNR IS INITIAL.
      SAVE_FORNR = T001F-FORNR.
    ELSE.
      IF NOT FORMSATZ IS INITIAL.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '443' LFB1-BUKRS
                                       RF130-REPID FORMSATZ ' '.
        ENDIF.
        MESSAGE E443 WITH LFB1-BUKRS RF130-REPID FORMSATZ.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '444' LFB1-BUKRS
                                       RF130-REPID ' ' ' '.
        ENDIF.
        MESSAGE E444 WITH LFB1-BUKRS RF130-REPID.
      ENDIF.
    ENDIF.
  ELSE.
    IF NOT FORMSATZ IS INITIAL.
      SELECT SINGLE * FROM T001F
        WHERE BUKRS    = '    '
        AND   PROGRAMM = 'SAPF130K'
        AND   EVENT    = FORMSATZ
        AND   KOART    = ' '.

      IF SY-SUBRC = 0.
        IF NOT T001F-FORNR IS INITIAL.
          SAVE_FORNR = T001F-FORNR.
        ELSE.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '415' LFB1-BUKRS
                                         RF130-REPID FORMSATZ ' '.
          ENDIF.
          MESSAGE E415 WITH LFB1-BUKRS RF130-REPID FORMSATZ.
        ENDIF.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '367' FORMSATZ
                                       LFB1-BUKRS RF130-REPID ' '.
        ENDIF.
        MESSAGE E367 WITH FORMSATZ LFB1-BUKRS RF130-REPID.
      ENDIF.
    ELSE.
      SELECT SINGLE * FROM T001F
        WHERE BUKRS    = '    '
        AND   PROGRAMM = 'SAPF130K'
        AND   EVENT    = FORMSATZ
        AND   KOART    = ' '.

      IF SY-SUBRC = 0.
        IF NOT T001F-FORNR IS INITIAL.
          SAVE_FORNR = T001F-FORNR.
        ELSE.
          IF NOT G_SCMA IS INITIAL.
            PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '416' LFB1-BUKRS
                                         RF130-REPID ' ' ' '.
          ENDIF.
          MESSAGE E416 WITH LFB1-BUKRS RF130-REPID.
        ENDIF.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '413' LFB1-BUKRS
                                       RF130-REPID ' ' ' '.
        ENDIF.
        MESSAGE E413 WITH LFB1-BUKRS RF130-REPID.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_SALDB_FORMULAR

*----------------------------------------------------------------------*
* FORM FIND_LIST_FORMULAR
* Formular für Abstimmliste lesen
*----------------------------------------------------------------------*
FORM FIND_LIST_FORMULAR.
  CLEAR SAVE_LISTFORM.

  SELECT SINGLE * FROM T001F
    WHERE BUKRS    = LFB1-BUKRS
    AND   PROGRAMM = 'SAPF130K'
    AND   EVENT    = 'LI'
    AND   KOART    = ' '.

  IF SY-SUBRC = 0.
    IF NOT T001F-FORNR IS INITIAL.
      SAVE_LISTFORM = T001F-FORNR.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '417' LFB1-BUKRS
                                     RF130-REPID ' ' ' '.
      ENDIF.
      MESSAGE E417 WITH LFB1-BUKRS RF130-REPID.
    ENDIF.
  ELSE.
    SELECT SINGLE * FROM T001F
      WHERE BUKRS    = '    '
      AND   PROGRAMM = 'SAPF130K'
      AND   EVENT    = 'LI'
      AND   KOART    = ' '.
    IF SY-SUBRC = 0.
      IF NOT T001F-FORNR IS INITIAL.
        SAVE_LISTFORM = T001F-FORNR.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '445' LFB1-BUKRS
                                       RF130-REPID ' ' ' '.
        ENDIF.
        MESSAGE E445 WITH LFB1-BUKRS RF130-REPID.
      ENDIF.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '368' LFB1-BUKRS
                                     RF130-REPID ' ' ' '.
      ENDIF.
      MESSAGE E368 WITH LFB1-BUKRS RF130-REPID.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_LIST_FORMULAR

*----------------------------------------------------------------------*
* FORM FIND_RESULT_FORMULAR
* Formular für Ergebnistabelle lesen
*----------------------------------------------------------------------*
FORM FIND_RESULT_FORMULAR.
  CLEAR SAVE_RESUFORM.

  SELECT SINGLE * FROM T001F
    WHERE BUKRS    = LFB1-BUKRS
    AND   PROGRAMM = 'SAPF130K'
    AND   EVENT    = 'RE'
    AND   KOART    = ' '.

  IF SY-SUBRC = 0.
    IF NOT T001F-FORNR IS INITIAL.
      SAVE_RESUFORM = T001F-FORNR.
    ELSE.
      PERFORM MESSAGE_ERGLIST.
    ENDIF.
  ELSE.
    SELECT SINGLE * FROM T001F
      WHERE BUKRS    = '    '
      AND   PROGRAMM = 'SAPF130K'
      AND   EVENT    = 'RE'
      AND   KOART    = ' '.

    IF SY-SUBRC = 0.
      IF NOT T001F-FORNR IS INITIAL.
        SAVE_RESUFORM = T001F-FORNR.
      ELSE.
        PERFORM MESSAGE_ERGLIST.
      ENDIF.
    ELSE.
      PERFORM MESSAGE_ERGLIST.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_RESULT_FORMULAR

*----------------------------------------------------------------------*
* FORM FIND_ERROR_FORMULAR
* Formular für Fehlerliste lesen
*----------------------------------------------------------------------*
FORM FIND_ERROR_FORMULAR.
  CLEAR SAVE_ERROFORM.

  SELECT SINGLE * FROM T001F
    WHERE BUKRS    = T001-BUKRS
    AND   PROGRAMM = 'SAPF130K'
    AND   EVENT    = 'ER'
    AND   KOART    = ' '.

  IF SY-SUBRC = 0.
    IF NOT T001F-FORNR IS INITIAL.
      SAVE_ERROFORM = T001F-FORNR.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '418' LFB1-BUKRS
                                     RF130-REPID ' ' ' '.
      ENDIF.
      MESSAGE E418 WITH LFB1-BUKRS RF130-REPID.
    ENDIF.
  ELSE.
    SELECT SINGLE * FROM T001F
      WHERE BUKRS    = '   '
      AND   PROGRAMM = 'SAPF130K'
      AND   EVENT    = 'ER'
      AND   KOART    = ' '.

    IF SY-SUBRC = 0.
      IF NOT T001F-FORNR IS INITIAL.
        SAVE_ERROFORM = T001F-FORNR.
      ELSE.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '448' LFB1-BUKRS
                                       RF130-REPID ' ' ' '.
        ENDIF.
        MESSAGE E448 WITH LFB1-BUKRS RF130-REPID.
      ENDIF.
    ELSE.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '393' LFB1-BUKRS
                                     RF130-REPID ' ' ' '.
      ENDIF.
      MESSAGE E393 WITH LFB1-BUKRS RF130-REPID.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_ERROR_FORMULAR

*----------------------------------------------------------------------*
* FORM FIND_TEXTKONS_ANSCHREIBEN
* Textkonserven für das Anschreiben lesen
*----------------------------------------------------------------------*
FORM FIND_TEXTKONS_ANSCHREIBEN.
  SELECT SINGLE * FROM T001G
    WHERE BUKRS    = LFB1-BUKRS
    AND   PROGRAMM = 'SAPF130K'
    AND   TXTID    = TEXTKOAS.

  IF SY-SUBRC = 0.
  ELSE.
    SELECT SINGLE * FROM T001G
      WHERE BUKRS    = '    '
      AND   PROGRAMM = 'SAPF130K'
      AND   TXTID    = TEXTKOAS.

    IF SY-SUBRC = 0.
    ELSE.
      PERFORM MESSAGE_TEXTKONS_AS.
    ENDIF.
  ENDIF.
ENDFORM.                    "FIND_TEXTKONS_ANSCHREIBEN

*----------------------------------------------------------------------*
* FORM SAVE_BSIK
* BSIK-Satz in interne Tabelle HBSIK ablegen
*----------------------------------------------------------------------*
FORM SAVE_BSIK.
  CLEAR  HBSIK.
  CLEAR BSEC.
  IF LFA1-XCPDK EQ 'X'.
* CPD-DATEN
* ---------
    IF NOT BSIK-XCPDD IS INITIAL.
      SELECT SINGLE * FROM BSEC
                          WHERE BUKRS =  SAVE_BUKRS
                          AND   BELNR =  SAVE_BELNR
                          AND   GJAHR =  SAVE_GJAHR
                          AND   BUZEI =  SAVE_BUZEI.
      IF SY-SUBRC = 0.
*------- Alte Verschlüsselung vor 3.0E ? -> Neu verschlüsseln ----------
        IF BSEC-EMPFG+5(1) = '0'.
          MOVE-CORRESPONDING BSEC TO CPDVS.
          CALL FUNCTION 'FI_ONETIMEACNT_RECEIVER_DECODE'
            EXPORTING
              I_CPDVS = CPDVS
            IMPORTING
              E_EMPFG = BSEC-EMPFG.
        ENDIF.

        CLEAR NCHECKSO.

        INCLUDE F130KSEC.

        IF NCHECKSO IS INITIAL.
          MOVE-CORRESPONDING  BSEC          TO HBSIK.
          MOVE                BSEC-SPRAS    TO HBSIK-SPRA2.
        ENDIF.
      ELSE.
        MESSAGE I446 WITH LFA1-LIFNR SAVE_BUKRS.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG.
        ENDIF.
        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '370' SAVE_BUKRS
                                 SAVE_BELNR SAVE_GJAHR SAVE_BUZEI.
        ENDIF.
        MESSAGE E370 WITH SAVE_BUKRS SAVE_BELNR SAVE_GJAHR SAVE_BUZEI.
      ENDIF.
    ELSE.
      MESSAGE I447 WITH LFA1-LIFNR SAVE_BUKRS.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG.
      ENDIF.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '372' SAVE_BUKRS
                                     SAVE_BELNR SAVE_GJAHR SAVE_BUZEI.
      ENDIF.
      MESSAGE E372 WITH SAVE_BUKRS SAVE_BELNR SAVE_GJAHR SAVE_BUZEI.
    ENDIF.
  ENDIF.

  IF NCHECKSO IS INITIAL.
    MOVE RF130-NULLSALD               TO HBSIK-NULLSAL.
    MOVE-CORRESPONDING  BSIK          TO HBSIK.
    MOVE-CORRESPONDING  BSEGA         TO HBSIK.
    MOVE                LFA1-SPRAS    TO HBSIK-SPRAS.
    APPEND HBSIK.
  ENDIF.
ENDFORM.                    "SAVE_BSIK

*----------------------------------------------------------------------*
* FORM SAVE_BUKRS_ADRESSE
* Sicherung der Buchungskreisadresse für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_BUKRS_ADRESSE.
  CLEAR BKADR.
  MOVE-CORRESPONDING SADR TO BKADR.
  BKADR-ADRNR = T001-ADRNR.
ENDFORM.                    "SAVE_BUKRS_ADRESSE

*----------------------------------------------------------------------*
* FORM SAVE_FILIAL_ADRESSE
* Sicherung der Filialadresse für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_FILIAL_ADRESSE.
  CLEAR FIADR.
  MOVE-CORRESPONDING *LFA1 TO FIADR.
  MOVE-CORRESPONDING *LFB1 TO FIADR.
  MOVE *LFA1-LIFNR         TO FIADR-KONTO.
  PERFORM READ_T001S2.
ENDFORM.                    "SAVE_FILIAL_ADRESSE

*----------------------------------------------------------------------*
* FORM SAVE_FILIAL_ADRESSE2
* Sicherung der Filialadresse für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_FILIAL_ADRESSE2.
  CLEAR FIADR.
  MOVE-CORRESPONDING FILIALEN TO FIADR.
  MOVE FILIALEN-LIFNR         TO FIADR-KONTO.
  PERFORM READ_T001S2.
ENDFORM.                    "SAVE_FILIAL_ADRESSE2

*----------------------------------------------------------------------*
* FORM SAVE_ZENTRAL_ADRESSE
* Sicherung der Adresse einer Zentrale für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_ZENTRAL_ADRESSE.
  CLEAR ADRZE.
  MOVE-CORRESPONDING *LFA1 TO ADRZE.
  MOVE-CORRESPONDING *LFB1 TO ADRZE.
  MOVE *LFA1-LIFNR         TO ADRZE-KONTO.
  PERFORM READ_T001S2.
ENDFORM.                    "SAVE_ZENTRAL_ADRESSE

*----------------------------------------------------------------------*
* FORM SAVE_ZENTRAL_ADRESSE2
* Sicherung der Adresse einer Zentrale für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_ZENTRAL_ADRESSE2.
  CLEAR ADRZE.
  MOVE-CORRESPONDING ZENTRALEN TO ADRZE.
  MOVE ZENTRALEN-LIFNR         TO ADRZE-KONTO.
  PERFORM READ_T001S2.
ENDFORM.                    "SAVE_ZENTRAL_ADRESSE2

*----------------------------------------------------------------------*
* FORM SAVE_KUNDEN_ADRESSE
* Sicherung der Liederantenadresse für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_KUNDEN_ADRESSE.
  CLEAR DKADR.
  IF LFA1-XCPDK IS INITIAL.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
* SegmentB-Daten vom KorresBukrs
      MOVE-CORRESPONDING GT_LFB1_KBUKR TO DKADR.


    ELSE.
      MOVE-CORRESPONDING LFB1 TO DKADR.
    ENDIF.
    MOVE-CORRESPONDING LFA1 TO DKADR.
    MOVE LFA1-LIFNR TO DKADR-KONTO.
    SELECT SINGLE * FROM ADRC WHERE ADDRNUMBER EQ LFA1-ADRNR.
    IF SY-SUBRC EQ 0.
      MOVE ADRC-STR_SUPPL1 TO DKADR-STR_SUPPL1.
      MOVE ADRC-STR_SUPPL2 TO DKADR-STR_SUPPL2.
*        MOVE ADRC-STR_SUPPL2+0(10) TO DKADR-KONTO.

    ENDIF.
*    move lfa1-lifnr         to dkadr-konto.
  ELSE.
    MOVE-CORRESPONDING HBSIKH TO DKADR.
    MOVE LFA1-LIFNR           TO DKADR-KONTO.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
* SegmentB-Daten vom KorresBukrs
      MOVE GT_LFB1_KBUKR-EIKTO  TO DKADR-EIKTO.
      MOVE GT_LFB1_KBUKR-ZSABE  TO DKADR-ZSABE.
    ELSE.
      MOVE LFB1-EIKTO           TO DKADR-EIKTO.
      MOVE LFB1-ZSABE           TO DKADR-ZSABE.
    ENDIF.
  ENDIF.
ENDFORM.                    "SAVE_KUNDEN_ADRESSE

*----------------------------------------------------------------------*
* FORM SAVE_RUECKANTWORT_ADRESSE
* Sicherung der Rückantwortadresse für spätere Ausgabe
* je nach Heimatland des Lieferanten
*----------------------------------------------------------------------*
FORM SAVE_RUECKANTWORT_ADRESSE.
  CLEAR RAADR.
  MOVE-CORRESPONDING SADR TO RAADR.
  RAADR-ADRNR = T001E-ADRNR.
ENDFORM.                    "SAVE_RUECKANTWORT_ADRESSE

*----------------------------------------------------------------------*
* FORM READ_T001                                                       *
* Buchungskreisdaten                                                   *
*----------------------------------------------------------------------*
FORM READ_T001.
  SELECT SINGLE * FROM T001
    WHERE BUKRS = LFB1-BUKRS.
  IF SY-SUBRC NE 0.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '373' LFB1-BUKRS
                                   ' ' ' ' ' '.
    ENDIF.
    MESSAGE E373 WITH LFB1-BUKRS.
  ENDIF.
ENDFORM.                                                    "READ_T001

*----------------------------------------------------------------------*
* FORM READ_T001S
* Sachbearbeiter Buchhaltung
*----------------------------------------------------------------------*
FORM READ_T001S.
  CLEAR T001S.
  CLEAR FSABE.
  CLEAR SAVE_BUSAB.
  IF NOT LFB1-BUSAB IS INITIAL.
    CALL FUNCTION 'CORRESPONDENCE_DATA_BUSAB'
      EXPORTING
        I_BUKRS         = LFB1-BUKRS
        I_BUSAB         = LFB1-BUSAB
        I_LANGU         = LANGUAGE
      IMPORTING
        E_T001S         = T001S
        E_FSABE         = FSABE
      EXCEPTIONS
        BUSAB_NOT_FOUND = 01
        OTHERS          = 02.

    IF SY-SUBRC = 01.
      SAVE_BUSAB = LFB1-BUSAB.
      PERFORM MESSAGE_BUSAB.
    ENDIF.
  ENDIF.
ENDFORM.                                                    "READ_T001S

*----------------------------------------------------------------------*
* FORM READ_T001S2
* Sachbearbeiter Buchhaltung  Zentrale/Filiale
*----------------------------------------------------------------------*
FORM READ_T001S2.
  CLEAR *T001S.
  CLEAR *FSABE.
  CLEAR SAVE_BUSAB.
  IF NOT *LFB1-BUSAB IS INITIAL.
    CALL FUNCTION 'CORRESPONDENCE_DATA_BUSAB'
      EXPORTING
        I_BUKRS         = LFB1-BUKRS
        I_BUSAB         = *LFB1-BUSAB
        I_LANGU         = LANGUAGE
      IMPORTING
        E_T001S         = *T001S
        E_FSABE         = *FSABE
      EXCEPTIONS
        BUSAB_NOT_FOUND = 01
        OTHERS          = 02.

    IF SY-SUBRC = 01.
      SAVE_BUSAB = *LFB1-BUSAB.
      PERFORM MESSAGE_BUSAB.
    ENDIF.
  ENDIF.
ENDFORM.                    "READ_T001S2

*----------------------------------------------------------------------*
* FORM READ_T003T
* Texte für Belegarten
*----------------------------------------------------------------------*
FORM READ_T003T.

  SELECT SINGLE * FROM T003T
    WHERE SPRAS = LANGUAGE
    AND   BLART = RF130-BLART.
  IF SY-SUBRC NE 0.
    CASE FLSPRAS.
      WHEN ' '.
        IF LANGUAGE NE SY-LANGU.
          SELECT SINGLE * FROM T003T
            WHERE SPRAS = SY-LANGU
            AND   BLART = RF130-BLART.
          IF SY-SUBRC NE 0.
            IF LANGUAGE NE 'D'.
              SELECT SINGLE * FROM T003T
                WHERE SPRAS = 'D'
                AND   BLART = RF130-BLART.
              IF SY-SUBRC NE 0.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_BELEGART_TXT.
              ELSE.
                LANGUAGE2 = 'D'.
                PERFORM MESSAGE_BELEGART_TXT.
              ENDIF.
            ELSE.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_BELEGART_TXT.
            ENDIF.
          ELSE.
            LANGUAGE2 = SY-LANGU.
            PERFORM MESSAGE_BELEGART_TXT.
          ENDIF.
        ELSE.
          IF LANGUAGE NE 'D'.
            SELECT SINGLE * FROM T003T
              WHERE SPRAS = 'D'
              AND   BLART = RF130-BLART.
            IF SY-SUBRC NE 0.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_BELEGART_TXT.
            ELSE.
              LANGUAGE2 = 'D'.
              PERFORM MESSAGE_BELEGART_TXT.
            ENDIF.
          ELSE.
            LANGUAGE2 = '$'.
            PERFORM MESSAGE_BELEGART_TXT.
          ENDIF.
        ENDIF.
      WHEN 'X'.
        IF LANGUAGE NE LFA1-SPRAS.
          SELECT SINGLE * FROM T003T
            WHERE SPRAS = LFA1-SPRAS
            AND   BLART = RF130-BLART.
          IF SY-SUBRC NE 0.
            IF LANGUAGE NE SY-LANGU.
              SELECT SINGLE * FROM T003T
                WHERE SPRAS = SY-LANGU
                AND   BLART = RF130-BLART.
              IF SY-SUBRC NE 0.
                IF LANGUAGE NE 'D'.
                  SELECT SINGLE * FROM T003T
                    WHERE SPRAS = 'D'
                    AND   BLART = RF130-BLART.
                  IF SY-SUBRC NE 0.
                    LANGUAGE2 = '$'.
                    PERFORM MESSAGE_BELEGART_TXT.
                  ELSE.
                    LANGUAGE2 = 'D'.
                    PERFORM MESSAGE_BELEGART_TXT.
                  ENDIF.
                ELSE.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_BELEGART_TXT.
                ENDIF.
              ELSE.
                LANGUAGE2 = SY-LANGU.
                PERFORM MESSAGE_BELEGART_TXT.
              ENDIF.
            ELSE.
              IF LANGUAGE NE 'D'.
                SELECT SINGLE * FROM T003T
                  WHERE SPRAS = 'D'
                  AND   BLART = RF130-BLART.
                IF SY-SUBRC NE 0.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_BELEGART_TXT.
                ELSE.
                  LANGUAGE2 = 'D'.
                  PERFORM MESSAGE_BELEGART_TXT.
                ENDIF.
              ELSE.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_BELEGART_TXT.
              ENDIF.
            ENDIF.
          ELSE.
            LANGUAGE2 = LFA1-SPRAS.
            PERFORM MESSAGE_BELEGART_TXT.
          ENDIF.
        ELSE.
          IF LANGUAGE NE SY-LANGU.
            SELECT SINGLE * FROM T003T
              WHERE SPRAS = SY-LANGU
              AND   BLART = RF130-BLART.
            IF SY-SUBRC NE 0.
              IF LANGUAGE NE 'D'.
                SELECT SINGLE * FROM T003T
                  WHERE SPRAS = 'D'
                  AND   BLART = RF130-BLART.
                IF SY-SUBRC NE 0.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_BELEGART_TXT.
                ELSE.
                  LANGUAGE2 = 'D'.
                  PERFORM MESSAGE_BELEGART_TXT.
                ENDIF.
              ELSE.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_BELEGART_TXT.
              ENDIF.
            ELSE.
              LANGUAGE2 = SY-LANGU.
              PERFORM MESSAGE_BELEGART_TXT.
            ENDIF.
          ELSE.
            IF LANGUAGE NE 'D'.
              SELECT SINGLE * FROM T003T
                WHERE SPRAS = 'D'
                AND   BLART = RF130-BLART.
              IF SY-SUBRC NE 0.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_BELEGART_TXT.
              ELSE.
                LANGUAGE2 = 'D'.
                PERFORM MESSAGE_BELEGART_TXT.
              ENDIF.
            ELSE.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_BELEGART_TXT.
            ENDIF.
          ENDIF.
        ENDIF.
    ENDCASE.
  ENDIF.

ENDFORM.                                                    "READ_T003T

*----------------------------------------------------------------------*
* FORM READ_T005T
* Länderbezeichnungen
*----------------------------------------------------------------------*
*ORM READ_T005T.
* IF  LFA1-XCPDK IS INITIAL.
*   SELECT SINGLE * FROM T005T
*     WHERE SPRAS = LFA1-SPRAS
*     AND   LAND1 = LFA1-LAND1.
* ELSE.
*   SELECT SINGLE * FROM T005T
*     WHERE SPRAS = LFA1-SPRAS
*     AND   LAND1 = RF130-LAND1.
* ENDIF.
* IF SY-SUBRC NE 0.
*   IF  LFA1-XCPDK IS INITIAL.
*     SELECT SINGLE * FROM T005T
*       WHERE SPRAS = T001-SPRAS
*       AND   LAND1 = LFA1-LAND1.
*   ELSE.
*     SELECT SINGLE * FROM T005T
*       WHERE SPRAS = T001-SPRAS
*       AND   LAND1 = RF130-LAND1.
*   ENDIF.
*   IF SY-SUBRC NE 0.
*     PERFORM MESSAGE_LANDBEZ.
*   ENDIF.
* ENDIF.
*NDFORM.

*----------------------------------------------------------------------*
* FORM READ_T074T
* Bezeichnung der Sonderhauptbuchkennzeichen
*----------------------------------------------------------------------*
FORM READ_T074T.
  SELECT SINGLE * FROM T074T
    WHERE SPRAS = LANGUAGE
    AND   KOART = 'K'
    AND   SHBKZ = SAVE_UMSKZ.
  IF SY-SUBRC NE 0.
    CASE FLSPRAS.
      WHEN ' '.
        IF LANGUAGE NE SY-LANGU.
          SELECT SINGLE * FROM T074T
            WHERE SPRAS = SY-LANGU
            AND   KOART = 'K'
            AND   SHBKZ = SAVE_UMSKZ.
          IF SY-SUBRC NE 0.
            IF LANGUAGE NE 'D'.
              SELECT SINGLE * FROM T074T
                WHERE SPRAS = 'D'
                AND   KOART = 'K'
                AND   SHBKZ = SAVE_UMSKZ.
              IF SY-SUBRC NE 0.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_UMSKZ.
              ELSE.
                LANGUAGE2 = 'D'.
                PERFORM MESSAGE_UMSKZ.
              ENDIF.
            ELSE.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_UMSKZ.
            ENDIF.
          ELSE.
            LANGUAGE2 = SY-LANGU.
            PERFORM MESSAGE_UMSKZ.
          ENDIF.
        ELSE.
          IF LANGUAGE NE 'D'.
            SELECT SINGLE * FROM T074T
              WHERE SPRAS = 'D'
              AND   KOART = 'K'
              AND   SHBKZ = SAVE_UMSKZ.
            IF SY-SUBRC NE 0.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_UMSKZ.
            ELSE.
              LANGUAGE2 = 'D'.
              PERFORM MESSAGE_UMSKZ.
            ENDIF.
          ELSE.
            LANGUAGE2 = '$'.
            PERFORM MESSAGE_UMSKZ.
          ENDIF.
        ENDIF.
      WHEN 'X'.
        IF LANGUAGE NE LFA1-SPRAS.
          SELECT SINGLE * FROM T074T
            WHERE SPRAS = LFA1-SPRAS
            AND   KOART = 'K'
            AND   SHBKZ = SAVE_UMSKZ.
          IF SY-SUBRC NE 0.
            IF LANGUAGE NE SY-LANGU.
              SELECT SINGLE * FROM T074T
                WHERE SPRAS = SY-LANGU
                AND   KOART = 'K'
                AND   SHBKZ = SAVE_UMSKZ.
              IF SY-SUBRC NE 0.
                IF LANGUAGE NE 'D'.
                  SELECT SINGLE * FROM T074T
                    WHERE SPRAS = 'D'
                    AND   KOART = 'K'
                    AND   SHBKZ = SAVE_UMSKZ.
                  IF SY-SUBRC NE 0.
                    LANGUAGE2 = '$'.
                    PERFORM MESSAGE_UMSKZ.
                  ELSE.
                    LANGUAGE2 = 'D'.
                    PERFORM MESSAGE_UMSKZ.
                  ENDIF.
                ELSE.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_UMSKZ.
                ENDIF.
              ELSE.
                LANGUAGE2 = SY-LANGU.
                PERFORM MESSAGE_UMSKZ.
              ENDIF.
            ELSE.
              IF LANGUAGE NE 'D'.
                SELECT SINGLE * FROM T074T
                  WHERE SPRAS = 'D'
                  AND   KOART = 'K'
                  AND   SHBKZ = SAVE_UMSKZ.
                IF SY-SUBRC NE 0.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_UMSKZ.
                ELSE.
                  LANGUAGE2 = 'D'.
                  PERFORM MESSAGE_UMSKZ.
                ENDIF.
              ELSE.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_UMSKZ.
              ENDIF.
            ENDIF.
          ELSE.
            LANGUAGE2 = LFA1-SPRAS.
            PERFORM MESSAGE_UMSKZ.
          ENDIF.
        ELSE.
          IF LANGUAGE NE SY-LANGU.
            SELECT SINGLE * FROM T074T
              WHERE SPRAS = SY-LANGU
              AND   KOART = 'K'
              AND   SHBKZ = SAVE_UMSKZ.
            IF SY-SUBRC NE 0.
              IF LANGUAGE NE 'D'.
                SELECT SINGLE * FROM T074T
                  WHERE SPRAS = 'D'
                  AND   KOART = 'K'
                  AND   SHBKZ = SAVE_UMSKZ.
                IF SY-SUBRC NE 0.
                  LANGUAGE2 = '$'.
                  PERFORM MESSAGE_UMSKZ.
                ELSE.
                  LANGUAGE2 = 'D'.
                  PERFORM MESSAGE_UMSKZ.
                ENDIF.
              ELSE.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_UMSKZ.
              ENDIF.
            ELSE.
              LANGUAGE2 = SY-LANGU.
              PERFORM MESSAGE_UMSKZ.
            ENDIF.
          ELSE.
            IF LANGUAGE NE 'D'.
              SELECT SINGLE * FROM T074T
                WHERE SPRAS = 'D'
                AND   KOART = 'K'
                AND   SHBKZ = SAVE_UMSKZ.
              IF SY-SUBRC NE 0.
                LANGUAGE2 = '$'.
                PERFORM MESSAGE_UMSKZ.
              ELSE.
                LANGUAGE2 = 'D'.
                PERFORM MESSAGE_UMSKZ.
              ENDIF.
            ELSE.
              LANGUAGE2 = '$'.
              PERFORM MESSAGE_UMSKZ.
            ENDIF.
          ENDIF.
        ENDIF.
    ENDCASE.
  ENDIF.
ENDFORM.                                                    "READ_T074T

*----------------------------------------------------------------------*
* FORM SUMM_ABSTLI
* Abstimmliste für Lieferanten (CPD und nicht Zentralen) aufbauen.
*----------------------------------------------------------------------*
FORM SUMM_ABSTLI.
  IF  NOT RF130-DMSHB IS INITIAL
  AND NOT RF130-WRSHB IS INITIAL.
    CLEAR ABSTLI.
    ABSTLI-KONTO      =    LFA1-LIFNR.          "Lief. bzw. Zentrale
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-CPDKUNDE   =    RF130-EMPFG.         "CPD-Lieferant
    ABSTLI-NAME1C     =    RF130-NAME1.
    ABSTLI-LAND1C     =    RF130-LAND1.
    ABSTLI-PSTLZC     =    RF130-PSTLZ.
    ABSTLI-ORT01C     =    RF130-ORT01.
    ABSTLI-REGIOC     =    RF130-REGIO.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-HWAER      =    T001-WAERS.
    ABSTLI-WAERS      =    RF130-WAERS.
    ABSTLI-HWBETR     =    RF130-DMSHB.
    ABSTLI-FWBETR     =    RF130-WRSHB.
    ABSTLI-FLGSALD    =    '2'.
    COLLECT ABSTLI.
  ENDIF.
ENDFORM.                    "SUMM_ABSTLI

*----------------------------------------------------------------------*
* FORM SUMM_ABSTLI_ZENTRALE
* Abstimmliste für Zentralen aufbauen
*----------------------------------------------------------------------*
FORM SUMM_ABSTLI_ZENTRALE.
  LOOP AT GSALDO.
    CLEAR ABSTLI.
    ABSTLI-KONTO      =    LFA1-LIFNR.          " Zentrale
    ABSTLI-ZENTRALE   =    LFA1-LIFNR.
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-HWAER      =    T001-WAERS.
    ABSTLI-WAERS      =    GSALDO-WAERS.
    ABSTLI-HWBETR     =    GSALDO-HWBETR.
    ABSTLI-FWBETR     =    GSALDO-FWBETR.
    ABSTLI-FLGSALD    =    '2'.
    COLLECT ABSTLI.
  ENDLOOP.

  LOOP AT FILIALEN.
    CLEAR ABSTLI.
    ABSTLI-KONTO      =    LFA1-LIFNR.          " Zentrale
    ABSTLI-ZENTRALE   =    LFA1-LIFNR.
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-FILIALE    =    FILIALEN-LIFNR.       "Filiale
    ABSTLI-NAME1K     =    FILIALEN-NAME1.
    ABSTLI-LAND1K     =    FILIALEN-LAND1.
    ABSTLI-PSTLZK     =    FILIALEN-PSTLZ.
    ABSTLI-ORT01K     =    FILIALEN-ORT01.
    ABSTLI-REGIOK     =    FILIALEN-REGIO.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-FLGSALD    =    '3'.
    ABSTLI-UNTYP      =    'F'.
    ABSTLI-FLZEN      =    'Z'.
    COLLECT ABSTLI.
  ENDLOOP.

ENDFORM.                    "SUMM_ABSTLI_ZENTRALE

*----------------------------------------------------------------------*
* FORM SUMM_ABSTLI_FILIALE
* Abstimmliste für dez. verarb. Filiale aufbauen
*----------------------------------------------------------------------*
FORM SUMM_ABSTLI_FILIALE.
  LOOP AT GSALDO.
    CLEAR ABSTLI.
    ABSTLI-KONTO      =    LFA1-LIFNR.              "dezv. Filiale
    ABSTLI-FILIALE    =    LFA1-LIFNR.
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-HWAER      =    T001-WAERS.
    ABSTLI-WAERS      =    GSALDO-WAERS.
    ABSTLI-HWBETR     =    GSALDO-HWBETR.
    ABSTLI-FWBETR     =    GSALDO-FWBETR.
    ABSTLI-FLGSALD    =    '2'.
    COLLECT ABSTLI.
  ENDLOOP.

  LOOP AT ZENTRALEN.
    CLEAR ABSTLI.
    ABSTLI-KONTO      =    LFA1-LIFNR.              "dezv. Filiale
    ABSTLI-FILIALE    =    LFA1-LIFNR.
    ABSTLI-NAME1Z     =    LFA1-NAME1.
    ABSTLI-LAND1Z     =    LFA1-LAND1.
    ABSTLI-PSTLZZ     =    LFA1-PSTLZ.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-REGIOZ     =    LFA1-REGIO.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ORT01Z     =    LFA1-ORT01.
    ABSTLI-ZENTRALE   =    ZENTRALEN-LIFNR.          "Zentrale
    ABSTLI-NAME1K     =    ZENTRALEN-NAME1.
    ABSTLI-LAND1K     =    ZENTRALEN-LAND1.
    ABSTLI-PSTLZK     =    ZENTRALEN-PSTLZ.
    ABSTLI-ORT01K     =    ZENTRALEN-ORT01.
    ABSTLI-REGIOK     =    ZENTRALEN-REGIO.
    IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
      ABSTLI-BUKRS      =    GT_KBBUKR-KBUKR.
    ELSE.
      ABSTLI-BUKRS      =    LFB1-BUKRS.
    ENDIF.
    ABSTLI-FLGSALD    =    '3'.
    ABSTLI-UNTYP      =    'Z'.
    ABSTLI-FLZEN      =    'F'.
    COLLECT ABSTLI.
  ENDLOOP.


ENDFORM.                    "SUMM_ABSTLI_FILIALE

*----------------------------------------------------------------------*
* FORM SUMM_ENDSUMME
* Gesamtsaldo eines Reportlaufes ermitteln
*----------------------------------------------------------------------*
FORM SUMM_ENDSUMME.
  IF RF130-DMSHB NE '0' OR RF130-WRSHB NE '0'.              "Note 692710
    MOVE RF130-WAERS TO ENDSUMME-WAERS.
    MOVE RF130-WRSHB TO ENDSUMME-FWBETR.
    MOVE RF130-DMSHB TO ENDSUMME-HWBETR.
    IF RF130-WAERS NE T001-WAERS.
      MOVE RF130-WRSHB TO ENDSUMME-SALDO.
    ELSE.
      MOVE RF130-DMSHB TO ENDSUMME-SALDO.
    ENDIF.
    COLLECT ENDSUMME.
    MOVE *RF130-WAERS TO ENDSUMMEE-WAERS.
    MOVE *RF130-WRSHB TO ENDSUMMEE-FWBETR.
    MOVE *RF130-DMSHB TO ENDSUMMEE-HWBETR.
    IF *RF130-WAERS NE T001-WAERS.
      MOVE *RF130-WRSHB TO ENDSUMMEE-SALDO.
    ELSE.
      MOVE *RF130-DMSHB TO ENDSUMMEE-SALDO.
    ENDIF.
    COLLECT ENDSUMMEE.
  ENDIF.
ENDFORM.                    "SUMM_ENDSUMME

*----------------------------------------------------------------------*
* FORM SUMM_FILSAL
* Saldo einer Filiale ermitteln
*----------------------------------------------------------------------*
FORM SUMM_FILSAL.
  IF RF130-DMSHB NE '0' OR RF130-WRSHB NE '0'.              "Note 692710
    MOVE RF130-WAERS TO FILSAL-WAERS.
    MOVE RF130-DMSHB TO FILSAL-HWBETR.
    MOVE RF130-WRSHB TO FILSAL-FWBETR.
    COLLECT FILSAL.
    MOVE *RF130-WAERS TO FILSALE-WAERS.
    MOVE *RF130-DMSHB TO FILSALE-HWBETR.
    MOVE *RF130-WRSHB TO FILSALE-FWBETR.
    COLLECT FILSALE.
  ENDIF.
ENDFORM.                    "SUMM_FILSAL

*----------------------------------------------------------------------*
* FORM SUMM_FILIAL_ADRESSEN
* Adressen der Filialen einer Zentrale sichern
*----------------------------------------------------------------------*
FORM SUMM_FILIAL_ADRESSEN.
  MOVE-CORRESPONDING *LFA1 TO FILIALEN.
  MOVE-CORRESPONDING *LFB1 TO FILIALEN.
  COLLECT FILIALEN.
ENDFORM.                    "SUMM_FILIAL_ADRESSEN

*----------------------------------------------------------------------*
* FORM SUMM_ZENTRAL_ADRESSEN
* Adressen der Zentralen einer dezentral verarbeiteten Filiale
*----------------------------------------------------------------------*
FORM SUMM_ZENTRAL_ADRESSEN.
  MOVE-CORRESPONDING *LFA1 TO ZENTRALEN.
  MOVE-CORRESPONDING *LFB1 TO ZENTRALEN.
  COLLECT ZENTRALEN.
ENDFORM.                    "SUMM_ZENTRAL_ADRESSEN

*----------------------------------------------------------------------*
* FORM SUMM_GSALDO
* Gesamtsaldo eines KREDitors bzw einer Zentrale ermitteln
*----------------------------------------------------------------------*
FORM SUMM_GSALDO.
  IF RF130-DMSHB NE '0' OR RF130-WRSHB NE '0'.              "Note 692710
    MOVE RF130-WAERS TO GSALDO-WAERS.
    MOVE RF130-DMSHB TO GSALDO-HWBETR.
    MOVE RF130-WRSHB TO GSALDO-FWBETR.
    COLLECT GSALDO.
    MOVE *RF130-WAERS TO GSALDOE-WAERS.
    MOVE *RF130-DMSHB TO GSALDOE-HWBETR.
    MOVE *RF130-WRSHB TO GSALDOE-FWBETR.
    COLLECT GSALDOE.
  ENDIF.
ENDFORM.                    "SUMM_GSALDO

*----------------------------------------------------------------------*
* FORM SUMM_HWSALD
* Hauswährungssaldo eines KREDitors bzw einer Zentrale ermitteln
*----------------------------------------------------------------------*
FORM SUMM_HWSALD.
  HWSALD = HWSALD + RF130-DMSHB.
ENDFORM.                    "SUMM_HWSALD

*----------------------------------------------------------------------*
* FORM SUMM_HWSALDCP
* Hauswährungssaldo eines CPD-Konto's insgesammt
*----------------------------------------------------------------------*
FORM SUMM_HWSALDCP.
  HWSALDCP = HWSALDCP + RF130-DMSHB.
ENDFORM.                    "SUMM_HWSALDCP

*----------------------------------------------------------------------*
* FORM SUMM_SUMSKW
* Salden pro Umsatzkennzeichen ermitteln für Lieferant bzw. Filialen
*----------------------------------------------------------------------*
FORM SUMM_SUMSKW.
  IF RF130-DMSHB NE '0' OR RF130-WRSHB NE '0'.              "Note 692710
    MOVE RF130-WAERS TO SUMSKW-WAERS.
    MOVE RF130-DMSHB TO SUMSKW-HWBETR.
    MOVE RF130-WRSHB TO SUMSKW-FWBETR.
    COLLECT SUMSKW.
    MOVE *RF130-WAERS TO SUMSKWE-WAERS.
    MOVE *RF130-DMSHB TO SUMSKWE-HWBETR.
    MOVE *RF130-WRSHB TO SUMSKWE-FWBETR.
    COLLECT SUMSKWE.
  ENDIF.
ENDFORM.                    "SUMM_SUMSKW

*----------------------------------------------------------------------*
* FORM SUMM_SUMSKZW
* Salden pro Umsatzkennzeichen ermitteln für Zentrale
*----------------------------------------------------------------------*
FORM SUMM_SUMSKZW.
* MOVE RF130-UMSKZ TO SUMSKZW-UMSKZ.
* MOVE RF130-WAERS TO SUMSKZW-WAERS.
* MOVE RF130-WRSHB TO SUMSKZW-HWBETR.
* MOVE RF130-DMSHB TO SUMSKZW-FWBETR.
* COLLECT SUMSKZW.
ENDFORM.                    "SUMM_SUMSKZW

*----------------------------------------------------------------------*
* FORM SUMM_ZENSAL
* Saldo den eine Zentrale ohne ihre Filialen hat ermitteln
*----------------------------------------------------------------------*
FORM SUMM_ZENSAL.
  IF RF130-DMSHB NE '0' OR RF130-WRSHB NE '0'.              "Note 692710
    MOVE RF130-WAERS TO ZENSAL-WAERS.
    MOVE RF130-DMSHB TO ZENSAL-HWBETR.
    MOVE RF130-WRSHB TO ZENSAL-FWBETR.
    COLLECT ZENSAL.
    MOVE *RF130-WAERS TO ZENSALE-WAERS.
    MOVE *RF130-DMSHB TO ZENSALE-HWBETR.
    MOVE *RF130-WRSHB TO ZENSALE-FWBETR.
    COLLECT ZENSALE.
  ENDIF.
ENDFORM.                    "SUMM_ZENSAL

*----------------------------------------------------------------------*
* FORM OP_BETRAG
*----------------------------------------------------------------------*
FORM OP_BETRAG.
  IF RF130-WAERS NE T001-WAERS.
    MOVE RF130-WRSHB TO RF130-OPBETRAG.
  ELSE.
    MOVE RF130-DMSHB TO RF130-OPBETRAG.
  ENDIF.
ENDFORM.                    "OP_BETRAG

*----------------------------------------------------------------------*
* FORM PRUEFEN_CPDKUNDE
* Stamm soll nur einmal pro bukrs und kombination der Sortfelder
* extrahiert werden
*----------------------------------------------------------------------*
FORM PRUEFEN_CPDKUNDE.
  LOOP AT CPDKUNDEN
    WHERE LIFNR   = LFA1-LIFNR
    AND   SORTK1  = SORTK1
    AND   SORTK2  = SORTK2
    AND   SORTK3  = SORTK3
    AND   SORTK4  = SORTK4
    AND   SORTK5  = SORTK5.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC NE 0.
    FLSTAMM = 'X'.
    CLEAR CPDKUNDEN.
    MOVE LFA1-LIFNR TO CPDKUNDEN-LIFNR.
    MOVE SORTK1     TO CPDKUNDEN-SORTK1.
    MOVE SORTK2     TO CPDKUNDEN-SORTK2.
    MOVE SORTK3     TO CPDKUNDEN-SORTK3.
    MOVE SORTK4     TO CPDKUNDEN-SORTK4.
    MOVE SORTK5     TO CPDKUNDEN-SORTK5.
    APPEND CPDKUNDEN.
  ENDIF.
ENDFORM.                    "PRUEFEN_CPDKUNDE

*----------------------------------------------------------------------*
* FORM PRUEFEN_ZENTFILI
*----------------------------------------------------------------------*
FORM PRUEFEN_ZENTFILI.
  CLEAR SAVE_ZENTRALE.
  CLEAR SAVE_FILIALE.
  CLEAR SAVE2_ZENTRAL.
  CLEAR SAVE2_FILIALE.

  IF HBSIKH-UNTYP = 'Z'.
    SAVE_ZENTRALE = LFA1-LIFNR.
  ENDIF.

  IF HBSIKH-UNTYP = 'F'.
    SAVE_FILIALE  = LFA1-LIFNR.
  ENDIF.

ENDFORM.                    "PRUEFEN_ZENTFILI

*----------------------------------------------------------------------*
* FORM PRUEFEN_ZENTFILI2
*----------------------------------------------------------------------*
FORM PRUEFEN_ZENTFILI2.
  CLEAR SAVE_ZENTRALE.
  CLEAR SAVE_FILIALE.
  IF ABSTLI-FLZEN = 'Z'.
    SAVE_ZENTRALE = ABSTLI-KONTO.
  ENDIF.
  IF ABSTLI-FLZEN = 'F'.
    SAVE_FILIALE  = ABSTLI-KONTO.
  ENDIF.
ENDFORM.                    "PRUEFEN_ZENTFILI2

*----------------------------------------------------------------------*
* FORM CLEAR_RF130_PARTIAL
*----------------------------------------------------------------------*
FORM CLEAR_RF130_PARTIAL.
  CLEAR RF130-EMPFG.              "nur selektives löschen, da
  CLEAR RF130-ANRED.              "einige Feldinhalte permanent
  CLEAR RF130-NAME1.              "gebraucht werden
  CLEAR RF130-NAME2.
  CLEAR RF130-NAME3.
  CLEAR RF130-NAME4.
  CLEAR RF130-STRAS.
  CLEAR RF130-PFACH.
  CLEAR RF130-PSTL2.
  CLEAR RF130-LAND1.
  CLEAR RF130-PSTLZ.
  CLEAR RF130-ORT01.
  CLEAR RF130-ORT02.
  CLEAR RF130-REGIO.
  CLEAR RF130-SPRAS.
  CLEAR RF130-BLART.
  CLEAR RF130-BLDAT.
  CLEAR RF130-UNTTYP.
  CLEAR RF130-DMSHB.
  CLEAR RF130-WRSHB.
  CLEAR RF130-WAERS.
  CLEAR RF130-GSBER.
  CLEAR RF130-BELNR.
  CLEAR RF130-XBLNR.
  CLEAR RF130-BELEGNUM.
  CLEAR RF130-SGTXT.
  CLEAR RF130-NULLSALD.
  CLEAR RF130-UMSKZ.
  CLEAR RF130-MONAT.
  CLEAR RF130-GJAHR.
  CLEAR RF130-BSCHL.
  CLEAR RF130-BSTAT.
*  CLEAR RF130-AUGDT.
*  CLEAR RF130-AUGBL.
  CLEAR RF130-ZUONR.
  CLEAR RF130-NETDT.
ENDFORM.                    "CLEAR_RF130_PARTIAL

*----------------------------------------------------------------------*
* FORM TEILAUSWAHL
*----------------------------------------------------------------------*
FORM TEILAUSWAHL.
  IF NOT ANZAHL IS INITIAL.
    IF LFA1-XCPDK = 'X'.
      IF HBSIKCPD-EMPFG NE SAVE_CPDEMPFG.
        TEILAUSW = TEILAUSW + 1.
        SAVE_CPDEMPFG = HBSIKCPD-EMPFG.
      ENDIF.
    ELSE.
      IF NOT FLHBSIK IS INITIAL.
        IF LFA1-LIFNR  NE SAVE_KONTO.
          TEILAUSW = TEILAUSW + 1.
          SAVE_KONTO  = LFA1-LIFNR.
        ENDIF.
      ELSE.
        IF FLUNTTYP2 = 'Z'.
          IF ZENTUFIL-ZENTRALE NE SAVE_KONTO.
            TEILAUSW = TEILAUSW + 1.
            SAVE_KONTO  = ZENTUFIL-ZENTRALE..
          ENDIF.
        ENDIF.
        IF FLUNTTYP2 = 'F'.
          IF FILUZENTH-FILIALE NE SAVE_KONTO.
            TEILAUSW = TEILAUSW + 1.
            SAVE_KONTO  = FILUZENTH-FILIALE..
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

    IF TEILAUSW = ANZAHL.
      EXTRACT = 'X'.
    ENDIF.
    IF TEILAUSW GT ANZAHL.
      TEILAUSW = '1'.
    ENDIF.
    IF TEILAUSW LT ANZAHL.
      EXTRACT = ' '.
      IF NOT FLHBSIK IS INITIAL.
        IF FLUNTTYP2 = 'Z'.
          PERFORM MARK_ZENFIL9.
        ENDIF.
      ELSE.
        IF FLUNTTYP2 = 'Z'.
          PERFORM MARK_ZENFIL8.
        ENDIF.
        IF FLUNTTYP2 = 'F'.
          PERFORM MARK_ZENFIL7.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "TEILAUSWAHL

*----------------------------------------------------------------------*
* FORM ENDPROTECT
*----------------------------------------------------------------------*
FORM ENDPROTECT.
  CALL FUNCTION 'CONTROL_FORM'
    EXPORTING
      COMMAND = 'ENDPROTECT'.
  FLPROTECT = ' '.
ENDFORM.                    "ENDPROTECT

*----------------------------------------------------------------------*
* FORM PROTECT
*----------------------------------------------------------------------*
FORM PROTECT.
  CALL FUNCTION 'CONTROL_FORM'
    EXPORTING
      COMMAND = 'PROTECT'.
  FLPROTECT = 'X'.
ENDFORM.                    "PROTECT

*----------------------------------------------------------------------*
* FORM FILIALE
*----------------------------------------------------------------------*
FORM FILIALE.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = BSIK-FILKD.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = BSIK-FILKD.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' BSIK-FILKD
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH BSIK-FILKD.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = BSIK-FILKD.
  FILLFB1-BUKRS = SAVE_BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = SAVE_BUKRS
      AND   LIFNR = BSIK-FILKD.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' BSIK-FILKD
                                     SAVE_BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH BSIK-FILKD SAVE_BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "FILIALE

*----------------------------------------------------------------------*
* FORM FILIALE2
*----------------------------------------------------------------------*
FORM FILIALE2.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = HBSIK-FILKD.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = HBSIK-FILKD.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' HBSIK-FILKD
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH HBSIK-FILKD.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = HBSIK-FILKD.
  FILLFB1-BUKRS = SAVE_BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = SAVE_BUKRS
      AND   LIFNR = HBSIK-FILKD.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' HBSIK-FILKD
                                     SAVE_BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH HBSIK-FILKD SAVE_BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "FILIALE2

*----------------------------------------------------------------------*
* FORM FILIALE3
*----------------------------------------------------------------------*
FORM FILIALE3.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = FILUZENTH-FILIALE.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO LFA1
      WHERE LIFNR = FILUZENTH-FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' FILUZENTH-FILIALE
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH FILUZENTH-FILIALE.
    ELSE.
      MOVE-CORRESPONDING LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = FILUZENTH-FILIALE.
  FILLFB1-BUKRS = FILUZENTH-BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO LFB1
      WHERE BUKRS = FILUZENTH-BUKRS
      AND   LIFNR = FILUZENTH-FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' FILUZENTH-FILIALE
                                     FILUZENTH-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH FILUZENTH-FILIALE FILUZENTH-BUKRS.
    ELSE.
      MOVE-CORRESPONDING LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "FILIALE3

*----------------------------------------------------------------------*
* FORM FILIALE4
*----------------------------------------------------------------------*
FORM FILIALE4.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = ZENTRALENL-FILIALE.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = ZENTRALENL-FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' ZENTRALENL-FILIALE
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH ZENTRALENL-FILIALE.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = ZENTRALENL-FILIALE.
  FILLFB1-BUKRS = ZENTRALENL-BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = ZENTRALENL-BUKRS
      AND   LIFNR = ZENTRALENL-FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' ZENTRALENL-FILIALE
                                     ZENTRALENL-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH ZENTRALENL-FILIALE ZENTRALENL-BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "FILIALE4

*----------------------------------------------------------------------*
* FORM FILIALE5
*----------------------------------------------------------------------*
FORM FILIALE5.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = SAVE3_FILIALE.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = SAVE3_FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' SAVE3_FILIALE
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH SAVE3_FILIALE.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = SAVE3_FILIALE.
  FILLFB1-BUKRS = LFB1-BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = LFB1-BUKRS
      AND   LIFNR = SAVE3_FILIALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' SAVE3_FILIALE
                                     LFB1-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH SAVE3_FILIALE LFB1-BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "FILIALE5

*----------------------------------------------------------------------*
* FORM FILIALE6
*----------------------------------------------------------------------*
FORM FILIALE6.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  FILLFA1-MANDT = SY-MANDT.
  FILLFA1-LIFNR = FILIALENL-KONTO.
  READ TABLE FILLFA1 BINARY SEARCH WITH KEY FILLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFA1 TO LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO LFA1
      WHERE LIFNR = FILIALENL-KONTO.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '374' FILIALENL-KONTO
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E374 WITH FILIALENL-KONTO.
    ELSE.
      MOVE-CORRESPONDING LFA1 TO FILLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  FILLFB1-MANDT = SY-MANDT.
  FILLFB1-LIFNR = FILIALENL-KONTO.
  FILLFB1-BUKRS = FILIALENL-BUKRS.
  READ TABLE FILLFB1 BINARY SEARCH WITH KEY FILLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING FILLFB1 TO LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO LFB1
      WHERE BUKRS = FILIALENL-BUKRS
      AND   LIFNR = FILIALENL-KONTO.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '375' FILIALENL-KONTO
                                     FILIALENL-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E375 WITH FILIALENL-KONTO FILIALENL-BUKRS.
    ELSE.
      MOVE-CORRESPONDING LFB1 TO FILLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT FILLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND FILLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "FILIALE6

*----------------------------------------------------------------------*
* FORM ZENTRALE
*----------------------------------------------------------------------*
FORM ZENTRALE.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  ZENLFA1-MANDT = SY-MANDT.
  ZENLFA1-LIFNR = LFA1-LIFNR.
  READ TABLE ZENLFA1 BINARY SEARCH WITH KEY ZENLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.

  IF SY-SUBRC NE 0.
    MOVE-CORRESPONDING LFA1 TO ZENLFA1.
    CASE SAVE2_SUBRC.
      WHEN 4.
        INSERT ZENLFA1 INDEX INDEX3.
      WHEN 8.
        APPEND ZENLFA1.
    ENDCASE.
  ENDIF.

  ZENLFB1-MANDT = SY-MANDT.
  ZENLFB1-LIFNR = LFA1-LIFNR.
  ZENLFB1-BUKRS = LFB1-BUKRS.
  READ TABLE ZENLFB1 BINARY SEARCH WITH KEY ZENLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.

  IF SY-SUBRC NE 0.
    IF G_LFB1_DATA EQ '1'.
      MOVE-CORRESPONDING G_WA_LFB1 TO ZENLFB1.
    ELSE.
      MOVE-CORRESPONDING LFB1 TO ZENLFB1.
    ENDIF.

    CASE SAVE2_SUBRC.
      WHEN 4.
        INSERT ZENLFB1 INDEX INDEX3.
      WHEN 8.
        APPEND ZENLFB1.
    ENDCASE.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "ZENTRALE

*----------------------------------------------------------------------*
* FORM ZENTRALE2
*----------------------------------------------------------------------*
FORM ZENTRALE2.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  ZENLFA1-MANDT = SY-MANDT.
  ZENLFA1-LIFNR = FILUZENTH-ZENTRALE.
  READ TABLE ZENLFA1 BINARY SEARCH WITH KEY ZENLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = FILUZENTH-ZENTRALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '376' FILUZENTH-ZENTRALE
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E376 WITH FILUZENTH-ZENTRALE.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO ZENLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  ZENLFB1-MANDT = SY-MANDT.
  ZENLFB1-LIFNR = FILUZENTH-ZENTRALE.
  ZENLFB1-BUKRS = FILUZENTH-BUKRS.
  READ TABLE ZENLFB1 BINARY SEARCH WITH KEY ZENLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = FILUZENTH-BUKRS
      AND   LIFNR = FILUZENTH-ZENTRALE.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '377' FILUZENTH-ZENTRALE
                                     FILUZENTH-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E377 WITH FILUZENTH-ZENTRALE FILUZENTH-BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO ZENLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "ZENTRALE2

*----------------------------------------------------------------------*
* FORM ZENTRALE3
*----------------------------------------------------------------------*
FORM ZENTRALE3.
  INDEXS = SY-TABIX.

  CLEAR LFB1.
  CLEAR LFA1.

  ZENLFA1-MANDT = SY-MANDT.
  ZENLFA1-LIFNR = ZENTRALENL-KONTO.
  READ TABLE ZENLFA1 BINARY SEARCH WITH KEY ZENLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFA1 TO LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO LFA1
      WHERE LIFNR = ZENTRALENL-KONTO.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '376' ZENTRALENL-KONTO
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E376 WITH ZENTRALENL-KONTO.
    ELSE.
      MOVE-CORRESPONDING LFA1 TO ZENLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  ZENLFB1-MANDT = SY-MANDT.
  ZENLFB1-LIFNR = ZENTRALENL-KONTO.
  ZENLFB1-BUKRS = ZENTRALENL-BUKRS.
  READ TABLE ZENLFB1 BINARY SEARCH WITH KEY ZENLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFB1 TO LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO LFB1
      WHERE BUKRS = ZENTRALENL-BUKRS
      AND   LIFNR = ZENTRALENL-KONTO.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '377' ZENTRALENL-KONTO
                                     ZENTRALENL-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E377 WITH ZENTRALENL-KONTO ZENTRALENL-BUKRS.
    ELSE.
      MOVE-CORRESPONDING LFB1 TO ZENLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "ZENTRALE3

*----------------------------------------------------------------------*
* FORM ZENTRALE4
*----------------------------------------------------------------------*
FORM ZENTRALE4.
  INDEXS = SY-TABIX.

  CLEAR *LFB1.
  CLEAR *LFA1.

  ZENLFA1-MANDT = SY-MANDT.
  ZENLFA1-LIFNR = SAVE3_ZENTRAL.
  READ TABLE ZENLFA1 BINARY SEARCH WITH KEY ZENLFA1(13).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFA1 TO *LFA1.
  ELSE.
    SELECT SINGLE * FROM LFA1 INTO *LFA1
      WHERE LIFNR = SAVE3_ZENTRAL.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '376' SAVE3_ZENTRAL
                                     ' ' ' ' ' '.
      ENDIF.
      MESSAGE E376 WITH SAVE3_ZENTRAL.
    ELSE.
      MOVE-CORRESPONDING *LFA1 TO ZENLFA1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFA1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFA1.
      ENDCASE.
    ENDIF.
  ENDIF.

  ZENLFB1-MANDT = SY-MANDT.
  ZENLFB1-LIFNR = SAVE3_ZENTRAL.
  ZENLFB1-BUKRS = LFB1-BUKRS.
  READ TABLE ZENLFB1 BINARY SEARCH WITH KEY ZENLFB1(17).
  SAVE2_SUBRC = SY-SUBRC.
  INDEX3 = SY-TABIX.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING ZENLFB1 TO *LFB1.
  ELSE.
    SELECT SINGLE * FROM LFB1 INTO *LFB1
      WHERE BUKRS = LFB1-BUKRS
      AND   LIFNR = SAVE3_ZENTRAL.
    IF SY-SUBRC NE 0.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '377' SAVE3_ZENTRAL
                                     LFB1-BUKRS ' ' ' '.
      ENDIF.
      MESSAGE E377 WITH SAVE3_ZENTRAL LFB1-BUKRS.
    ELSE.
      MOVE-CORRESPONDING *LFB1 TO ZENLFB1.
      CASE SAVE2_SUBRC.
        WHEN 4.
          INSERT ZENLFB1 INDEX INDEX3.
        WHEN 8.
          APPEND ZENLFB1.
      ENDCASE.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                                                    "ZENTRALE4

*----------------------------------------------------------------------*
* FORM SAVE_FILUZENT
*----------------------------------------------------------------------*
FORM SAVE_FILUZENT.
  CLEAR FILUZENT.

  IF FLDIREKT = 'X'.
    MOVE LFA1-LIFNR          TO FILUZENT-FILIALE.
    MOVE '        '          TO FILUZENT-ZENTRALE.          "LFB1-LNRZE
    MOVE 'X'                 TO FILUZENT-DIREKT.
    MOVE RF130-NULLSALD      TO FILUZENT-NULLSAL.
    MOVE-CORRESPONDING BSIK  TO FILUZENT.
    MOVE-CORRESPONDING BSEGA TO FILUZENT.
    MOVE SAVE_BUKRS          TO FILUZENT-BUKRS.
  ELSE.
    MOVE BSIK-FILKD          TO FILUZENT-FILIALE.
    MOVE LFA1-LIFNR          TO FILUZENT-ZENTRALE.
    MOVE RF130-NULLSALD      TO FILUZENT-NULLSAL.
    MOVE-CORRESPONDING BSIK  TO FILUZENT.
    MOVE-CORRESPONDING BSEGA TO FILUZENT.
    MOVE SAVE_BUKRS          TO FILUZENT-BUKRS.
  ENDIF.
  APPEND FILUZENT.

  CLEAR FLDIREKT.
ENDFORM.                    "SAVE_FILUZENT

*----------------------------------------------------------------------*
* FORM SAVE_ZENTUFIL
*----------------------------------------------------------------------*
FORM SAVE_ZENTUFIL.
  CLEAR ZENTUFIL.

  MOVE LFA1-LIFNR          TO ZENTUFIL-ZENTRALE.
  MOVE BSIK-FILKD          TO ZENTUFIL-FILIALE.
  MOVE RF130-NULLSALD      TO ZENTUFIL-NULLSAL.
  MOVE-CORRESPONDING BSIK  TO ZENTUFIL.
  MOVE-CORRESPONDING BSEGA TO ZENTUFIL.
  MOVE SAVE_BUKRS          TO ZENTUFIL-BUKRS.
  APPEND ZENTUFIL.

ENDFORM.                    "SAVE_ZENTUFIL

*----------------------------------------------------------------------*
* FORM FILIALEN
*----------------------------------------------------------------------*
FORM FILIALEN.

*-------Filialen einer Zentrale mit dezentraler Verarbeitung -----------
*-------abarbeiten------------------------------------------------------

  SORT ZENTRALENL.
  LOOP AT ZENTRALENL.

    IF  NOT ZENTRALENL-KONTO   IS INITIAL
    AND     ZENTRALENL-FILIALE IS INITIAL.
      SAVE2_ZENTRAL = ZENTRALENL-KONTO.
    ENDIF.

*-------Filialen bei denen die Zentrale bearbeitet wurde,---------------
*-------die Filialen weisen aber einen Nullsaldo auf--------------------
    IF  NOT ZENTRALENL-KONTO   IS INITIAL
    AND NOT ZENTRALENL-FILIALE IS INITIAL
    AND NOT ZENTRALENL-XDEZV   IS INITIAL
    AND     ZENTRALENL-BEARB   IS INITIAL
    AND     ZENTRALENL-KONTO   =  SAVE2_ZENTRAL.
    ELSE.
*-------dezv. Filialen bei denen die Zentrale nicht selektiert wurde,---
*-------weil die Zentrale nicht in KD_LIFNR war oder ein----------------
*-------Fehler auftrat, nachlesen---------------------------------------
      IF  NOT ZENTRALENL-KONTO   IS INITIAL
      AND NOT ZENTRALENL-FILIALE IS INITIAL
      AND NOT ZENTRALENL-XDEZV   IS INITIAL
      AND     ZENTRALENL-BEARB   IS INITIAL.

*-------Selektion  LFA1-------------------------------------------------
        IF ZENTRALENL-FILIALE IN KD_LIFNR.
          SELECT SINGLE * FROM LFA1
            WHERE LIFNR = ZENTRALENL-KONTO.
*          READ TABLE GT_LFA1 WITH KEY LIFNR = ZENTRALENL-KONTO
*                                                 BINARY SEARCH.
          IF SY-SUBRC NE 0.
            MOVE 'F' TO ZENTRALENL-BEARB.
            MODIFY ZENTRALENL.

            INDEXS = SY-TABIX.

            FILIALENL-BUKRS    = ZENTRALENL-BUKRS.
            FILIALENL-KONTO    = ZENTRALENL-FILIALE.
            FILIALENL-ZENTRALE = ZENTRALENL-KONTO.
            FILIALENL-XDEZV    = ZENTRALENL-XDEZV.
            READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(25).
            IF SY-SUBRC = 0.
              MOVE 'F' TO FILIALENL-BEARB.
              MODIFY FILIALENL INDEX SY-TABIX.
            ENDIF.

            SY-TABIX = INDEXS.

            MOVE ZENTRALENL-KONTO   TO NOZENT.
            MOVE ZENTRALENL-BUKRS   TO MBUKRS.
            MOVE ZENTRALENL-FILIALE TO MFILIA.
            PERFORM MESSAGE_NO_ZENTRALE.
          ELSE.

            MOVE ZENTRALENL-BUKRS   TO SAVE2_BUKRS.
            MOVE ZENTRALENL-KONTO   TO SAVE3_ZENTRAL.
            MOVE ZENTRALENL-FILIALE TO SAVE5_FILIALE.
            SAVE_LIFNR = LFA1-LIFNR.
*            SAVE_LIFNR = GT_LFA1-LIFNR.
*            MOVE-CORRESPONDING GT_LFA1 TO LFA1.
            SAVE4_FILIALE = ZENTRALENL-FILIALE.

*-------Zusätzliche Buchungskreisabgrenzung in Abhängigkeit davon,------
*-------ob "normale" Lieferanten und Cpd-Lieferanten oder Znetralen und
*-------Filialen gewünscht wurden---------------------------------------
*         PERFORM FILL_BUKRSSEL.

*-------Selektion  LFB1-------------------------------------------------
            IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
              READ TABLE GT_LFB1_KBUKR WITH KEY
                                      LIFNR = SAVE_LIFNR
                                      BUKRS = GT_LFB1_KBUKR
                                              BINARY SEARCH.
              MOVE-CORRESPONDING GT_LFB1_KBUKR TO LFB1.

*              LOOP AT GT_LFB1
*                WHERE   LIFNR   =  SAVE_LIFNR
*                  AND   BUKRS   IN KD_BUKRS.
              SELECT * FROM LFB1
                WHERE LIFNR   =   SAVE_LIFNR
                AND   BUKRS   IN  KD_BUKRS.
                REFRESH HBSIK.
                CLEAR   HBSIK.
*                  SAVE_BUKRS = GT_LFB1-BUKRS.
                SAVE_BUKRS = LFB1-BUKRS.

                PERFORM MARK_ZENTRALEN.

                FLFILDZV = 'X'.
                PERFORM BELEGE_AND_CHECKS.

                CLEAR ZENTCHECK.
                CLEAR SAVE_BUKRS.
                CLEAR SAVE4_FILIALE.
                CLEAR FLFILDZV.

*-------Endselect  LFB1-------------------------------------------------
*              ENDLOOP.
              ENDSELECT.
            ELSE.
*              LOOP AT GT_LFB1
*                WHERE LIFNR   =  SAVE_LIFNR
*                  AND   BUKRS =  ZENTRALENL-BUKRS.
              SELECT * FROM LFB1
                WHERE LIFNR   =  SAVE_LIFNR
                AND   BUKRS   =  ZENTRALENL-BUKRS.
                REFRESH HBSIK.
                CLEAR   HBSIK.
                SAVE_BUKRS = LFB1-BUKRS.
*                  MOVE-CORRESPONDING GT_LFB1 TO LFB1.

                PERFORM MARK_ZENTRALEN.

                FLFILDZV = 'X'.
                PERFORM BELEGE_AND_CHECKS.

                CLEAR ZENTCHECK.
                CLEAR SAVE_BUKRS.
                CLEAR SAVE4_FILIALE.
                CLEAR FLFILDZV.

*-------Endselect  LFB1-------------------------------------------------
*              ENDLOOP.
              ENDSELECT.
            ENDIF.

*-------Rücksetzen auf Werte vor dem Nachlesen--------------------------
            CLEAR SAVE_LIFNR.
            ZENTRALENL-BUKRS   = SAVE2_BUKRS.
            ZENTRALENL-KONTO   = SAVE3_ZENTRAL.
            ZENTRALENL-FILIALE = SAVE5_FILIALE.
            READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
          ENDIF.
        ELSE.
          PERFORM MARK_ZENFIL13.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDLOOP.

  SORT ZENTRALENL.
  LOOP AT ZENTRALENL.

    IF  NOT ZENTRALENL-KONTO   IS INITIAL
    AND     ZENTRALENL-FILIALE IS INITIAL.
      SAVE2_ZENTRAL = ZENTRALENL-KONTO.
    ENDIF.

*-------Filialen bei denen die Zentrale bearbeitet wurde,---------------
*-------die Filialen weisen aber einen Nullsaldo auf--------------------
    IF  NOT ZENTRALENL-KONTO   IS INITIAL
    AND NOT ZENTRALENL-FILIALE IS INITIAL
    AND NOT ZENTRALENL-XDEZV   IS INITIAL
    AND     ZENTRALENL-BEARB   IS INITIAL
    AND     ZENTRALENL-KONTO   =  SAVE2_ZENTRAL.

      PERFORM FILIALE4.

      CLEAR NCHECKSO.

      INCLUDE F130KA1C.

      INCLUDE F130KB1C.

      IF NCHECKSO IS INITIAL.
        IF ZENTRALENL-FILIALE IN KD_LIFNR.
          CLEAR NULLSAZF.
          INDEXS = SY-TABIX.
          LOOP AT ZENTUFILL
            WHERE BUKRS    = ZENTRALENL-BUKRS
            AND   ZENTRALE = ZENTRALENL-KONTO
            AND   FILIALE  = ZENTRALENL-FILIALE.
          ENDLOOP.

          IF SY-SUBRC NE 0.
            NULLSAZF = 'X'.
          ENDIF.

          IF NOT NULLSAZF IS INITIAL.
            CLEAR FILUZENT.
            MOVE ZENTRALENL-BUKRS   TO FILUZENT-BUKRS.
            MOVE ZENTRALENL-KONTO   TO FILUZENT-ZENTRALE.
            MOVE ZENTRALENL-FILIALE TO FILUZENT-FILIALE.
            MOVE ZENTRALENL-FILIALE TO FILUZENT-FILKD.
            MOVE 'X'                TO FILUZENT-NULLSAL.
            COLLECT FILUZENT.
            SY-TABIX = INDEXS.
            PERFORM MARK_ZENFIL19.
          ELSE.
            SY-TABIX = INDEXS.
            PERFORM MARK_ZENFIL13.
          ENDIF.
        ELSE.
          PERFORM MARK_ZENFIL13.
        ENDIF.
      ELSE.
        PERFORM MARK_ZENFIL13.
      ENDIF.
    ENDIF.
  ENDLOOP.

*-------Nullsaldenfeststellung von Filialen falls nach Umsatz- ---------
*-------zeichen selektiert wurde----------------------------------------
  SORT FILIALENL.
  LOOP AT FILIALENL
    WHERE BUKRS  NE ' '
    AND   KONTO  NE ' '
    AND   BEARB  =  'X'.

    IF FILIALENL-NEGCHECK IS INITIAL.
      IF NOT FILIALENL-XDEZV    IS INITIAL
      OR   ( FILIALENL-XDEZV    IS INITIAL
      AND    FILIALENL-ZENTRALE IS INITIAL ).

        IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
          LOOP AT FILUZENT
            WHERE ZENTRALE = FILIALENL-ZENTRALE
            AND   FILIALE  = FILIALENL-KONTO
            AND   BUKRS    IN KD_BUKRS.
            EXIT.
          ENDLOOP.
        ELSE.
          LOOP AT FILUZENT
            WHERE BUKRS    = FILIALENL-BUKRS
            AND   ZENTRALE = FILIALENL-ZENTRALE
            AND   FILIALE  = FILIALENL-KONTO .
            EXIT.
          ENDLOOP.
        ENDIF.
        IF SY-SUBRC NE 0.
          PERFORM FILIALE6.

          CLEAR NCHECKSO.

          INCLUDE F130KA1C.

          INCLUDE F130KB1C.

          IF NCHECKSO IS INITIAL.
            IF FILIALENL-KONTO IN KD_LIFNR.
              CLEAR NULLSAZF.
              LOOP AT ZENTUFILL
                WHERE BUKRS    = FILIALENL-BUKRS
                AND   ZENTRALE = FILIALENL-ZENTRALE
                AND   FILIALE  = FILIALENL-KONTO.
              ENDLOOP.

              IF SY-SUBRC NE 0.
                NULLSAZF = 'X'.
              ENDIF.

              IF NOT NULLSAZF IS INITIAL.
                CLEAR FILUZENT.
                MOVE FILIALENL-BUKRS    TO FILUZENT-BUKRS.
                MOVE FILIALENL-KONTO    TO FILUZENT-FILIALE.
                IF NOT FILIALENL-ZENTRALE IS INITIAL.
                  MOVE 'X'                TO FILUZENT-DIREKT.
                ELSE.
                  MOVE FILIALENL-ZENTRALE TO FILUZENT-ZENTRALE.
                  MOVE FILIALENL-KONTO    TO FILUZENT-FILKD.
                ENDIF.
                MOVE 'X'                TO FILUZENT-NULLSAL.
                COLLECT FILUZENT.
                PERFORM MARK_ZENFIL17.
              ELSE.
                PERFORM MARK_ZENFIL18.
              ENDIF.
            ELSE.
              PERFORM MARK_ZENFIL18.
            ENDIF.
          ELSE.
            PERFORM MARK_ZENFIL18.
          ENDIF.
        ENDIF.
      ELSE.
*       MESSAGE E394 WITH FILIALENL-BUKRS filialenl-konto
*                         FILIALENL-ZENTRALE.
      ENDIF.
    ENDIF.
  ENDLOOP.

*-------Filialen abarbeiten---------------------------------------------
  SORT FILUZENT BY BUKRS FILIALE ZENTRALE DIREKT FILKD.
  CLEAR ENDE.

  DESCRIBE TABLE FILUZENT LINES FZLINES.
  IF FZLINES NE '000000'.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      PERFORM FILUZENTH_FILL_WITH_KBUKRS.
    ELSE.
      PERFORM FILUZENTH_FILL.
    ENDIF.
  ENDIF.
ENDFORM.                    "FILIALEN

*----------------------------------------------------------------------*
* FORM ZENTRALEN
*----------------------------------------------------------------------*
FORM ZENTRALEN.
  INDEXS = SY-TABIX.

* DESCRIBE TABLE ZENTUFIL LINES ZFLINES.
* IF ZFLINES NE '000000'.
  CLEAR RF130-NULLSALD.
  CLEAR SALDCHECK.
  CLEAR NULLSAZF.
*-------Zentrale mit selektierten zentral verwalteten Filialen,--------
*-------aber keinen direkten Buchungen auf die Zentrale-----------------
  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = ' '.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
      LOOP AT ZENTUFIL
        WHERE ZENTRALE = ZENTRALENL-KONTO
          AND FILIALE  = ' '
          AND BUKRS    IN KD_BUKRS.
        EXIT.
      ENDLOOP.
    ELSE.
      LOOP AT ZENTUFIL
        WHERE BUKRS    = ZENTRALENL-BUKRS
        AND   ZENTRALE = ZENTRALENL-KONTO
        AND   FILIALE  = ' '.
        EXIT.
      ENDLOOP.
    ENDIF.

    IF SY-SUBRC NE 0.
      CLEAR *LFA1.
      CLEAR *LFB1.

      CLEAR NCHECKSO.

      INCLUDE F130KA1C.

      INCLUDE F130KB1C.

      IF NCHECKSO IS INITIAL.
        CLEAR NULLSAZF.
        LOOP AT ZENTUFILL
          WHERE BUKRS    = ZENTRALENL-BUKRS
          AND   ZENTRALE = ZENTRALENL-KONTO
          AND   FILIALE  = ' '.
        ENDLOOP.

        IF SY-SUBRC NE 0.
          NULLSAZF = 'X'.
        ENDIF.

        IF NOT NULLSAZF IS INITIAL.
          CLEAR ZENTUFIL.
          MOVE ZENTRALENL-BUKRS TO ZENTUFIL-BUKRS.
          MOVE ZENTRALENL-KONTO TO ZENTUFIL-ZENTRALE.
          MOVE 'X'        TO ZENTUFIL-NULLSAL.
          APPEND ZENTUFIL.
          CLEAR NULLSAZF.
          PERFORM MARK_ZENFIL16.
        ELSE.
          PERFORM MARK_ZENFIL13.
        ENDIF.
      ELSE.
        PERFORM MARK_ZENFIL13.
      ENDIF.
    ENDIF.
  ENDIF.

*-------Filialen einer Zentrale mit zentraler Verarbeitung und ---------
*-------Nullsaldo abarbeiten--------------------------------------------
  IF LFB1-XDEZV IS INITIAL.
    ZENTRALENL-BUKRS   = LFB1-BUKRS.
    ZENTRALENL-KONTO   = LFA1-LIFNR.
    READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).
    INDEX2 = SY-TABIX.
    DO.
      READ TABLE ZENTRALENL INDEX INDEX2.
      IF  ZENTRALENL-BUKRS   = LFB1-BUKRS
      AND ZENTRALENL-KONTO   = LFB1-LIFNR
      AND ZENTRALENL-XDEZV   =  ' '
      AND SY-SUBRC           = 0.
        IF  ZENTRALENL-FILIALE NE ' '.
          LOOP AT ZENTUFIL
            WHERE BUKRS    = ZENTRALENL-BUKRS
            AND   ZENTRALE = ZENTRALENL-KONTO
            AND   FILIALE  = ZENTRALENL-FILIALE.
          ENDLOOP.
          IF SY-SUBRC NE 0.
            CLEAR NCHECKSO.

            INCLUDE F130KA1C.

            INCLUDE F130KB1C.

            IF NCHECKSO IS INITIAL.
              CLEAR NULLSAZF.
              LOOP AT ZENTUFILL
                WHERE BUKRS    = ZENTRALENL-BUKRS
                AND   ZENTRALE = ZENTRALENL-KONTO
                AND   FILIALE  = ZENTRALENL-FILIALE.
              ENDLOOP.

              IF SY-SUBRC NE 0.
                NULLSAZF = 'X'.
              ENDIF.

              IF NOT NULLSAZF IS INITIAL.
                CLEAR ZENTUFIL.
                MOVE ZENTRALENL-BUKRS     TO ZENTUFIL-BUKRS.
                MOVE ZENTRALENL-KONTO     TO ZENTUFIL-ZENTRALE.
                MOVE ZENTRALENL-FILIALE   TO ZENTUFIL-FILIALE.
                MOVE ZENTRALENL-FILIALE   TO ZENTUFIL-FILKD.
                MOVE 'X'                  TO ZENTUFIL-NULLSAL.
                APPEND ZENTUFIL.
                PERFORM MARK_ZENFIL16.
                CLEAR NULLSAZF.
              ELSE.
                PERFORM MARK_ZENFIL13.
              ENDIF.
            ELSE.
              PERFORM MARK_ZENFIL13.
            ENDIF.
          ENDIF.
        ENDIF.
        INDEX2 = INDEX2 + 1.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
  ENDIF.
*-------Zentralen weiterverarbeiten, je nach zentraler oder dezentraler-
*-------Verarbeitung----------------------------------------------------
  CLEAR ZENTUFIL.
  DESCRIBE TABLE ZENTUFIL LINES ZFLINES.
  IF ZFLINES NE '000000'.
    IF FLDIRKOR IS INITIAL.
      LOOP AT ZENTUFIL.
        PERFORM SAVE_BSIK_ZENTRALE.
        IF LFA1-XCPDK NE 'X'.
          SALDCHECK = SALDCHECK + ZENTUFIL-DMSHB.
        ENDIF.
      ENDLOOP.
      CLEAR KCHECKUZ.
      FLZENTRAL = 'X'.
    ELSE.
      FLZENTCH = 'X'.
      PERFORM CHECK_ZENTRALE.
      CLEAR FLZENTCH.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "ZENTRALEN

*----------------------------------------------------------------------*
* FORM SAVE_BSIK_ZENTRALE
* BSIK-Satz in interne Tabelle HBSIK ablegen für Zentralen
*----------------------------------------------------------------------*
FORM SAVE_BSIK_ZENTRALE.
  CLEAR  HBSIK.
  IF NOT ZENTUFIL-NULLSAL IS INITIAL.
    MOVE ZENTUFIL-NULLSAL          TO HBSIK-NULLSAL.
  ELSE.
    MOVE RF130-NULLSALD            TO HBSIK-NULLSAL.
  ENDIF.
  MOVE ZENTUFIL-FILIALE             TO HBSIK-FILKD.
  MOVE-CORRESPONDING  ZENTUFIL      TO HBSIK.
  APPEND HBSIK.
ENDFORM.                    "SAVE_BSIK_ZENTRALE

*----------------------------------------------------------------------*
* FORM BELEGE_AND_CHECKS
* Belegeeinlesen und Check's
*----------------------------------------------------------------------*
FORM BELEGE_AND_CHECKS.
  CLEAR RF130-NULLSALD.
  CLEAR FLZENTRAL.
  IF KONZVER IS INITIAL OR NOT P_XBUKR IS INITIAL.          "N784982
    CLEAR SALDCHECK.
  ENDIF.                                                    "N784982
  CLEAR FLDIRKOR.
  CLEAR KCHECKUZ.
  CLEAR POSCHECK.

*-------Konten ohne Bewegung--------------------------------------------
*-------Daten für Buchungskreis in interne Tabelle übertragen-----------
*   IF NOT KBEWEG IS INITIAL.
*     REFRESH KBWDT.
*     CLEAR   KBWDT.
*     CLEAR   REFE1.
*     CLEAR   REFE2.
*
*     CALL FUNCTION 'GET_CURRENT_YEAR'
*                            EXPORTING BUKRS = SAVE_BUKRS
*                                      DATE  = ABSTITAG
*                            IMPORTING CURRY = KBWDT-HIGH.
*
*     IF KBSIGN IS INITIAL.
*       KBSIGN = 'I'.
*     ENDIF.
*     MOVE KBEWEG       TO KBWDT-LOW.
*     MOVE 'BT'         TO KBWDT-OPTION.
*     MOVE KBSIGN       TO KBWDT-SIGN.
*
*     IF       KBWDT-LOW IS INITIAL AND     KBWDT-HIGH IS INITIAL.
*     ELSE.
*       APPEND KBWDT.
*     ENDIF.
*   ENDIF.

*-------Bearbeitung einer zentrale merken-------------------------------
  IF ZENTCHECK = 'X'.
    IF FLFILDZV IS INITIAL.
      PERFORM MARK_ZENFIL3.
    ENDIF.
  ENDIF.

*-------Selektion  BSIK und/oder BSAK-----------------------------------

*----------------------------------------------------------------------*
*  Es sind offene Posten zu einem bestimmten Stichtag gewünscht.
*----------------------------------------------------------------------*
  CLEAR BSIK.
  CLEAR BSEGA.
  CLEAR BSEGH.
  CLEAR FPOCHECK.

  SELECT * FROM BSIK WHERE BUKRS EQ SAVE_BUKRS
                     AND   LIFNR EQ SAVE_LIFNR
                     AND   BUDAT LE KD_STIDA.

    IF NOT XALWP IS INITIAL.
      IF SAVE_BUKRS NE HT001-BUKRS.
        READ TABLE HT001
          WITH KEY BUKRS = SAVE_BUKRS.
      ENDIF.
      ALW_WAERS = BSIK-WAERS.
      IF NOT ALW_WAERS IS INITIAL.
        PERFORM CURRENCY_GET_SUBSEQUENT
              USING
                 ABSTITAG
                 HT001-BUKRS
              CHANGING
                 ALW_WAERS.
        CHECK ALW_WAERS NE BSIK-WAERS.
      ENDIF.
    ENDIF.


    IF NOT FLFILDZV IS INITIAL.
      IF BSIK-FILKD = SAVE4_FILIALE.
*-------Checks und ggf. getrennte Belegzwischenablage-------------------
        PERFORM SAVE_BELEG.
        FPOCHECK = 'X'.
      ENDIF.
    ELSE.
*-------Checks und ggf. getrennte Belegzwischenablage-------------------
      PERFORM SAVE_BELEG.
    ENDIF.
  ENDSELECT.

  IF  ( SY-SUBRC   NE 0
  OR    POSCHECK   IS INITIAL )
  AND   ZENTCHECK  IS INITIAL.
    IF LFA1-XCPDK NE 'X'.
      RF130-NULLSALD = 'X'.
    ENDIF.
  ENDIF.

  IF  ( SY-SUBRC   NE 0
  OR    POSCHECK   IS INITIAL )
  AND   NOT ZENTCHECK  IS INITIAL.
    IF LFA1-XCPDK NE 'X'.
      RF130-NULLSALD = 'X'.
    ENDIF.
  ENDIF.

  IF    FPOCHECK   IS INITIAL
  AND   NOT ZENTCHECK  IS INITIAL
  AND   NOT FLFILDZV   IS INITIAL.
    IF LFA1-XCPDK NE 'X'.
      RF130-NULLSALD = 'X'.
    ENDIF.
  ENDIF.

  CLEAR BSIK.
  CLEAR BSEGA.
  CLEAR BSEGH.

  SELECT * FROM BSAK INTO BSIK
                     WHERE BUKRS EQ SAVE_BUKRS
                     AND   LIFNR EQ SAVE_LIFNR
                     AND   BUDAT LE KD_STIDA
                     AND   AUGDT GT KD_STIDA.

    IF NOT XALWP IS INITIAL.
      IF SAVE_BUKRS NE HT001-BUKRS.
        READ TABLE HT001
          WITH KEY BUKRS = SAVE_BUKRS.
      ENDIF.
      ALW_WAERS = BSIK-WAERS.
      IF NOT ALW_WAERS IS INITIAL.
        PERFORM CURRENCY_GET_SUBSEQUENT
              USING
                 ABSTITAG
                 HT001-BUKRS
              CHANGING
                 ALW_WAERS.
        CHECK ALW_WAERS NE BSIK-WAERS.
      ENDIF.
    ENDIF.

    IF NOT FLFILDZV IS INITIAL.
      IF BSIK-FILKD = SAVE4_FILIALE.
*-------Checks und ggf. getrennte Belegzwischenablage-------------------
        PERFORM SAVE_BELEG.
        FPOCHECK = 'X'.
      ENDIF.
    ELSE.
*-------Checks und ggf. getrennte Belegzwischenablage-------------------
      PERFORM SAVE_BELEG.
    ENDIF.

  ENDSELECT.

  CLEAR BSIK.
  CLEAR BSEGA.
  CLEAR BSEGH.

  IF ( SY-SUBRC   NE 0
  OR   POSCHECK   IS INITIAL )
  AND  ZENTCHECK  IS INITIAL.
*      AND  LFB1-LnRZE IS INITIAL.                "Keine Filiale
    IF LFA1-XCPDK NE 'X'.                    "Kein cpd-Konto
      IF RF130-NULLSALD = 'X'.
        IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL "N789024
           OR KONZVER IS INITIAL.                           "N789024
          SALDCHECK = '0'.
        ENDIF.                                              "N789024
        IF LFB1-LNRZE IS INITIAL.            "keine Filiale

*-------Check's LFa1 LFb1 ----------------------------------------------
          CLEAR NCHECKSO.

          INCLUDE F130KA1C.

          INCLUDE F130KB1C.

          IF NCHECKSO IS INITIAL.
            PERFORM SAVE_BSIK.
          ENDIF.
        ELSE.                                "dezv. Filiale
          CLEAR COUNTL.
          LOOP AT FILIALENL
            WHERE BUKRS = LFB1-BUKRS
            AND   KONTO = LFA1-LIFNR.
            COUNTL = COUNTL + 1.
            IF COUNTL = '1'.
              IF FILIALENL-XDEZV = 'X'.
                FLDIREKT = 'X'.

*-------Check's LFa1 LFb1 ----------------------------------------------
                CLEAR NCHECKSO.

                INCLUDE F130KA1C.

                INCLUDE F130KB1C.

                IF NCHECKSO IS INITIAL.
                  PERFORM MARK_FILIALE3.
                  PERFORM SAVE_FILUZENT.
                ELSE.
                  PERFORM MARK_FILIALE4.
                ENDIF.
                CLEAR FLDIREKT.
              ENDIF.
            ENDIF.
          ENDLOOP.
*              if zentfil = 'X'.                    "<<<<<<<<<<
          IF SY-SUBRC NE 0.
            IF NOT G_SCMA IS INITIAL.
              PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '378' LFA1-LIFNR
                                           LFB1-BUKRS ' ' ' '.
            ENDIF.
            MESSAGE E378 WITH LFA1-LIFNR LFB1-BUKRS.
          ENDIF.
*              endif.                               "<<<<<<<<<<
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

  IF ( SY-SUBRC  NE 0
  OR   POSCHECK  IS INITIAL )
  AND  NOT ZENTCHECK IS INITIAL               "Zentralen
  AND      FLFILDZV  IS INITIAL .
    IF LFA1-XCPDK NE 'X'.
      IF RF130-NULLSALD = 'X'.
        SALDCHECK = '0'.

*-------Check's LFa1 LFb1 ----------------------------------------------
        CLEAR NCHECKSO.

        INCLUDE F130KA1C.

        INCLUDE F130KB1C.

        IF NCHECKSO IS INITIAL.
          IF SY-SUBRC = 0.
            CLEAR BSIK-FILKD.
            CLEAR *LFA1.
            CLEAR *LFB1.
          ENDIF.

          PERFORM MARK_ZENFIL11.
          PERFORM SAVE_ZENTUFIL.
        ELSE.
          PERFORM MARK_ZENFIL6.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

  IF ( SY-SUBRC  NE 0
  OR   POSCHECK  IS INITIAL
  OR   FPOCHECK  IS INITIAL )
  AND  NOT ZENTCHECK IS INITIAL
  AND  NOT FLFILDZV  IS INITIAL .             "dez.verarb. Filiale
    IF LFA1-XCPDK NE 'X'.
      IF RF130-NULLSALD = 'X'.
        SALDCHECK = '0'.
        IF BSIK-FILKD NE SAVE4_FILIALE.
          BSIK-FILKD = SAVE4_FILIALE.
        ENDIF.

        PERFORM FILIALE.

*-------Check's LFa1 LFb1 ----------------------------------------------
        CLEAR NCHECKSO.

        INCLUDE F130KA1C.

        INCLUDE F130KB1C.

        IF NCHECKSO IS INITIAL.
          IF BSIK-FILKD IN KD_LIFNR.
            PERFORM MARK_ZENFIL15.
            PERFORM SAVE_FILUZENT.
          ELSE.
            PERFORM MARK_ZENFIL5.
          ENDIF.
        ELSE.
          PERFORM MARK_ZENFIL5.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "BELEGE_AND_CHECKS

*----------------------------------------------------------------------*
* FORM LIST_ZENTRALEN
* Liste der möglichen Zentralen und Filialen erzeugen
*----------------------------------------------------------------------*
FORM LIST_ZENTRALEN.
  RFDT-SRTFD(4)   = 'F130'.
  RFDT-SRTFD+4(1) = 'K'.
  RFDT-SRTFD+5(8) = KD_STIDA.
  RFDT-SRTFD+13(1) = KONZVER.
  RFDT-SRTFD+14(1) = P_XBUKR.
  RFDT-SRTFD+15(1) = ABWZENT.

  IMPORT  ZENTRALENL FROM DATABASE RFDT(SB) ID RFDT-SRTFD.

  DESCRIBE TABLE ZENTRALENL LINES LILINES.

  IF LILINES NE 0.
    LOOP AT ZENTRALENL
      WHERE NO NE SPACE.
      DELETE ZENTRALENL.
    ENDLOOP.
  ELSE.

    IF NOT KONZVER IS INITIAL.
      CLEAR KD_BUKRS. REFRESH KD_BUKRS.
      IF P_XBUKR IS INITIAL.
        LOOP AT GT_KBUKR.
          MOVE-CORRESPONDING GT_KBUKR TO KD_BUKRS.
          APPEND KD_BUKRS.
        ENDLOOP.
      ELSE.
        LOOP AT GT_BBUKR.
          MOVE-CORRESPONDING GT_BBUKR TO KD_BUKRS.
          APPEND KD_BUKRS.
        ENDLOOP.
      ENDIF.
    ENDIF.
*-------Zentralen und Filialen pro gewünschtem Buchungskreis festellen
    SELECT * FROM LFB1 WHERE BUKRS IN KD_BUKRS
                       AND   LNRZE NE SPACE.            "#EC CI_NOFIRST

      MOVE LFB1-BUKRS TO ZENTRALENL-BUKRS.
      MOVE LFB1-LIFNR TO ZENTRALENL-FILIALE.
      MOVE LFB1-LNRZE TO ZENTRALENL-KONTO.
      COLLECT ZENTRALENL.
    ENDSELECT.

    IF NOT ABWZENT IS INITIAL.
      IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
        CLEAR KD_BUKRS. REFRESH KD_BUKRS.
        LOOP AT GT_BBUKR.
          MOVE-CORRESPONDING GT_BBUKR TO KD_BUKRS.
          APPEND KD_BUKRS.
        ENDLOOP.
      ENDIF.
      SELECT * FROM BSIK WHERE BUKRS IN KD_BUKRS
                         AND   BUDAT LE KD_STIDA
                         AND   FILKD NE SPACE.

        MOVE BSIK-BUKRS TO ZENTRALENL-BUKRS.
        MOVE BSIK-FILKD TO ZENTRALENL-FILIALE.
        MOVE BSIK-LIFNR TO ZENTRALENL-KONTO.
        COLLECT ZENTRALENL.
      ENDSELECT.

      SELECT * FROM BSAK WHERE BUKRS IN KD_BUKRS
                         AND   BUDAT LE KD_STIDA
                         AND   AUGDT GT KD_STIDA
                         AND   FILKD NE SPACE.

        MOVE BSAK-BUKRS TO ZENTRALENL-BUKRS.
        MOVE BSAK-FILKD TO ZENTRALENL-FILIALE.
        MOVE BSAK-LIFNR TO ZENTRALENL-KONTO.
        COLLECT ZENTRALENL.
      ENDSELECT.
    ENDIF.

    SORT ZENTRALENL.

    IF NOT ZENTFIL IS INITIAL.
      LOOP AT ZENTRALENL.
        SELECT SINGLE * FROM LFB1
          WHERE BUKRS = ZENTRALENL-BUKRS
          AND   LIFNR = ZENTRALENL-KONTO.
        IF SY-SUBRC = 0.
          MOVE LFB1-XDEZV TO ZENTRALENL-XDEZV.
          MODIFY ZENTRALENL.
        ELSE.
          MOVE ZENTRALENL-KONTO TO NOZENT.
          MOVE ZENTRALENL-BUKRS TO MBUKRS.
          MOVE ZENTRALENL-FILIALE TO MFILIA.
          PERFORM MESSAGE2_NO_ZENTRALE.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.

  IF NOT ZENTFIL IS INITIAL.
*------- nicht selectierte Zentralen mit zentraler Verarbeitung--------
*------- und nicht selectierte Filialen mit dezentraler Verarbeitung---
*------- aussondern----------------------------------------------------
    LOOP AT ZENTRALENL.
      IF      ZENTRALENL-KONTO IN KD_LIFNR.
      ELSE.
        IF    ZENTRALENL-XDEZV IS INITIAL.
          IF ZENTRALENL-NEGCHECK IS INITIAL.
            ZENTRALENL-NEGCHECK = 'X'.
            MODIFY ZENTRALENL.
          ENDIF.
        ELSE.
          IF      ZENTRALENL-FILIALE IN KD_LIFNR
          AND     ZENTRALENL-FILIALE IN SOZENFIL.
          ELSE.
            IF ZENTRALENL-NEGCHECK IS INITIAL.
              ZENTRALENL-NEGCHECK = 'X'.
              MODIFY ZENTRALENL.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.

  SORT ZENTRALENL.

ENDFORM.                    "LIST_ZENTRALEN

*----------------------------------------------------------------------*
* FORM LIST_FILIALEN
* Liste der möglichen Filialen  und Zentralen erzeugen
*----------------------------------------------------------------------*
FORM LIST_FILIALEN.
  LOOP AT ZENTRALENL.
    MOVE ZENTRALENL-BUKRS    TO FILIALENL-BUKRS.
    MOVE ZENTRALENL-KONTO    TO FILIALENL-ZENTRALE.
    MOVE ZENTRALENL-FILIALE  TO FILIALENL-KONTO.
    MOVE ZENTRALENL-XDEZV    TO FILIALENL-XDEZV.
    MOVE ZENTRALENL-NEGCHECK TO FILIALENL-NEGCHECK.
    COLLECT FILIALENL.
  ENDLOOP.

  SORT FILIALENL.

ENDFORM.                    "LIST_FILIALEN

*----------------------------------------------------------------------*
* FORM LIST_ZENTUFIL
* Liste der möglichen Filialen und Zentralen zusammenführen
*----------------------------------------------------------------------*
*ORM LIST_ZENTUFIL.
* LOOP AT ZENTRALENL.
*   LOOP AT ZENTUFILL
*     WHERE BUKRS    = ZENTRALENL-BUKRS
*     AND   LIFNR    = zentralenl-konto.
*   ENDLOOP.
*
*   IF SY-SUBRC NE 0.
*     MOVE ZENTRALENL-BUKRS   TO ZENTUFILL-BUKRS.
*     MOVE zentralenl-konto   TO ZENTUFILL-LIFNR.
*     COLLECT ZENTUFILL.
*   ENDIF.
* ENDLOOP.
* LOOP AT FILIALENL.
*   LOOP AT ZENTUFILL
*     WHERE BUKRS    = FILIALENL-BUKRS
*     AND   LIFNR    = filialenl-konto.
*   ENDLOOP.
*
*   IF SY-SUBRC NE 0.
*     MOVE FILIALENL-BUKRS   TO ZENTUFILL-BUKRS.
*     MOVE filialenl-konto   TO ZENTUFILL-LIFNR.
*     COLLECT ZENTUFILL.
*   ENDIF.
* ENDLOOP.
*
* SORT ZENTUFILL.
*
**IF NOT ZENTFIL IS INITIAL.
**  LOOP AT ZENTUFILL.
**    CLEAR SOZENFIL.
**    MOVE ZENTUFILL-LIFNR TO SOZENFIL-LOW.
**    MOVE 'EQ'            TO SOZENFIL-OPTION.
**    MOVE 'I'             TO SOZENFIL-SIGN.
**    COLLECT SOZENFIL.
**  ENDLOOP.
**ENDIF.
*NDFORM.

*----------------------------------------------------------------------*
* FORM FILL_BUKRSSEL
* Interne Tabelle BUKRSSEl füllen, sodaß nur aus "normalen" KREDitoren
* und CPD-Lieferanten oder Zentralen und Filialen selectiert
* werden kann
*----------------------------------------------------------------------*
FORM FILL_BUKRSSEL.
* REFRESH BUKRSSEL.
* CLEAR   BUKRSSEL.
*
* LOOP AT ZENTUFILL
*   WHERE LIFNR = LFA1-LIFNR.
*   IF ZENTFIL = 'X'.
*     BUKRSSEL-LOW    = ZENTUFILL-BUKRS.
*     BUKRSSEL-HIGH   = '    '.
*     BUKRSSEL-OPTION = 'EQ'.
*     BUKRSSEL-SIGN   = 'I'.
*     APPEND BUKRSSEL.
*   ELSE.
*     BUKRSSEL-LOW    = ZENTUFILL-BUKRS.
*     BUKRSSEL-HIGH   = '    '.
*     BUKRSSEL-OPTION = 'EQ'.
*     BUKRSSEL-SIGN   = 'E'.
*     APPEND BUKRSSEL.
*   ENDIF.
* ENDLOOP.
*
* IF SY-SUBRC NE 0.
*   IF ZENTFIL = 'X'.
*     BUKRSSEL-LOW    = '0000'.
*     BUKRSSEL-HIGH   = 'ZZZZ'.
*     BUKRSSEL-OPTION = 'BT'.
*     BUKRSSEL-SIGN   = 'E'.
*     APPEND BUKRSSEL.
*   ELSE.
*     BUKRSSEL-LOW    = '0000'.
*     BUKRSSEL-HIGH   = 'ZZZZ'.
*     BUKRSSEL-OPTION = 'BT'.
*     BUKRSSEL-SIGN   = 'I'.
*     APPEND BUKRSSEL.
*   ENDIF.
* ENDIF.
ENDFORM.                    "FILL_BUKRSSEL

*----------------------------------------------------------------------*
* FORM EINGABE_VOR_SOS
* Eingabeprüfung und -verarbeitung vor Start-of-Selection
*----------------------------------------------------------------------*
FORM EINGABE_VOR_SOS.

  IF SY-BATCH IS INITIAL.
    IF SSCRFIELDS-UCOMM EQ 'PRIN'.    "no difference between starting
      SSCRFIELDS-UCOMM = 'ONLI'.     "with F8 or F13
      PRINT = 'X'.
    ENDIF.
  ELSE.
    PRINT = 'X'.
  ENDIF.

  LOOP AT KD_LIFNR.
    PERFORM ALPHAFORMAT(SAPFS000)
      USING KD_LIFNR-LOW KD_LIFNR-LOW.
    PERFORM ALPHAFORMAT(SAPFS000)
      USING KD_LIFNR-HIGH KD_LIFNR-HIGH.
    MODIFY KD_LIFNR.
  ENDLOOP.

  CLEAR SY-SUBRC.
  CALL FUNCTION 'BUKRS_AUTHORITY_CHECK'
    EXPORTING
      XDATABASE = 'K'
    TABLES
      XBUKREIS  = KD_BUKRS.
  CALL FUNCTION 'BUKRS_AUTHORITY_CHECK'
    EXPORTING
      XDATABASE = 'B'
    TABLES
      XBUKREIS  = KD_BUKRS.

*-------Selection für das Abstimmumngsstimmungsstichtag-----------------
*-------in Feld    der logischen Datenbank übertragen-------------------

  IF SY-BATCH IS INITIAL.
    IF SSCRFIELDS-UCOMM = 'PRIN'
    OR SSCRFIELDS-UCOMM = 'ONLI'.
      IF ABSTITAG IS INITIAL.
        SET CURSOR FIELD 'ABSTITAG'.
        MESSAGE E380.
      ENDIF.

      IF AUSTDAT IS INITIAL.
        SET CURSOR FIELD 'AUSTDAT'.
        MESSAGE E427.
      ENDIF.

      IF BESTVER = ' '
      OR BESTVER = '1'
      OR BESTVER = '2'.
      ELSE.
        SET CURSOR FIELD 'BESTVER'.
        MESSAGE E476.
      ENDIF.

      IF  NORMKRE  IS INITIAL
      AND ZENTFIL  IS INITIAL
      AND CPDKONTO IS INITIAL.
        SET CURSOR FIELD 'NORMKRE'.
        MESSAGE E426.
      ENDIF.

      IF  NORMKRE  IS INITIAL
      AND ZENTFIL  IS INITIAL
      AND NOT ABWZENT IS INITIAL.
        SET CURSOR FIELD 'ABWZENT'.
        MESSAGE W845.
      ENDIF.

      IF KBEWES = ' '
      OR KBEWES = '1'
      OR KBEWES = '2'.
      ELSE.
        SET CURSOR FIELD 'KBEWES'.
        MESSAGE E521.
      ENDIF.

      IF  KBEWES IS INITIAL
      AND NOT KBEWEG IS INITIAL.
        SET CURSOR FIELD 'KBEWES'.
        MESSAGE E520.
      ENDIF.

      IF  KBEWEG IS INITIAL
      AND NOT KBEWES IS INITIAL.
        SET CURSOR FIELD 'KBEWEG'.
        MESSAGE E520.
      ENDIF.

      IF  NOT ANZAHL IS INITIAL
      AND NOT ZUFAUS IS INITIAL.
        SET CURSOR FIELD 'ANZAHL'.
        MESSAGE E409.
      ENDIF.

      IF DDEST1 IS INITIAL.
        SET CURSOR FIELD 'DDEST1'.
        MESSAGE E437.
      ELSE.
        SELECT SINGLE * FROM TSP03
          WHERE PADEST EQ DDEST1.
        IF SY-SUBRC NE 0.
          SET CURSOR FIELD 'DDEST1'.
          MESSAGE E441 WITH DDEST1.
        ENDIF.
      ENDIF.

      IF DDEST2 IS INITIAL.
        SET CURSOR FIELD 'DDEST2'.
        MESSAGE E438.
      ELSE.
        SELECT SINGLE * FROM TSP03
          WHERE PADEST EQ DDEST2.
        IF SY-SUBRC NE 0.
          SET CURSOR FIELD 'DDEST2'.
          MESSAGE E441 WITH DDEST2.
        ENDIF.
      ENDIF.

      IF DDEST4 IS INITIAL.
        SET CURSOR FIELD 'DDEST4'.
        MESSAGE E440.
      ELSE.
        SELECT SINGLE * FROM TSP03
          WHERE PADEST EQ DDEST4.
        IF SY-SUBRC NE 0.
          SET CURSOR FIELD 'DDEST4'.
          MESSAGE E441 WITH DDEST4.
        ENDIF.
      ENDIF.

      IF DDEST3 IS INITIAL.
        SET CURSOR FIELD 'DDEST3'.
        MESSAGE W439.
      ELSE.
        SELECT SINGLE * FROM TSP03
          WHERE PADEST EQ DDEST3.
        IF SY-SUBRC NE 0.
          SET CURSOR FIELD 'DDEST3'.
          MESSAGE E441 WITH DDEST3.
        ENDIF.
      ENDIF.

      IF DDEST5 IS INITIAL.
*       SET CURSOR FIELD 'DDEST5'.
*       MESSAGE W522.
      ELSE.
        SELECT SINGLE * FROM TSP03
          WHERE PADEST EQ DDEST5.
        IF SY-SUBRC NE 0.
          SET CURSOR FIELD 'DDEST5'.
          MESSAGE E441 WITH DDEST5.
        ENDIF.
      ENDIF.
    ENDIF.
  ELSE.
    IF ABSTITAG IS INITIAL.
      MESSAGE E380.
    ENDIF.

    IF AUSTDAT IS INITIAL.
      MESSAGE E427.
    ENDIF.

    IF BESTVER = ' '
    OR BESTVER = '1'
    OR BESTVER = '2'.
    ELSE.
      MESSAGE E476.
    ENDIF.

    IF  NORMKRE  IS INITIAL
    AND ZENTFIL  IS INITIAL
    AND CPDKONTO IS INITIAL.
      MESSAGE E426.
    ENDIF.

    IF  NORMKRE  IS INITIAL
    AND ZENTFIL  IS INITIAL
    AND NOT ABWZENT IS INITIAL.
      MESSAGE W845.
    ENDIF.

    IF KBEWES = ' '
    OR KBEWES = '1'
    OR KBEWES = '2'.
    ELSE.
      MESSAGE E521.
    ENDIF.

    IF  KBEWES IS INITIAL
    AND NOT KBEWEG IS INITIAL.
      MESSAGE E520.
    ENDIF.

    IF  KBEWEG IS INITIAL
    AND NOT KBEWES IS INITIAL.
      MESSAGE E520.
    ENDIF.

    IF  NOT ANZAHL IS INITIAL
    AND NOT ZUFAUS IS INITIAL.
      MESSAGE E409.
    ENDIF.

    IF DDEST1 IS INITIAL.
      MESSAGE E437.
    ELSE.
      SELECT SINGLE * FROM TSP03
        WHERE PADEST EQ DDEST1.
      IF SY-SUBRC NE 0.
        MESSAGE E441 WITH DDEST1.
      ENDIF.
    ENDIF.

    IF DDEST2 IS INITIAL.
      MESSAGE E438.
    ELSE.
      SELECT SINGLE * FROM TSP03
        WHERE PADEST EQ DDEST2.
      IF SY-SUBRC NE 0.
        MESSAGE E441 WITH DDEST2.
      ENDIF.
    ENDIF.

    IF DDEST4 IS INITIAL.
      MESSAGE E440.
    ELSE.
      SELECT SINGLE * FROM TSP03
        WHERE PADEST EQ DDEST4.
      IF SY-SUBRC NE 0.
        MESSAGE E441 WITH DDEST4.
      ENDIF.
    ENDIF.

    IF DDEST3 IS INITIAL.
      MESSAGE W439.
    ELSE.
      SELECT SINGLE * FROM TSP03
        WHERE PADEST EQ DDEST3.
      IF SY-SUBRC NE 0.
        MESSAGE E441 WITH DDEST3.
      ENDIF.
    ENDIF.

    IF DDEST5 IS INITIAL.
*     MESSAGE W522.
    ELSE.
      SELECT SINGLE * FROM TSP03
        WHERE PADEST EQ DDEST5.
      IF SY-SUBRC NE 0.
        MESSAGE E441 WITH DDEST5.
      ENDIF.
    ENDIF.
  ENDIF.

*-------Eingabeprüfung auf zulässige Werte des Formsatzes---------------
  IF NOT FORMSATZ IS INITIAL.
    IF FORMSATZ = 'LI'
    OR FORMSATZ = 'RE'
    OR FORMSATZ = 'ER'.
      MESSAGE E381 WITH FORMSATZ.
    ENDIF.
  ENDIF.

*-------Eingabeprüfung auf zulässige Werte der Sortierreihenfolgen -----
  IF SORTVK IS INITIAL.
    IF SY-BATCH IS INITIAL.
      SET CURSOR FIELD 'SORTVK'.
    ENDIF.
    MESSAGE E830.
  ELSE.
    SELECT SINGLE * FROM T021M
      WHERE PROGN = 'RFKORD*'
      AND   ANWND = 'KORK'
      AND   SRVAR = SORTVK.
    IF SY-SUBRC NE 0.
      IF SY-BATCH IS INITIAL.
        SET CURSOR FIELD 'SORTVK'.
      ENDIF.
      MESSAGE E832 WITH SORTVK.
    ENDIF.
  ENDIF.

  IF SORTVP IS INITIAL.
    IF SY-BATCH IS INITIAL.
      SET CURSOR FIELD 'SORTVP'.
    ENDIF.
    MESSAGE E831.
  ELSE.
    SELECT SINGLE * FROM T021M
      WHERE PROGN = 'RFKORD*'
      AND   ANWND = 'KORP'
      AND   SRVAR = SORTVP.
    IF SY-SUBRC NE 0.
      IF SY-BATCH IS INITIAL.
        SET CURSOR FIELD 'SORTVP'.
      ENDIF.
      MESSAGE E833 WITH SORTVP.
    ENDIF.
  ENDIF.

*-------Zentrale/Filiale-----------------------------------------------
* IF NOT ZENTFIL IS INITIAL.
*   IF CPDKONTO NE '1'.
**    Message
*   ENDIF.
* ENDIF.

*-------Eingabeprüfung für Abmahnungen ---------------------------------
  IF NOT UAUSTDAT IS INITIAL
  OR NOT URUECKDA IS INITIAL.
    IF BESTVER = '1'.
      MESSAGE E382.
    ENDIF.
  ENDIF.

*-------Eingabeprüfung auf zulässige Werte des Geschäftsjahres und------
*-------falls Konten ohne Bewegung nicht gewünscht----------------------
  IF NOT KBEWEG IS INITIAL.
    SELECT * FROM T001
      WHERE BUKRS IN KD_BUKRS.

      CALL FUNCTION 'GET_CURRENT_YEAR'
        EXPORTING
          BUKRS = T001-BUKRS
          DATE  = ABSTITAG
        IMPORTING
          CURRY = AKTGJAHR.

      IF KBEWEG GT AKTGJAHR.
        MESSAGE E383 WITH T001-BUKRS KBEWEG AKTGJAHR.
      ENDIF.
    ENDSELECT.

*-------Eingabeprüfung auf zulässige Werte des SIGN---------------------
    IF KBSIGN = 'I'
    OR KBSIGN = ' '.
    ELSE.
      MESSAGE E384.
    ENDIF.
    IF KBSIGN IS INITIAL.
      KBSIGN = 'I'.
    ENDIF.
  ELSE.

*-------Eingabeprüfung auf zulässige Werte des SIGN---------------------
  ENDIF.

  CLEAR   UMOUGJ.
  REFRESH UMOUGJ.
  READ TABLE UMSPER INDEX '1'.
  IF SY-SUBRC = 0.
    UMOUGJ = UMSPER.
    APPEND UMOUGJ.
  ENDIF.

*-------Eingabeprüfung Teilauswahl--------------------------------------
  IF NOT ANZAHL IS INITIAL.
    IF ANZAHL LE '1'.
      SET CURSOR FIELD 'ANZAHL'.
      MESSAGE E436.
    ENDIF.
  ENDIF.

*-------Analyse der Eingaben die die Salden und den Umsatz betreffen,---
*-------um Art und Anzahl der Selectionen zu bestimmen------------------
  DESCRIBE TABLE UMSATZ   LINES ULINES.       " umsatz
  DESCRIBE TABLE UMOUGJ   LINES UGLINES.       "gjahr umsatz

ENDFORM.                    "EINGABE_VOR_SOS

*----------------------------------------------------------------------*
* FORM EINGABE_NACH_SOS
* Eingabeprüfung und -verarbeitung nach Start-of-Selection
*----------------------------------------------------------------------*
FORM EINGABE_NACH_SOS.

*-------Festellen ob Saldencheck gewünscht------------------------------
*-------wichtig für Behandlung CPD-Belege-------------------------------
  DESCRIBE TABLE GSALDOD  LINES GSLINES.

*-------Festellen ob Abgrenzung UMSKZ gewünscht-------------------------
*-------wichtig für Behandlung CPD-Belege-------------------------------
  DESCRIBE TABLE KD_UMSKZ LINES UKLINES.

*-------Festellen ob cpdkonten gewünscht--------------------------------
*-------wichtig für Behandlung CPD-Belege-------------------------------
* IF CPDKONTO = 'X'.
*-------Feststellen ob Selektion nach Umsatz----------------------------
  IF ULINES GT '000000'.
*-------Einlesen der umsatzwirksamen Buchungsschlüssel------------------
    SELECT * FROM TBSL
                 WHERE XUMSW = 'X'.
      MOVE TBSL-BSCHL TO UMSATZW-BSCHL.
      APPEND UMSATZW.
    ENDSELECT.
  ENDIF.
* ENDIF.

*-------Text für Druck hinterlegen und überprüfen ob Text --------------
*-------nicht zu lang ist ----------------------------------------------
  CASE BESTVER.
    WHEN ' '.
      RF130-BZSBVERF = TEXT-200.
      LAENGEP1       = TEXT-200.
    WHEN '1'.
      RF130-BZSBVERF = TEXT-201.
      LAENGEP1       = TEXT-201.
    WHEN '2'.
      RF130-BZSBVERF = TEXT-202.
      LAENGEP1       = TEXT-202.
  ENDCASE.

  LAENGEP2 = RF130-BZSBVERF.
  IF LAENGEP1 NE LAENGEP2.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '389' LAENGEP1
                                   'SAPF130K' SY-LANGU ' '.
    ENDIF.
    MESSAGE E389 WITH LAENGEP1 'SAPF130K' SY-LANGU.
  ENDIF.

*-------Sortierung ermitteln--------------------------------------------
  SAVE_SORTVK  = SORTVK.
  SAVE_SORTVP  = SORTVP.
  CLEAR HLP_T021M_K.
  CLEAR HLP_T021M_P.
  IF NOT SAVE_SORTVK  IS INITIAL.
    PERFORM SORT_FELDER USING 'K' 'K'.
  ENDIF.
  IF NOT SAVE_SORTVP  IS INITIAL.
    PERFORM SORT_FELDER USING 'P' '1'.
    IF HLP_T021M_P-FELD1 = 'UMSKZ'.
      HPUMSK = '1'.
      XUMSKZ = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD2 = 'UMSKZ'.
      HPUMSK = '2'.
      XUMSKZ = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD3 = 'UMSKZ'.
      HPUMSK = '3'.
      XUMSKZ = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD4 = 'UMSKZ'.
      HPUMSK = '4'.
      XUMSKZ = 'X'.
    ENDIF.






    IF HLP_T021M_P-FELD5 = 'UMSKZ'.
      HPUMSK = '5'.
      XUMSKZ = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD1 = 'BUKRS'.
      G_HPBUKR = '1'.
      G_XBUKR  = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD2 = 'BUKRS'.
      G_HPBUKR = '2'.
      G_XBUKR  = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD3 = 'BUKRS'.
      G_HPBUKR = '3'.
      G_XBUKR  = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD4 = 'BUKRS'.
      G_HPBUKR = '4'.
      G_XBUKR  = 'X'.
    ENDIF.
    IF HLP_T021M_P-FELD5 = 'BUKRS'.
      G_HPBUKR = '5'.
      G_XBUKR  = 'X'.
    ENDIF.
  ENDIF.
*-------Zuweisung der Sort- bzw. Headerfelder, in denen die beim Loop---
*-------(bei der Ausgabe) für die AT NEW und AT END Verarbeitung--------
*-------benötigten Daten  stehen. Die Sortposition kann je nach---------
*-------Sortierung unterschiedlich sein. (Bsp. LFB1-BUKRS, HBSIKH-UMSKZ)
  ASSIGN SORTS1        TO <S1>.      "Buchungskreis
  ASSIGN SORTS7        TO <S2>.      "Lieferant
  ASSIGN SORTS8        TO <S4>.      "CPD-Lieferant
  IF SORTVPZF IS INITIAL.
    ASSIGN SORTD1        TO <S3>.      "Dummyzuweisung damit AT NEW
    "<S3> (FILIALE) nicht pro-
    "zessiert wird
  ELSE.
    ASSIGN SORTP1        TO <S3>.
  ENDIF.
  IF XUMSKZ IS INITIAL.
    ASSIGN DUMMY         TO <S5>.
  ELSE.                                 "Umsatzkennzeichen
    CASE HPUMSK.
      WHEN '1'.
        ASSIGN SORTP2        TO <S5>.
      WHEN '2'.
        ASSIGN SORTP3        TO <S5>.
      WHEN '3'.
        ASSIGN SORTP4        TO <S5>.
      WHEN '4'.
        ASSIGN SORTP5        TO <S5>.
      WHEN '5'.
        ASSIGN SORTP6        TO <S5>.
    ENDCASE.
  ENDIF.
* Sortierung nach BelegsBukrs nur bei Konzernversion o. Einzelanforderg.
  IF G_XBUKR IS INITIAL
     OR KONZVER IS INITIAL
     OR ( NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL ).
    ASSIGN DUMMY         TO <S51>.
  ELSE.                                 "Belegsbuchungskreis
    CASE G_HPBUKR.
      WHEN '1'.
        ASSIGN SORTP2        TO <S51>.
      WHEN '2'.
        ASSIGN SORTP3        TO <S51>.
      WHEN '3'.
        ASSIGN SORTP4        TO <S51>.
      WHEN '4'.
        ASSIGN SORTP5        TO <S51>.
      WHEN '5'.
        ASSIGN SORTP6        TO <S51>.
    ENDCASE.
  ENDIF.

*-------Felder für Druck füllen ----------------------------------------
  RF130-ABSTIDAT = ABSTITAG.
  RF130-AUSSTDAT = AUSTDAT.
  RF130-UAUSTDAT = UAUSTDAT.
  RF130-RUECKDAT = RUECKDAT.
  RF130-URUECKDA = URUECKDA.
  RF130-LAUFI    = LAUFTXT.
  RF130-REPID    = 'SAPF130K'.

*-------Savefeld füllen-------------------------------------------------
  MOVE ABSTITAG TO KD_STIDA.

*-------Stichtag füllen falls initial-----------------------------------
  IF STIDS IS INITIAL.
    STIDS = '99991231'.
  ENDIF.
ENDFORM.                    "EINGABE_NACH_SOS

*----------------------------------------------------------------------*
* FORM CHECK_NORMAL_KUNDE
* Check's für "normale" Lieferanten und Zentralen, bei denen alle
* Filialen zentral verwaltet sind
*----------------------------------------------------------------------*
FORM CHECK_NORMAL_KUNDE.
  CLEAR DUMSATZ.
  CLEAR BEWEGUNG.
  CLEAR REFE1.
  CLEAR REFE2.

*-------aktuelles Geschäftsjahr ermitteln falls nötig-------------------
  IF NOT KBEWEG IS INITIAL.
    IF SAVE5_BUKRS NE LFB1-BUKRS.
      SAVE5_BUKRS = LFB1-BUKRS.
      PERFORM AKTYEAR.
    ENDIF.
  ENDIF.

  IF ' ' IN KD_UMSKZ.
*-------Selektion  LFC1-------------------------------------------------
    SELECT * FROM LFC1
      WHERE LIFNR = SAVE_LIFNR
      AND   BUKRS = SAVE_BUKRS.

*-------Monatsumsätze addieren------------------------------------------
      CLEAR MONAT.
      DO 16 TIMES
        VARYING HUMXXU FROM LFC1-UM01U NEXT LFC1-UM02U
        VARYING HUMXXS FROM LFC1-UM01S NEXT LFC1-UM02S
        VARYING HUMXXH FROM LFC1-UM01H NEXT LFC1-UM02H.

        MONAT = MONAT + 1.

        MOVE LFC1-GJAHR TO MOUGJU.
        MOVE MONAT      TO MOUGJU+4(2).
        IF MOUGJU IN UMOUGJ.
          DUMSATZ = DUMSATZ + HUMXXU.
        ENDIF.

        IF NOT KBEWEG IS INITIAL.
          IF LFC1-GJAHR IN KBWDT.
            IF NOT LFC1-GJAHR GT KBWDT-HIGH.
              IF NOT HUMXXU IS INITIAL
              OR NOT HUMXXS IS INITIAL
              OR NOT HUMXXH IS INITIAL.
                REFE1 = REFE1 + 1.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDDO.

    ENDSELECT.
  ENDIF.
*-------Ermitteln ob Konto ab einem bestimmten Geschäftsjahr------------
*-------Bewegungen hatte------------------------------------------------

  IF NOT KBEWEG IS INITIAL.
    IF NOT REFE1 IS INITIAL.
      BEWEGUNG = 'X'.
    ENDIF.
  ENDIF.

*-------Selektion  LFC3 (mehrere Segmente pro Jahr möglich)-------------
  IF  NOT KBEWEG IS INITIAL
  AND KCHECKUZ IS INITIAL.
    SELECT * FROM LFC3
      WHERE LIFNR = SAVE_LIFNR
      AND   BUKRS = SAVE_BUKRS.

      CHECK LFC3-SHBKZ IN KD_UMSKZ.

      IF LFC3-GJAHR IN KBWDT.
        IF NOT LFC3-GJAHR GT KBWDT-HIGH.
          IF NOT LFC3-SOLLL IS INITIAL
          OR NOT LFC3-HABNL IS INITIAL.
            REFE2 = REFE2 + 1.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDSELECT.

    IF NOT REFE2 IS INITIAL.
      BEWEGUNG = 'X'.
    ENDIF.
  ENDIF.

ENDFORM.                    "CHECK_NORMAL_KUNDE

*----------------------------------------------------------------------*
* FORM SAVE_BELEG
* Check's und getrennt Zwischenspeicherung von Belgen für
* normale KREDitoren, CPD, Zentralen, Filialen
*----------------------------------------------------------------------*
FORM SAVE_BELEG.
  CLEAR NCHECKSO.
  CLEAR NCHECKUZ.
  CLEAR ZENTUFILL.

  IF STATBL IS INITIAL.
    CHECK BSIK-BSTAT NE 'S'.
  ENDIF.
* bsega-Daten
* -----------
  MOVE-CORRESPONDING  BSIK TO BSEGH.
  BSEGH-KOART = 'K'.
  PERFORM GOT_BSEGA.

  MOVE BSIK-BUKRS TO SAVE_BUKRS.
  MOVE BSIK-BELNR TO SAVE_BELNR.
  MOVE BSIK-GJAHR TO SAVE_GJAHR.
  MOVE BSIK-BUZEI TO SAVE_BUZEI.
  IF BSIK-UMSKZ IN KD_UMSKZ.
    RF130-NULLSALD = ' '.
  ENDIF.
  CLEAR *LFA1.
  CLEAR *LFB1.

*-------Unterscheidung "normale" Debitoren und CPD-Lieferanten---------
*-------gegenüber Zentralen und Filialen--------------------------------
  IF NOT BSIK-FILKD IS INITIAL.     "Zentralen mit Filialen

    PERFORM MARK_ZENFIL.

*-------Filialen mit dezentraler Korrespondenz aussondern---------------
    IF LFB1-XDEZV IS INITIAL.     "Zentrale Verarbeitung

*-------Checks LFA1 und LFB1 für Zentrale-------------------------------
      CLEAR NCHECKSO.

      INCLUDE F130KA1C.

      INCLUDE F130KB1C.

*-------Filialendaten ( *LFa1 und *LFb1) besorgen-----------------------
      PERFORM FILIALE.

      IF NOT BSIK-UMSKZ IN KD_UMSKZ.
        NCHECKUZ = 'X'.
      ENDIF.

      IF NCHECKSO NE 'X'.
        IF NCHECKUZ IS INITIAL.
          PERFORM SAVE_ZENTUFIL.
          KCHECKUZ = 'X'.
          POSCHECK = 'X'.
        ELSE.
          MOVE LFB1-BUKRS TO ZENTUFILL-BUKRS.
          MOVE LFA1-LIFNR TO ZENTUFILL-ZENTRALE.
          MOVE BSIK-FILKD TO ZENTUFILL-FILIALE.
          COLLECT ZENTUFILL.
          POSCHECK = 'X'.
        ENDIF.
      ELSE.
        PERFORM MARK_ZENFIL5.
      ENDIF.
    ELSE.                          "Dezentrale Verarbeitung

*-------Filialendaten ( *LFa1 und *LFb1) besorgen-----------------------
      PERFORM FILIALE.

*------- Filiale mit dezentraler Verarbeitung -------------------------
      FLDIRKOR  = 'X'.

*-------Checks LFA1 und LFB1 für Filiale--------------------------------
      CLEAR NCHECKSO.

      INCLUDE F130KA1C.

      INCLUDE F130KB1C.

      IF NOT BSIK-UMSKZ IN KD_UMSKZ.
        NCHECKUZ = 'X'.
      ENDIF.

      IF NCHECKSO NE 'X'.
        IF BSIK-FILKD IN KD_LIFNR.
          IF NCHECKUZ IS INITIAL.
            PERFORM SAVE_FILUZENT.
          ELSE.
            MOVE LFB1-BUKRS TO ZENTUFILL-BUKRS.
            MOVE LFA1-LIFNR TO ZENTUFILL-ZENTRALE.
            MOVE BSIK-FILKD TO ZENTUFILL-FILIALE.
            COLLECT ZENTUFILL.
            POSCHECK = 'X'.
          ENDIF.
        ELSE.
          PERFORM MARK_ZENFIL5.
        ENDIF.
        KCHECKUZ = 'X'.
      ELSE.
        PERFORM MARK_ZENFIL5.
      ENDIF.
    ENDIF.
  ELSE.                            "KREDitoren und CPD
    IF NOT LFB1-LNRZE IS INITIAL.  "direkt bebuchte Filiale
      PERFORM MARK_FILIALE.
    ENDIF.

*-------Checks LFA1 und LFB1--------------------------------------------
    CLEAR NCHECKSO.

    INCLUDE F130KA1C.

    INCLUDE F130KB1C.

    IF NOT BSIK-UMSKZ IN KD_UMSKZ.
      NCHECKUZ = 'X'.
    ENDIF.

    IF NCHECKSO NE 'X'.
*-------Direkt bebuchte Filialen und Zentralen von restlichen-----------
*-------KREDitoren trennen----------------------------------------------
      IF LFB1-LNRZE IS INITIAL.        "KREDitoren
*-------Zentralen ausssondern-------------------------------------------
        IF ZENTCHECK IS INITIAL.      "normale KREDitoren und CPD
          IF NCHECKUZ IS INITIAL.
            PERFORM SAVE_BSIK.
            IF LFA1-XCPDK NE 'X'.
              SALDCHECK = SALDCHECK + BSEGA-DMSHB.
            ENDIF.
            POSCHECK = 'X'.
          ENDIF.
        ELSE.                          "Zentralen direkt
          IF NCHECKUZ IS INITIAL.
            PERFORM SAVE_ZENTUFIL.
            KCHECKUZ = 'X'.
            POSCHECK = 'X'.
          ELSE.
            MOVE LFB1-BUKRS TO ZENTUFILL-BUKRS.
            MOVE LFA1-LIFNR TO ZENTUFILL-ZENTRALE.
            COLLECT ZENTUFILL.
            POSCHECK = 'X'.
          ENDIF.
        ENDIF.
*       CLEAR ZENTCHECK.
      ELSE.                            "direkt bebuchte Filialen
        IF NCHECKUZ IS INITIAL.
          FLDIREKT = 'X'.
          PERFORM SAVE_FILUZENT.
          POSCHECK = 'X'.
          KCHECKUZ = 'X'.
        ELSE.
          MOVE LFB1-BUKRS TO ZENTUFILL-BUKRS.
          MOVE LFA1-LIFNR TO ZENTUFILL-FILIALE.
          COLLECT ZENTUFILL.
          POSCHECK = 'X'.
        ENDIF.
      ENDIF.
    ELSE.
      IF LFB1-LNRZE IS INITIAL.        "KREDitoren
        IF ZENTCHECK IS INITIAL.       "normale KREDitoren und cpd
        ELSE.                          "Zentralen direkt
          PERFORM MARK_ZENFIL5.
        ENDIF.
      ELSE.                            "direkt bebuchte Filialen
        PERFORM MARK_ZENFIL14.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "SAVE_BELEG

*----------------------------------------------------------------------*
* FORM MARK_ZENTRALEN
* Zentralen kennzeichnen
*----------------------------------------------------------------------*
FORM MARK_ZENTRALEN.
  INDEXS = SY-TABIX.

  CLEAR ZENTCHECK.
  ZENTRALENL-BUKRS = LFB1-BUKRS.
  ZENTRALENL-KONTO = LFB1-LIFNR.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).
  IF SY-SUBRC = 0.
    ZENTCHECK = 'X'.
    PERFORM ZENTRALE.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENTRALEN

*----------------------------------------------------------------------*
* FORM MARK_FILIALEN
* Filialen kennzeichnen
*----------------------------------------------------------------------*
FORM MARK_FILIALEN.
  INDEXS = SY-TABIX.

  CLEAR FILICHECK.
  FILIALENL-BUKRS = LFB1-BUKRS.
  FILIALENL-KONTO = LFB1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(14).
  IF SY-SUBRC = 0.
    FILICHECK = 'X'.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_FILIALEN

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL
* Markierung, daß Filiale einer Zentrale bearbeitet
*----------------------------------------------------------------------*
FORM MARK_ZENFIL.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  ZENTRALENL-FILIALE = BSIK-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL.
      MOVE 'X' TO ZENTRALENL-BEARB.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = BSIK-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL.
      MOVE 'X' TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL2
* Markierung, daß Filiale einer Zentrale selektiert
*----------------------------------------------------------------------*

FORM MARK_ZENFIL2.
  INDEXS = SY-TABIX.

  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    ZENTRALENL-BUKRS   = GT_KBUKR-LOW.
  ELSE.
    ZENTRALENL-BUKRS   = ZENTUFIL-BUKRS.
  ENDIF.
  ZENTRALENL-KONTO   = ZENTUFIL-ZENTRALE.
  ZENTRALENL-FILIALE = ZENTUFIL-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'S' TO ZENTRALENL-BEARB.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    FILIALENL-BUKRS    = GT_KBUKR-LOW.
  ELSE.
    FILIALENL-BUKRS    = ZENTUFIL-BUKRS.
  ENDIF.
  FILIALENL-KONTO    = ZENTUFIL-FILIALE.
  FILIALENL-ZENTRALE = ZENTUFIL-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'S' TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL2

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL3
* Markierung, daß eine  Zentrale bearbeitet
*----------------------------------------------------------------------*
FORM MARK_ZENFIL3.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  ZENTRALENL-FILIALE = SPACE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  CASE SY-SUBRC.
    WHEN 0.
      ZENTRALENL-XDEZV   = LFB1-XDEZV.
      MOVE 'X'           TO ZENTRALENL-BEARB.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    WHEN 4.
      CLEAR ZENTRALENL.
      ZENTRALENL-BUKRS   = LFB1-BUKRS.
      ZENTRALENL-KONTO   = LFB1-LIFNR.
      ZENTRALENL-FILIALE = SPACE.
      ZENTRALENL-XDEZV   = LFB1-XDEZV.
      MOVE 'X'           TO ZENTRALENL-BEARB.
      INSERT ZENTRALENL INDEX SY-TABIX.
    WHEN 8.
      CLEAR ZENTRALENL.
      ZENTRALENL-BUKRS   = LFB1-BUKRS.
      ZENTRALENL-KONTO   = LFB1-LIFNR.
      ZENTRALENL-FILIALE = SPACE.
      ZENTRALENL-XDEZV   = LFB1-XDEZV.
      MOVE 'X'           TO ZENTRALENL-BEARB.
      APPEND ZENTRALENL.
  ENDCASE.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL3

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL4
* Markierung, daß Filiale einer Zentrale oder Zentrale selektiert.
*----------------------------------------------------------------------*
FORM MARK_ZENFIL4.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = HBSIKH-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'S' TO ZENTRALENL-BEARB.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = HBSIKH-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'S' TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL4

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL5
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL5.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = BSIK-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = BSIK-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL5

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL6
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL6.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).
  INDEX = SY-TABIX.
  DO.
    READ TABLE ZENTRALENL INDEX INDEX.
    IF  ZENTRALENL-BUKRS   = LFB1-BUKRS
    AND ZENTRALENL-KONTO   = LFB1-LIFNR
    AND SY-SUBRC           = 0.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX INDEX.
      INDEX = INDEX + 1.
    ELSE.
      EXIT.
    ENDIF.
  ENDDO.
  LOOP AT FILIALENL
    WHERE BUKRS    = LFB1-BUKRS
    AND   ZENTRALE = LFA1-LIFNR.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL.
    ENDIF.
  ENDLOOP.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL6

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL7
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL7.
  INDEXS = SY-TABIX.

  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    ZENTRALENL-BUKRS   = GT_KBUKR-LOW.
  ELSE.
    ZENTRALENL-BUKRS   = FILUZENTH-BUKRS.
  ENDIF.
  ZENTRALENL-KONTO   = FILUZENTH-ZENTRALE.
  ZENTRALENL-FILIALE = FILUZENTH-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    FILIALENL-BUKRS    = GT_KBUKR-LOW.
  ELSE.
    FILIALENL-BUKRS    = FILUZENTH-BUKRS.
  ENDIF.
  FILIALENL-KONTO    = FILUZENTH-FILIALE.
  FILIALENL-ZENTRALE = FILUZENTH-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL7

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL8
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL8.
  INDEXS = SY-TABIX.

  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    ZENTRALENL-BUKRS   = GT_KBUKR-LOW.
  ELSE.
    ZENTRALENL-BUKRS   = ZENTUFIL-BUKRS.
  ENDIF.
  ZENTRALENL-KONTO   = ZENTUFIL-ZENTRALE.
  ZENTRALENL-FILIALE = ZENTUFIL-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    FILIALENL-BUKRS    = GT_KBUKR-LOW.
  ELSE.
    FILIALENL-BUKRS    = ZENTUFIL-BUKRS.
  ENDIF.
  FILIALENL-KONTO    = ZENTUFIL-FILIALE.
  FILIALENL-ZENTRALE = ZENTUFIL-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL8

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL9
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL9.
  INDEXS = SY-TABIX.
  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = HBSIK-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = HBSIK-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL9

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL10
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL10.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = HBSIKH-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'S' TO ZENTRALENL-BEARB.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = HBSIKH-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'S' TO FILIALENL-BEARB.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL10

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL11
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL11.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = BSIK-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    MOVE 'N' TO ZENTRALENL-NULLSALD.
    MODIFY ZENTRALENL INDEX SY-TABIX.
  ENDIF.
  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = BSIK-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    MOVE 'N' TO FILIALENL-NULLSALD.
    MODIFY FILIALENL INDEX SY-TABIX.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL11

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL12
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL12.
  INDEXS = SY-TABIX.

  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    ZENTRALENL-BUKRS   = GT_KBUKR-LOW.
  ELSE.
    ZENTRALENL-BUKRS   = ZENTUFIL-BUKRS.
  ENDIF.
  ZENTRALENL-KONTO   = ZENTUFIL-ZENTRALE.
  ZENTRALENL-FILIALE = ZENTUFIL-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'S' TO ZENTRALENL-BEARB.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    FILIALENL-BUKRS    = GT_KBUKR-LOW.
  ELSE.
    FILIALENL-BUKRS    = ZENTUFIL-BUKRS.
  ENDIF.
  FILIALENL-KONTO    = ZENTUFIL-FILIALE.
  FILIALENL-ZENTRALE = ZENTUFIL-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'S' TO FILIALENL-BEARB.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL12

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL13
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL13.
  INDEXS = SY-TABIX.

  IF ZENTRALENL-NEGCHECK IS INITIAL.
    MOVE 'X' TO ZENTRALENL-NEGCHECK.
    MODIFY ZENTRALENL INDEX INDEXS.
  ENDIF.
  FILIALENL-BUKRS    = ZENTRALENL-BUKRS.
  FILIALENL-KONTO    = ZENTRALENL-FILIALE.
  FILIALENL-ZENTRALE = ZENTRALENL-KONTO.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL13

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL14
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL14.
  INDEXS = SY-TABIX.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = LFA1-LIFNR.
  FILIALENL-ZENTRALE = SPACE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  CASE SY-SUBRC.
    WHEN 0.
      IF FILIALENL-NEGCHECK IS INITIAL.
        MOVE 'X' TO FILIALENL-NEGCHECK.
        MODIFY FILIALENL INDEX SY-TABIX.
      ENDIF.
    WHEN 4.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      INSERT FILIALENL INDEX SY-TABIX.
    WHEN 8.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      MOVE 'X' TO FILIALENL-NEGCHECK.
      APPEND FILIALENL.
  ENDCASE.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL14

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL15
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL15.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFA1-LIFNR.
  ZENTRALENL-FILIALE = BSIK-FILKD.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'X' TO ZENTRALENL-BEARB.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = BSIK-FILKD.
  FILIALENL-ZENTRALE = LFA1-LIFNR.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'X' TO FILIALENL-BEARB.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL15

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL16
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL16.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = ZENTUFIL-BUKRS.
  ZENTRALENL-KONTO   = ZENTUFIL-ZENTRALE.
  ZENTRALENL-FILIALE = ZENTUFIL-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'X' TO ZENTRALENL-BEARB.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = ZENTUFIL-BUKRS.
  FILIALENL-KONTO    = ZENTUFIL-FILIALE.
  FILIALENL-ZENTRALE = ZENTUFIL-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'X' TO FILIALENL-BEARB.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL16

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL17
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL17.
  INDEXS = SY-TABIX.
  ZENTRALENL-BUKRS   = FILIALENL-BUKRS.
  ZENTRALENL-KONTO   = FILIALENL-ZENTRALE.
  ZENTRALENL-FILIALE = FILIALENL-KONTO.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'X' TO ZENTRALENL-BEARB.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF FILIALENL-BEARB IS INITIAL
  OR FILIALENL-BEARB =  'X'.
    MOVE 'X' TO FILIALENL-BEARB.
    MOVE 'X' TO FILIALENL-NULLSALD.
    MODIFY FILIALENL INDEX INDEXS.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL17

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL18
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL18.
  INDEXS = SY-TABIX.
  ZENTRALENL-BUKRS   = FILIALENL-BUKRS.
  ZENTRALENL-KONTO   = FILIALENL-ZENTRALE.
  ZENTRALENL-FILIALE = FILIALENL-KONTO.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-NEGCHECK IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NEGCHECK.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  IF FILIALENL-NEGCHECK IS INITIAL.
    MOVE 'X' TO FILIALENL-NEGCHECK.
    MODIFY FILIALENL INDEX INDEXS.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL18

*----------------------------------------------------------------------*
* FORM MARK_ZENFIL19
*
*----------------------------------------------------------------------*
FORM MARK_ZENFIL19.
  INDEXS = SY-TABIX.
  IF ZENTRALENL-BEARB IS INITIAL
  OR ZENTRALENL-BEARB =  'X'.
    MOVE 'X' TO ZENTRALENL-BEARB.
    MOVE 'X' TO ZENTRALENL-NULLSALD.
    MODIFY ZENTRALENL INDEX INDEXS.
  ENDIF.

  FILIALENL-BUKRS    = ZENTRALENL-BUKRS.
  FILIALENL-KONTO    = ZENTRALENL-FILIALE.
  FILIALENL-ZENTRALE = ZENTRALENL-KONTO.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'.
      MOVE 'X' TO FILIALENL-BEARB.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.
  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_ZENFIL19

*----------------------------------------------------------------------*
* FORM MARK_FILIALE
* Markierung, daß Filiale bearbeitet
*----------------------------------------------------------------------*
FORM MARK_FILIALE.
  INDEXS = SY-TABIX.

  CLEAR FILIALENL.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).
  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = LFA1-LIFNR.
  FILIALENL-ZENTRALE = SPACE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  CASE SY-SUBRC.
    WHEN 0.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'X'           TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    WHEN 4.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      INSERT FILIALENL INDEX SY-TABIX.
    WHEN 8.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      APPEND FILIALENL.
  ENDCASE.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_FILIALE

*----------------------------------------------------------------------*
* FORM MARK_FILIALE2
* Markierung, daß Filiale einer Zentrale oder Filiale selektiert.
*----------------------------------------------------------------------*
FORM MARK_FILIALE2.
  INDEXS = SY-TABIX.

  ZENTRALENL-BUKRS   = FILUZENTH-BUKRS.
  ZENTRALENL-KONTO   = FILUZENTH-ZENTRALE.
  ZENTRALENL-FILIALE = FILUZENTH-FILIALE.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(24).
  IF SY-SUBRC = 0.
    IF ZENTRALENL-BEARB IS INITIAL
    OR ZENTRALENL-BEARB =  'X'.
      MOVE 'S' TO ZENTRALENL-BEARB.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
    IF NOT FILUZENTH-NULLSAL IS INITIAL.
      MOVE 'X' TO ZENTRALENL-NULLSALD.
      MODIFY ZENTRALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  FILIALENL-BUKRS    = FILUZENTH-BUKRS.
  FILIALENL-KONTO    = FILUZENTH-FILIALE.
  FILIALENL-ZENTRALE = FILUZENTH-ZENTRALE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  IF SY-SUBRC = 0.
    IF FILIALENL-BEARB IS INITIAL
    OR FILIALENL-BEARB =  'X'
    OR FILIALENL-BEARB =  'N'.
      MOVE 'S' TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
    IF NOT FILUZENTH-NULLSAL IS INITIAL.
      MOVE 'X' TO FILIALENL-NULLSALD.
      MODIFY FILIALENL INDEX SY-TABIX.
    ENDIF.
  ENDIF.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_FILIALE2

*----------------------------------------------------------------------*
* FORM MARK_FILIALE3
* Markierung, daß Filiale mit dezentraler Verarbeitung keine direkt
* gebuchte offenen Posten hat
*----------------------------------------------------------------------*
FORM MARK_FILIALE3.
  INDEXS = SY-TABIX.

  CLEAR FILIALENL.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).
  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = LFA1-LIFNR.
  FILIALENL-ZENTRALE = SPACE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  CASE SY-SUBRC.
    WHEN 0.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      MODIFY FILIALENL INDEX SY-TABIX.
    WHEN 4.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      INSERT FILIALENL INDEX SY-TABIX.
    WHEN 8.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      APPEND FILIALENL.
  ENDCASE.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_FILIALE3

*----------------------------------------------------------------------*
* FORM MARK_FILIALE4
* Markierung, daß Filiale mit dezentraler Verarbeitung keine direkt
* gebuchte offenen Posten hat und ausgesondert wurde
*----------------------------------------------------------------------*
FORM MARK_FILIALE4.
  INDEXS = SY-TABIX.

  CLEAR FILIALENL.

  ZENTRALENL-BUKRS   = LFB1-BUKRS.
  ZENTRALENL-KONTO   = LFB1-LIFNR.
  READ TABLE ZENTRALENL BINARY SEARCH WITH KEY ZENTRALENL(14).

  FILIALENL-BUKRS    = LFB1-BUKRS.
  FILIALENL-KONTO    = LFA1-LIFNR.
  FILIALENL-ZENTRALE = SPACE.
  READ TABLE FILIALENL BINARY SEARCH WITH KEY FILIALENL(24).
  CASE SY-SUBRC.
    WHEN 0.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      MOVE 'X'           TO FILIALENL-NEGCHECK.
      MODIFY FILIALENL INDEX SY-TABIX.
    WHEN 4.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      MOVE 'X'           TO FILIALENL-NEGCHECK.
      INSERT FILIALENL INDEX SY-TABIX.
    WHEN 8.
      CLEAR FILIALENL.
      FILIALENL-BUKRS    = LFB1-BUKRS.
      FILIALENL-KONTO    = LFA1-LIFNR.
      FILIALENL-ZENTRALE = SPACE.
      FILIALENL-XDEZV = ZENTRALENL-XDEZV.
      MOVE 'N'           TO FILIALENL-BEARB.
      MOVE 'X'           TO FILIALENL-NEGCHECK.
      APPEND FILIALENL.
  ENDCASE.

  SY-TABIX = INDEXS.
ENDFORM.                    "MARK_FILIALE4

*----------------------------------------------------------------------*
* FORM ZENTFIL_END
* Schlußrunde über Tabelle der Zentralen und Tabelle der Filialen
* für Konsitenz der Selection und verbeibende Nullsaldenfeststellung
*----------------------------------------------------------------------*
FORM ZENTFIL_END.
  SORT ZENTRALENL.
  SORT FILIALENL.

*-------Konsistenzcheck ------------------------------------------------
  LOOP AT ZENTRALENL
    WHERE BUKRS    NE ' '
    AND   KONTO    NE ' '
    AND   FILIALE  NE ' '
*   AND   XDEZV    =  ' '
    AND   BEARB    =  ' '.

    IF ZENTRALENL-NEGCHECK IS INITIAL.
      READ TABLE GT_LFA1 WITH KEY LIFNR = ZENTRALENL-KONTO
                                             BINARY SEARCH.
      IF SY-SUBRC NE 0.
        MOVE 'F' TO ZENTRALENL-BEARB.
        MODIFY ZENTRALENL.

        LOOP AT FILIALENL
          WHERE BUKRS     = ZENTRALENL-BUKRS
          AND   KONTO     = ZENTRALENL-FILIALE
          AND   ZENTRALE  = ZENTRALENL-KONTO
          AND   XDEZV     = ZENTRALENL-XDEZV.

          MOVE 'F' TO FILIALENL-BEARB.
          MODIFY FILIALENL.
        ENDLOOP.

        MOVE ZENTRALENL-KONTO   TO NOZENT.
        MOVE ZENTRALENL-BUKRS   TO MBUKRS.
        MOVE ZENTRALENL-FILIALE TO MFILIA.
        PERFORM MESSAGE_NO_ZENTRALE.
      ELSE.

        IF NOT G_SCMA IS INITIAL.
          PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '390' ZENTRALENL-BUKRS
                                ZENTRALENL-KONTO ZENTRALENL-FILIALE ' '.
        ENDIF.
        MESSAGE E390 WITH ZENTRALENL-BUKRS ZENTRALENL-KONTO
                          ZENTRALENL-FILIALE.
      ENDIF.
    ENDIF.
  ENDLOOP.

  LOOP AT ZENTRALENL.
    IF  ZENTRALENL-BEARB    = 'S'
    AND ZENTRALENL-NEGCHECK = 'X'.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '391' ZENTRALENL-BUKRS
                             ZENTRALENL-KONTO ZENTRALENL-FILIALE ' '.
      ENDIF.
      MESSAGE E391 WITH ZENTRALENL-BUKRS ZENTRALENL-KONTO
                        ZENTRALENL-FILIALE.
    ENDIF.

    IF ZENTRALENL-BUKRS IS INITIAL.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '395' ZENTRALENL-BUKRS
                           ZENTRALENL-KONTO ZENTRALENL-FILIALE ' '.
      ENDIF.
      MESSAGE E395 WITH ZENTRALENL-BUKRS ZENTRALENL-KONTO
                        ZENTRALENL-FILIALE.
    ENDIF.
  ENDLOOP.

  LOOP AT FILIALENL.
    IF  FILIALENL-BEARB    = 'S'
    AND FILIALENL-NEGCHECK = 'X'.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '392' FILIALENL-BUKRS
                           FILIALENL-KONTO FILIALENL-ZENTRALE ' '.
      ENDIF.
      MESSAGE E392 WITH FILIALENL-BUKRS FILIALENL-KONTO
                        FILIALENL-ZENTRALE.
    ENDIF.

    IF FILIALENL-BUKRS IS INITIAL.
      IF NOT G_SCMA IS INITIAL.
        PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '396' FILIALENL-BUKRS
                          FILIALENL-KONTO FILIALENL-ZENTRALE ' '.
      ENDIF.
      MESSAGE E396 WITH FILIALENL-BUKRS FILIALENL-KONTO
                        FILIALENL-ZENTRALE.
    ENDIF.
  ENDLOOP.
ENDFORM.                    "ZENTFIL_END

*----------------------------------------------------------------------*
* FORM MESSAGE_WINDOW
* Message, daß Window nicht vorhanden
*----------------------------------------------------------------------*
FORM MESSAGE_WINDOW.
  CLEAR ERR_FORM.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE G_KBUKR    TO ERR_FORM-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS TO ERR_FORM-BUKRS.
  ENDIF.
  MOVE FORM          TO ERR_FORM-FORM.
  MOVE FLKFORM       TO ERR_FORM-FORMTYP.
  MOVE WINDOW        TO ERR_FORM-WINDOW.
  MOVE '3'           TO ERR_FORM-SORT.
  COLLECT ERR_FORM.
ENDFORM.                    "MESSAGE_WINDOW

*----------------------------------------------------------------------*
* FORM MESSAGE_ELEMENT
* Message, daß Element nicht vorhanden
*----------------------------------------------------------------------*
FORM MESSAGE_ELEMENT.
  CLEAR ERR_FORM.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE G_KBUKR    TO ERR_FORM-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS TO ERR_FORM-BUKRS.
  ENDIF.
  MOVE FORM          TO ERR_FORM-FORM.
  MOVE FLKFORM       TO ERR_FORM-FORMTYP.
  MOVE WINDOW        TO ERR_FORM-WINDOW.
  MOVE EREIGNIS      TO ERR_FORM-ELEMENT.
  MOVE '4'           TO ERR_FORM-SORT.
  MOVE FTEXT         TO ERR_FORM-FTEXT.
  COLLECT ERR_FORM.
ENDFORM.                    "MESSAGE_ELEMENT

*----------------------------------------------------------------------*
* FORM MESSAGE_UNOPENED
* Message, daß Formular nicht eröffnet
*----------------------------------------------------------------------*
*ORM MESSAGE_UNOPENED.
* MOVE 'X'           TO ERR_FORM-UNOPEN.
* COLLECT ERR_FORM.
*NDFORM.

*----------------------------------------------------------------------*
* FORM MESSAGE_UNSTARTED
* Message, daß Formular nicht gestarted
*----------------------------------------------------------------------*
*ORM MESSAGE_UNSTARTED.
* MOVE LFB1-BUKRS    TO ERR_FORM-BUKRS.
* MOVE 'X'           TO ERR_FORM-UNSTART.
* COLLECT ERR_FORM.
*NDFORM.

*----------------------------------------------------------------------*
* FORM MESSAGE_FORM
* Message, daß Formular nicht existiert
*----------------------------------------------------------------------*
FORM MESSAGE_FORM.
  CLEAR ERR_FORM.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE G_KBUKR    TO ERR_FORM-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS TO ERR_FORM-BUKRS.
  ENDIF.
  MOVE FORM          TO ERR_FORM-FORM.
  MOVE STARTPAGE     TO ERR_FORM-STARTPA.
  MOVE 'X'           TO ERR_FORM-NOFORM.
  MOVE FLKFORM       TO ERR_FORM-FORMTYP.
  IF FORM IS INITIAL.
    MOVE '1'           TO ERR_FORM-SORT.
  ELSE.
    MOVE '2'           TO ERR_FORM-SORT.
  ENDIF.
  COLLECT ERR_FORM.
ENDFORM.                    "MESSAGE_FORM

*----------------------------------------------------------------------*
* FORM MESSAGE_UNENDED
* Message, daß vorheriges Formular nicht beeendet wurde
*----------------------------------------------------------------------*
*ORM MESSAGE_UNENDED.
* MOVE LFB1-BUKRS    TO ERR_FORM-BUKRS.
* MOVE FORM          TO ERR_FORM-FORM.
* MOVE VORFORM       TO ERR_FORM-VORFORM.
* MOVE STARTPAGE     TO ERR_FORM-STARTPA.
* MOVE VORPAGE       TO ERR_FORM-VORPAGE.
* MOVE 'X'           TO ERR_FORM-UNENDED.
* COLLECT ERR_FORM.
*NDFORM.

*----------------------------------------------------------------------*
* FORM MESSAGE_UNCLOSED
* Message, daß noch ein Formular aktiv ist
*----------------------------------------------------------------------*
*ORM MESSAGE_UNCLOSED.
* MOVE 'X'           TO ERR_FORM-UNCLOSE.
* COLLECT ERR_FORM.
*NDFORM.

*----------------------------------------------------------------------*
* FORM MESSAGE_AUTH_LFA1
* Message, daß keine Berechtigung für LFA1 vorhanden
*----------------------------------------------------------------------*
FORM MESSAGE_AUTH_LFA1.
  CLEAR ERR_AUTH_LFA1.
  MOVE LFB1-BUKRS    TO ERR_AUTH_LFB1-BUKRS.
  MOVE LFA1-LIFNR    TO ERR_AUTH_LFA1-LIFNR.
  COLLECT ERR_AUTH_LFA1.
ENDFORM.                    "MESSAGE_AUTH_LFA1

*----------------------------------------------------------------------*
* FORM MESSAGE_AUTH_LFB1
* Message, daß keine Berechtigung für LFB1 vorhanden
*----------------------------------------------------------------------*
FORM MESSAGE_AUTH_LFB1.
  CLEAR ERR_AUTH_LFB1.
  MOVE LFA1-LIFNR    TO ERR_AUTH_LFB1-LIFNR.
  MOVE LFB1-BUKRS    TO ERR_AUTH_LFB1-BUKRS.
  COLLECT ERR_AUTH_LFB1.
ENDFORM.                    "MESSAGE_AUTH_LFB1

*----------------------------------------------------------------------*
* FORM MESSAGE_AUTH_BUKRS
* Message, daß keine Berechtigung für BUKRS vorhanden
*----------------------------------------------------------------------*
FORM MESSAGE_AUTH_BUKRS.
  CLEAR ERR_AUTH_BUKRS.
  MOVE LFB1-BUKRS    TO ERR_AUTH_BUKRS-BUKRS.
  COLLECT ERR_AUTH_BUKRS.
ENDFORM.                    "MESSAGE_AUTH_BUKRS

*----------------------------------------------------------------------*
* FORM MESSAGE_ERGLIST
* Message, daß Formular für die Ergebnisliste vorhanden ist
* T001F
*----------------------------------------------------------------------*
FORM MESSAGE_ERGLIST.
  CLEAR ERR_T001F.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_T001F-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_T001F-BUKRS.
  ENDIF.
  MOVE 'SAPF130K'    TO ERR_T001F-PROGRAMM.
  MOVE 'RE'          TO ERR_T001F-EVENT.
  MOVE ' '           TO ERR_T001F-KOART.
  COLLECT ERR_T001F.
ENDFORM.                    "MESSAGE_ERGLIST

*----------------------------------------------------------------------*
* FORM MESSAGE_TEXTKONS_AS
* Message, daß Textkonserven für das Anschreiben nicht vorhanden sind
* T001G
*----------------------------------------------------------------------*
FORM MESSAGE_TEXTKONS_AS.
  CLEAR ERR_T001G.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_T001G-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_T001G-BUKRS.
  ENDIF.
  MOVE 'SAPF130K'    TO ERR_T001G-PROGRAMM.
  MOVE TEXTKOAS      TO ERR_T001G-TXTID.
  COLLECT ERR_T001G.
ENDFORM.                    "MESSAGE_TEXTKONS_AS

*----------------------------------------------------------------------*
* FORM MESSAGE_BUSAB
* Message, daß Buchhaltungssachbearbeiter nicht vorhanden ist
* T001s
*----------------------------------------------------------------------*
FORM MESSAGE_BUSAB.
  CLEAR ERR_T001S.
  MOVE LFB1-BUKRS    TO ERR_T001S-BUKRS.
  MOVE SAVE_BUSAB    TO ERR_T001S-BUSAB.
  COLLECT ERR_T001S.
ENDFORM.                    "MESSAGE_BUSAB

*----------------------------------------------------------------------*
* FORM MESSAGE_BELEGART_TXT
* Message, daß Text für Belegart nicht vorhanden ist
* T003T
*----------------------------------------------------------------------*
FORM MESSAGE_BELEGART_TXT.
  CLEAR ERR_T003T.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_T003T-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_T003T-BUKRS.
  ENDIF.
  MOVE LANGUAGE      TO ERR_T003T-SPRASK.
  MOVE LANGUAGE2     TO ERR_T003T-SPRASB.
  MOVE LFA1-SPRAS    TO ERR_T003T-SPRASZ.
  CASE FLSPRAS.
    WHEN ' '.
      MOVE '1'           TO ERR_T003T-SORT.
    WHEN 'X'.
      MOVE '2'           TO ERR_T003T-SORT.
  ENDCASE.
  MOVE RF130-BLART   TO ERR_T003T-BLART.
  COLLECT ERR_T003T.
ENDFORM.                    "MESSAGE_BELEGART_TXT

*----------------------------------------------------------------------*
* FORM MESSAGE_LANDBEZ
* Message, daß Länderbezeichnung nicht vorhanden ist
* T005T
*----------------------------------------------------------------------*
*ORM MESSAGE_LANDBEZ.
*
*NDFORM.

*----------------------------------------------------------------------*
* FORM MESSAGE_UMSKZ
* Message, daß Bezeichung für Sonderhaubtbuchkennzeichen nicht vorhanden
* T074T
*----------------------------------------------------------------------*
FORM MESSAGE_UMSKZ.
  CLEAR ERR_T074T.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_T074T-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_T074T-BUKRS.
  ENDIF.
  MOVE LANGUAGE      TO ERR_T074T-SPRASK.
  MOVE LANGUAGE2     TO ERR_T074T-SPRASB.
  MOVE LFA1-SPRAS    TO ERR_T074T-SPRASZ.
  CASE FLSPRAS.
    WHEN ' '.
      MOVE '1'           TO ERR_T074T-SORT.
    WHEN 'X'.
      MOVE '2'           TO ERR_T074T-SORT.
  ENDCASE.
  MOVE 'K'           TO ERR_T074T-KOART.
  MOVE SAVE_UMSKZ    TO ERR_T074T-SHBKZ.
  COLLECT ERR_T074T.
ENDFORM.                    "MESSAGE_UMSKZ

*----------------------------------------------------------------------*
* FORM MESSAGE_NO_ZENTRALE
* Message, daß Zentrale zu Filialen fehlt
*----------------------------------------------------------------------*
FORM MESSAGE_NO_ZENTRALE.
  CLEAR ERR_LFA1.
  MOVE MBUKRS        TO ERR_LFA1-BUKRS.
  MOVE NOZENT        TO ERR_LFA1-ZENTRALE.
  MOVE MFILIA        TO ERR_LFA1-FILIALE.
  COLLECT ERR_LFA1.
ENDFORM.                    "MESSAGE_NO_ZENTRALE

*----------------------------------------------------------------------*
* FORM MESSAGE2_NO_ZENTRALE
* Message, daß Zentrale zu Filialen fehlt im Buchungskreis
*----------------------------------------------------------------------*
FORM MESSAGE2_NO_ZENTRALE.
  CLEAR ERR_LFB1.
  MOVE MBUKRS        TO ERR_LFB1-BUKRS.
  MOVE NOZENT        TO ERR_LFB1-ZENTRALE.
  MOVE MFILIA        TO ERR_LFB1-FILIALE.
  COLLECT ERR_LFB1.
ENDFORM.                    "MESSAGE2_NO_ZENTRALE

*----------------------------------------------------------------------*
* FORM MESSAGE_LANGUAGE
* Message, daß Formulare in abweichenden Sprachen gedruckt wurden
*----------------------------------------------------------------------*
FORM MESSAGE_LANGUAGE.
  CLEAR ERR_FORM_LANGU1.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_FORM_LANGU1-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_FORM_LANGU1-BUKRS.
  ENDIF.
  MOVE FORM          TO ERR_FORM_LANGU1-FORM.
  MOVE LANGUAGE      TO ERR_FORM_LANGU1-SPRASK.
  MOVE SAVE_LANGU    TO ERR_FORM_LANGU1-SPRASB.
  MOVE T001-SPRAS    TO ERR_FORM_LANGU1-SPRASZ.
  IF FLKFORM = 'A'
  OR FLKFORM = 'R'.
    MOVE '1'         TO ERR_FORM_LANGU1-SORT.
  ELSE.
    MOVE '2'         TO ERR_FORM_LANGU1-SORT.
  ENDIF.
  COLLECT ERR_FORM_LANGU1.
ENDFORM.                    "MESSAGE_LANGUAGE

*----------------------------------------------------------------------*
* FORM MESSAGE_LANGUAGE2
* Message, daß Anmeldesprache und Buchungskreissprache unterschiedlich.
* Es werden z.B. die Bezeichnung des Bestätigungsverfahrens in Anmelde-
* sprache ausgegeben
*----------------------------------------------------------------------*
FORM MESSAGE_LANGUAGE2.
  CLEAR ERR_FORM_LANGU2.
  IF NOT KONZVER IS INITIAL AND NOT P_XBUKR IS INITIAL.
    MOVE GT_KBBUKR-KBUKR TO ERR_FORM_LANGU1-BUKRS.
  ELSE.
    MOVE LFB1-BUKRS      TO ERR_FORM_LANGU1-BUKRS.
  ENDIF.
  MOVE FORM          TO ERR_FORM_LANGU2-FORM.
  MOVE LANGUAGE      TO ERR_FORM_LANGU2-SPRASK.
  MOVE SY-LANGU      TO ERR_FORM_LANGU2-SPRASB.
  MOVE T001-SPRAS    TO ERR_FORM_LANGU2-SPRASZ.
  COLLECT ERR_FORM_LANGU2.
ENDFORM.                    "MESSAGE_LANGUAGE2

*----------------------------------------------------------------------*
* FORM PRUEFEN_AUSGABE
* Prüfung, ob Fehlerliste ausgegeben werden muß
*----------------------------------------------------------------------*
FORM PRUEFEN_AUSGABE.
  CLEAR AUSGABE.
  CLEAR UEB1ERR.
  CLEAR UEB2ERR.
  CLEAR UEB3ERR.
  CLEAR UEB4ERR.

  LOOP AT ERR_FORM
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB4ERR = 'X'.
  ENDIF.

  LOOP AT ERR_FORM_LANGU1
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB4ERR = 'X'.
  ENDIF.

  LOOP AT ERR_FORM_LANGU2
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB4ERR = 'X'.
  ENDIF.

  LOOP AT ERR_AUTH_LFA1
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB1ERR = 'X'.
  ENDIF.

  LOOP AT ERR_AUTH_LFB1
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB1ERR = 'X'.
  ENDIF.

  LOOP AT ERR_AUTH_BUKRS
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    IF NOT FLFBUKRS IS INITIAL.
      IF UEB1ERR = 'X'.
      ELSE.
        UEB1ERR = 'A'.
      ENDIF.
    ELSE.
      UEB1ERR = 'X'.
    ENDIF.
  ENDIF.

  LOOP AT ERR_T001F
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB3ERR = 'X'.
  ENDIF.

  LOOP AT ERR_T001G
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB3ERR = 'X'.
  ENDIF.

  LOOP AT ERR_T001S
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB3ERR = 'X'.
  ENDIF.

  LOOP AT ERR_T003T
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB3ERR = 'X'.
  ENDIF.

  LOOP AT ERR_T074T
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB3ERR = 'X'.
  ENDIF.

  LOOP AT ERR_LFA1
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB2ERR = 'X'.
  ENDIF.

  LOOP AT ERR_LFB1
    WHERE BUKRS = T001-BUKRS.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    AUSGABE = 'X'.
    UEB2ERR = 'X'.
  ENDIF.

ENDFORM.                    "PRUEFEN_AUSGABE

*----------------------------------------------------------------------*
* FORM PRUEFEN_AUSGABE2
* Prüfung, ob Fehlerliste ausgegeben werden muß Bei Buchungskreisen
* ohne Daten
*----------------------------------------------------------------------*
FORM PRUEFEN_AUSGABE2.

  LOOP AT ERR_FORM.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_FORM-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_FORM-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_FORM_LANGU1.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_FORM_LANGU1-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_FORM_LANGU1-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_FORM_LANGU2.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_FORM_LANGU2-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_FORM_LANGU2-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_AUTH_LFA1.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_AUTH_LFA1-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_AUTH_LFA1-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_AUTH_LFB1.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_AUTH_LFB1-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_AUTH_LFB1-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_AUTH_BUKRS.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_AUTH_BUKRS-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_AUTH_BUKRS-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_T001F.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_T001F-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_T001F-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_T001G.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_T001G-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_T001G-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_T001S.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_T001S-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_T001S-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_T003T.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_T003T-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_T003T-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_T074T.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_T074T-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_T074T-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_LFA1.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_LFA1-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_LFA1-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

  LOOP AT ERR_LFB1.
    LOOP AT FBUKRS
      WHERE BUKRS = ERR_LFB1-BUKRS.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      CLEAR FBUKRS2.
      MOVE ERR_LFB1-BUKRS TO FBUKRS2.
      COLLECT FBUKRS2.
    ENDIF.
  ENDLOOP.

ENDFORM.                    "PRUEFEN_AUSGABE2

*----------------------------------------------------------------------*
* FORM AKTYEAR
* Aktuelles Geschäftsjahr für Bewegungsprüfung
*----------------------------------------------------------------------*
FORM AKTYEAR.
*-------Konten ohne Bewegung--------------------------------------------
*-------Daten für Buchungskreis in interne Tabelle übertragen-----------
  IF NOT KBEWEG IS INITIAL.
    REFRESH KBWDT.
    CLEAR   KBWDT.
    CLEAR   REFE1.
    CLEAR   REFE2.

    CALL FUNCTION 'GET_CURRENT_YEAR'
      EXPORTING
        BUKRS = SAVE5_BUKRS
        DATE  = ABSTITAG
      IMPORTING
        CURRY = KBWDT-HIGH.

    IF KBSIGN IS INITIAL.
      KBSIGN = 'I'.
    ENDIF.
    MOVE KBEWEG       TO KBWDT-LOW.
    MOVE 'BT'         TO KBWDT-OPTION.
    MOVE KBSIGN       TO KBWDT-SIGN.

    IF       KBWDT-LOW IS INITIAL AND     KBWDT-HIGH IS INITIAL.
    ELSE.
      APPEND KBWDT.
    ENDIF.
  ENDIF.
ENDFORM.                    "AKTYEAR

*----------------------------------------------------------------------*
* FORM REPORT_SELECTIONS
* Selektions-Deckblatt ausgeben
*----------------------------------------------------------------------*
FORM REPORT_SELECTIONS.
  IF NOT DDEST5 IS INITIAL.
    IF SY-REPI2 IS INITIAL.
      SY-REPI2 = SY-REPID.
    ENDIF.

    CALL FUNCTION 'PRINT_SELECTIONS'
      EXPORTING
        RNAME     = SY-REPI2
        RVARIANTE = SY-SLSET
        MODE      = 'TABLE'
      TABLES
        INFOTAB   = INFO.

    CLEAR PLIST.
    PLIST(8)   = ABSTITAG.

    IF PRINT IS INITIAL.
      NEW-PAGE
        LINE-SIZE               132.
    ELSE.
      NEW-PAGE
        PRINT ON
        LINE-SIZE               132
        DESTINATION             DDEST5
        LIST NAME               PLIST
        IMMEDIATELY             ' '
        NEW LIST IDENTIFICATION 'X'
        KEEP IN SPOOL           'X'
        LIST DATASET            'F130K0'
        NO DIALOG.
    ENDIF.

    WRITE: / SY-TITLE.

    IF NOT G_SCMA IS INITIAL AND NOT SYST-SPONO IS INITIAL.
      LOOP AT GT_SPONO INTO WA_SPONO
        WHERE SPOOLID = SYST-SPONO.
      ENDLOOP.
      IF SY-SUBRC NE 0.
        CLEAR WA_SPONO.
        WA_SPONO-SPOOLID         = SYST-SPONO.
        WA_SPONO-SPOOLTXT(6)     = SYST-PRDSN.
        WA_SPONO-SPOOLTXT+6(4)   = SYST-PDEST.
        WA_SPONO-SPOOLTXT+10(12) = SYST-PLIST.
        APPEND WA_SPONO TO GT_SPONO.
      ENDIF.
    ENDIF.

    LOOP AT INFO.
      IF NOT INFO-LINE IS INITIAL.
        WRITE: / INFO-LINE.
      ENDIF.
    ENDLOOP.

    IF NOT PRINT IS INITIAL.
      NEW-PAGE
        PRINT OFF.
    ENDIF.
  ENDIF.
ENDFORM.                    "REPORT_SELECTIONS

*----------------------------------------------------------------------*
* FORM SORT_FELDER
*----------------------------------------------------------------------*
* Parameter SATZ bestimmt ob Korrespondenz- oder Postensortierung
*                            (K oder P)
* Parameter ART  bestimmt ob bei Korrespondenzsortierung Konten oder
*                            Belegdaten (K)
*                bestimmt ob bei Postensortierung den Zähler (1)
*----------------------------------------------------------------------*
FORM SORT_FELDER USING SATZ ART.
  CASE SATZ.
    WHEN 'K'.
      CASE ART.
        WHEN 'K'.
          IF NOT SAVE_SORTVK IS INITIAL.
            SELECT SINGLE * FROM T021M
              WHERE PROGN = 'RFKORD* '
              AND   ANWND = 'KORK'
              AND   SRVAR = SAVE_SORTVK.
            HLP_T021M_K = T021M.
            IF SY-SUBRC NE 0.
              IF NOT G_SCMA IS INITIAL.
                PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '832' SAVE_SORTVK
                                             ' ' ' ' ' '.
              ENDIF.
              MESSAGE E832 WITH SAVE_SORTVK.
            ENDIF.
*         ELSE.
**          message
          ENDIF.
      ENDCASE.
    WHEN 'P'.
      CASE ART.
        WHEN '1'.
          IF NOT SAVE_SORTVP IS INITIAL.
            SELECT SINGLE * FROM T021M
              WHERE PROGN = 'RFKORD* '
              AND   ANWND = 'KORP'
              AND   SRVAR = SAVE_SORTVP.
            HLP_T021M_P = T021M.
            IF SY-SUBRC NE 0.
              IF NOT G_SCMA IS INITIAL.
                PERFORM LOG_ALMSG_VAR  USING 'FB' 'E' '833' SAVE_SORTVP
                                             ' ' ' ' ' '.
              ENDIF.
              MESSAGE E833 WITH SAVE_SORTVP.
            ENDIF.
*         ELSE.
**          message
          ENDIF.
      ENDCASE.
  ENDCASE.
ENDFORM.                    "SORT_FELDER

*----------------------------------------------------------------------*
* FORM SORTIERUNG
*----------------------------------------------------------------------*
* Parameter SATZ bestimmt ob Korrespondenz- oder Postensortierung
*                            (K oder P)
* Parameter ART  bestimmt ob bei Korrespondenzsortierung Konten (K)
*                bestimmt ob bei Postensortierung den Zähler (1)
* Parameter XCPD bestimmt ob bei Korrespondenzsortierung CPD-Konten
*                            zulässig (' ' oder X)
*----------------------------------------------------------------------*
FORM SORTIERUNG USING SATZ ART XCPD.
  CLEAR SORTK1.
  CLEAR SORTK2.
  CLEAR SORTK3.
  CLEAR SORTK4.
  CLEAR SORTK5.
  CLEAR SORTE1.
  CLEAR SORTE2.
  CLEAR SORTE3.
  CLEAR SORTE4.
  CLEAR SORTE5.
  CLEAR RF140V.
  CLEAR RF140W.

  CASE SATZ.
    WHEN 'K'.
      IF NOT SAVE_SORTVK IS INITIAL.
        CASE ART.
          WHEN 'K'.
            PERFORM FILL_RF140V USING XCPD.
        ENDCASE.
        T021M = HLP_T021M_K.
        DO 5 TIMES.
          CASE SY-INDEX.
            WHEN 1.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM1
                T021M-FELD1 T021M-OFFS1 T021M-LENG1 SORTK1.
            WHEN 2.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM2
                T021M-FELD2 T021M-OFFS2 T021M-LENG2 SORTK2.
            WHEN 3.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM3
                T021M-FELD3 T021M-OFFS3 T021M-LENG3 SORTK3.
            WHEN 4.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM4
                T021M-FELD4 T021M-OFFS4 T021M-LENG4 SORTK4.
            WHEN 5.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM5
                T021M-FELD5 T021M-OFFS5 T021M-LENG5 SORTK5.
          ENDCASE.
        ENDDO.
      ENDIF.
    WHEN 'P'.
      IF  NOT SAVE_SORTVP  IS INITIAL
      AND ART = '1'.
        PERFORM FILL_RF140W.
        T021M = HLP_T021M_P.
        DO 5 TIMES.
          CASE SY-INDEX.
            WHEN 1.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM1
                T021M-FELD1 T021M-OFFS1 T021M-LENG1 SORTE1.
            WHEN 2.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM2
                T021M-FELD2 T021M-OFFS2 T021M-LENG2 SORTE2.
            WHEN 3.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM3
                T021M-FELD3 T021M-OFFS3 T021M-LENG3 SORTE3.
            WHEN 4.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM4
                T021M-FELD4 T021M-OFFS4 T021M-LENG4 SORTE4.
            WHEN 5.
              PERFORM SORTIERUNG_ASSIGN USING T021M-TNAM5
                T021M-FELD5 T021M-OFFS5 T021M-LENG5 SORTE5.
          ENDCASE.
        ENDDO.
      ENDIF.
  ENDCASE.
ENDFORM.                    "SORTIERUNG

*----------------------------------------------------------------------*
* FORM SORTIERUNG_ASSIGN
*----------------------------------------------------------------------*
FORM SORTIERUNG_ASSIGN USING TNAM FELD OFFS LENG SORT.

  FIELD-SYMBOLS <FELD>.                "Inhalt des Sortierfeldes
  DATA UP_FELD(21) TYPE C.             "Name des Sortierfeldes aus T021M
  DATA L_DESCRIBE TYPE REF TO CL_ABAP_TYPEDESCR.            "N1276476

  UP_FELD    = TNAM.                   "REGUH oder REGUP
  UP_FELD+10 = '-'.
  UP_FELD+11 = FELD.                   "UZAWE,ZPST2,XBLNR etc.
  CONDENSE UP_FELD NO-GAPS.
  ASSIGN TABLE FIELD (UP_FELD) TO <FELD>.
  CLEAR SORT.                          "Sortierfeld nur füllen, wenn
  L_DESCRIBE = CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA( <FELD> ). "N1276476
  IF NOT L_DESCRIBE->TYPE_KIND EQ 'P'.                      "N1276476
    CHECK LENG NE 0.                     "T021M-Eintrag nicht leer ist
    CHECK <FELD> IS ASSIGNED.                               "N1585201
    ASSIGN <FELD>+OFFS(LENG) TO <FELD>.
  ENDIF.                                                    "N1276476
  CHECK <FELD> IS ASSIGNED.                                 "N1585201
  SORT = <FELD>.

ENDFORM.                    "SORTIERUNG_ASSIGN

*-----------------------------------------------------------------------
*       FORM FILL_RF140V
*-----------------------------------------------------------------------




FORM FILL_RF140V USING XCPD.
  MOVE-CORRESPONDING LFA1 TO RF140V.
  IF NOT KONZVER IS INITIAL AND P_XBUKR IS INITIAL.
    IF G_KBUKR1 NE GT_KBUKR-LOW.
      G_KBUKR1 = GT_KBUKR-LOW.
      READ TABLE GT_LFB1_KBUKR WITH KEY
                                         LIFNR = LFA1-LIFNR
                                         BUKRS = GT_KBUKR-LOW
                                                BINARY SEARCH.
      MOVE-CORRESPONDING GT_LFB1_KBUKR TO RF140V.
    ENDIF.
  ELSE.
    MOVE-CORRESPONDING LFB1 TO RF140V.
  ENDIF.
  IF NOT LFA1-XCPDK IS INITIAL.
    IF NOT XCPD IS INITIAL.
      CLEAR RF140V-ANRED.
      CLEAR RF140V-NAME1.
      CLEAR RF140V-NAME2.
      CLEAR RF140V-NAME3.
      CLEAR RF140V-NAME4.
      MOVE-CORRESPONDING HBSIKCPD TO RF140V.
      IF HBSIKCPD-PSTL2 IS INITIAL.
        RF140V-HPSTL = HBSIKCPD-PSTLZ.
      ELSE.
        RF140V-HPSTL = HBSIKCPD-PSTL2.
      ENDIF.
    ENDIF.
  ELSE.
    IF LFA1-PSTL2 IS INITIAL.
      RF140V-HPSTL = LFA1-PSTLZ.
    ELSE.
      RF140V-HPSTL = LFA1-PSTL2.
    ENDIF.
  ENDIF.
  RF140V-KOART = 'K'.
  RF140V-KONTO = LFA1-LIFNR.
  RF140V-KTOGR = LFA1-KTOKK.
  RF140V-KTOZE = LFB1-LNRZE.
ENDFORM.                    "FILL_RF140V

*-----------------------------------------------------------------------
*       FORM FILL_RF140W
*-----------------------------------------------------------------------
FORM FILL_RF140W.
  MOVE-CORRESPONDING HBSIKH TO RF140W.
  IF NOT HBSIKH-XBLNR IS INITIAL.
    RF140W-HBELN = HBSIKH-XBLNR.
  ELSE.
    RF140W-HBELN = HBSIKH-BELNR.
  ENDIF.
  RF140W-KONTO = HBSIKH-LIFNR.
ENDFORM.                    "FILL_RF140W

*---------------------------------------------------------------------*
*       FORM CURRENCY_GET_SUBSEQUENT
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM CURRENCY_GET_SUBSEQUENT USING    IDATE     LIKE SY-DATUM
                                      IBUKRS    LIKE BKPF-BUKRS
                             CHANGING CWAERS    LIKE BKPF-WAERS.
*                                     csubc     like xsubc.
  CHECK ALWCHECK = 'X'.
  DATA:  NEW_WAERS LIKE BSIK-WAERS.
*    clear: csubc.
  CALL FUNCTION 'CURRENCY_GET_SUBSEQUENT'
    EXPORTING
      CURRENCY     = CWAERS
      PROCESS      = 'SAPF130'
      DATE         = IDATE
      BUKRS        = IBUKRS
    IMPORTING
      CURRENCY_NEW = NEW_WAERS.
  IF NEW_WAERS NE CWAERS.
    CWAERS = NEW_WAERS.
*         csubc = 'X'.
  ENDIF.
ENDFORM.                    "CURRENCY_GET_SUBSEQUENT

*---------------------------------------------------------------------*
*       FORM CURR_DOCUMENT_CONVERT_BSIK
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM CURR_DOCUMENT_CONVERT_BSIK USING    IDATE    LIKE SY-DATUM
                                         IWAERS   LIKE BKPF-WAERS
                                         IHWAER   LIKE BKPF-WAERS
                                         EWAERS   LIKE BKPF-WAERS
                                CHANGING CBSIK    STRUCTURE BSIK.

  DESCRIBE TABLE FIELDLIST_BSIK LINES FLDLINES.
  IF FLDLINES IS INITIAL.
    CLEAR   XDFIES.
    REFRESH XDFIES.
    CALL FUNCTION 'DDIF_FIELDINFO_GET'
      EXPORTING
        TABNAME        = 'BSIK'
      TABLES
        DFIES_TAB      = XDFIES
      EXCEPTIONS
        NOT_FOUND      = 1
        INTERNAL_ERROR = 2
        OTHERS         = 3.
    LOOP AT XDFIES.
      IF  XDFIES-DATATYPE = 'CURR'
      AND XDFIES-REFTABLE = 'BSIK'
      AND XDFIES-REFFIELD = 'WAERS'.
        FIELDLIST_BSIK-NAME = XDFIES-FIELDNAME.
        APPEND FIELDLIST_BSIK.
      ENDIF.
    ENDLOOP.
  ENDIF.

  CALL FUNCTION 'CURRENCY_DOCUMENT_CONVERT'
    EXPORTING
      FROM_CURRENCY   = IWAERS
      TO_CURRENCY     = EWAERS
      LOCAL_CURRENCY  = IHWAER
      DATE            = IDATE
      CONVERSION_MODE = 'O'
    TABLES
      FIELDLIST       = FIELDLIST_BSIK
    CHANGING
      LINE            = CBSIK
    EXCEPTIONS
      OTHERS          = 5.
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    "CURR_DOCUMENT_CONVERT_BSIK

*---------------------------------------------------------------------*
*       FORM CONVERT_FOREIGN_TO_FOREIGN_CUR
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM CONVERT_FOREIGN_TO_FOREIGN_CUR USING    IDATE    LIKE SY-DATUM
                                             IWAERS   LIKE BKPF-WAERS
                                             IHWAER   LIKE BKPF-WAERS
                                             EWAERS   LIKE BKPF-WAERS
                                    CHANGING CAMNT   LIKE BSEG-WRBTR.

  CALL FUNCTION 'CONVERT_FOREIGN_TO_FOREIGN_CUR'
    EXPORTING
      DATE            = IDATE
      FROM_AMOUNT     = CAMNT
      FROM_CURRENCY   = IWAERS
      TO_CURRENCY     = EWAERS
      LOCAL_CURRENCY  = IHWAER
      CONVERSION_MODE = 'X'
    IMPORTING
      TO_AMOUNT       = CAMNT.
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    "CONVERT_FOREIGN_TO_FOREIGN_CUR

*---------------------------------------------------------------------*
*       FORM CURRENCY_CHECK_FOR_PROCESS
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM CURRENCY_CHECK_FOR_PROCESS.
  CLEAR   ALWLINES.
  CLEAR   ALWCHECK.
  CLEAR   XALW_BUKRS.
  CLEAR   ALW_BUKRS.
  REFRESH ALW_BUKRS.
  CALL FUNCTION 'CURRENCY_CHECK_FOR_PROCESS'
    EXPORTING
      PROCESS                = 'SAPF130'
    IMPORTING
      ALL_BUKRS              = XALW_BUKRS
    TABLES
      T_BUKRS                = ALW_BUKRS
    EXCEPTIONS
      PROCESS_NOT_MAINTAINED = 1
      OTHERS                 = 2.
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ELSE.
    IF XALW_BUKRS IS INITIAL.
      DESCRIBE TABLE ALW_BUKRS LINES ALWLINES.
    ELSE.
      ALWCHECK = 'X'.
    ENDIF.
  ENDIF.
ENDFORM.                    "CURRENCY_CHECK_FOR_PROCESS

*&--------------------------------------------------------------------*
*&       FORM schedman_check                                          *
*&--------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM SCHEDMAN_CHECK.
  CALL FUNCTION 'FUNCTION_EXISTS'
    EXPORTING
      FUNCNAME           = 'SCMA_JOB_STARTED_FROM_SCMA'
*     IMPORTING
*     GROUP              =
*     INCLUDE            =
*     NAMESPACE          =
*     STR_AREA           =
    EXCEPTIONS
      FUNCTION_NOT_EXIST = 1
      OTHERS             = 2.

  IF SY-SUBRC = 0.
    CALL FUNCTION 'SCMA_JOB_STARTED_FROM_SCMA'
      EXPORTING
        BEFORE_INIT = 'X'
        WF_WITEM    = WF_WITEM
      IMPORTING
        E_SCMA      = G_SCMA.
*       E_WF   =
*       E_JOB  =
  ENDIF.
ENDFORM.                    "schedman_check

*&---------------------------------------------------------------------*
*&       FORM schedman_start_stop                                      *
*&---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  icommand                                                      *
*---------------------------------------------------------------------*
FORM SCHEDMAN_START_STOP USING ICOMMAND TYPE C.

  STATICS: LS_KEY_STATIC LIKE SCHEDMAN_KEY.

  DATA: GS_KEY      LIKE SCHEDMAN_KEY.

  DATA: LD_WORKLIST_FLAG(1).
  DATA: LS_DETAIL   LIKE SCHEDMAN_DETAIL_USER.
  DATA: LT_SELKRIT  LIKE SCHEDMAN_SELKRIT OCCURS 0 WITH HEADER LINE.
  DATA: LT_PARAM    LIKE SCHEDMAN_SELKRIT OCCURS 0 WITH HEADER LINE.
  DATA: LS_WITEM    LIKE SCMA_WITEM.
  DATA: LS_SCMA_EVENT LIKE SCMA_EVENT.
  DATA: LS_EXT              LIKE SCHEDMAN_EXT.
  DATA: LS_MESSAGE LIKE SCHEDMAN_MESSAGE,
        LD_OBJECTS LIKE SMMAIN-NR_OF_OBJECTS,
        LD_APLSTAT LIKE SMMAIN-APLSTAT.

  DATA: LT_LOG_HANDLE TYPE  BAL_T_LOGH.

  INCLUDE SCHEDMAN_EVENTS.                      " events for workflow

* muss in scmatasks
  LS_DETAIL-REPID       = 'SAPF130K'.           "sy-repid.
  LS_DETAIL-VARIANTE    = SY-SLSET.            "<<die variante
  LS_DETAIL-ACTIVITY    = '16'.
  LS_DETAIL-APPLICATION = 'FI-AP'.

* save some select-options
  CLEAR LT_SELKRIT.
  LT_SELKRIT-STRUCTURE = 'LFA1'.
  LT_SELKRIT-FIELD     = 'LIFNR'.
  LOOP AT KD_LIFNR.
    MOVE-CORRESPONDING KD_LIFNR TO LT_SELKRIT.
    LT_SELKRIT-OPTIO = KD_LIFNR-OPTION.
    APPEND LT_SELKRIT.
  ENDLOOP.

  CLEAR LT_SELKRIT.
  LT_SELKRIT-STRUCTURE = 'BKPF'.
  LT_SELKRIT-FIELD     = 'BUKRS'.
  LOOP AT KD_BUKRS.
    MOVE-CORRESPONDING KD_BUKRS TO LT_SELKRIT.
    LT_SELKRIT-OPTIO = KD_BUKRS-OPTION.
    APPEND LT_SELKRIT.
  ENDLOOP.

  LT_PARAM-ENTRY     = 1.
  LT_PARAM-OPTIO     = 'EQ'.
  LT_PARAM-STRUCTURE = 'RFPDO'.
  LT_PARAM-FIELD     = 'F130STAG'.
  LT_PARAM-LOW       = ABSTITAG.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RF130'.
  LT_PARAM-FIELD     = 'XKRED'.
  LT_PARAM-LOW       = NORMKRE.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RF130'.
  LT_PARAM-FIELD     = 'XZEFI'.
  LT_PARAM-LOW       = ZENTFIL.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RF130'.
  LT_PARAM-FIELD     = 'XCPDD'.
  LT_PARAM-LOW       = CPDKONTO.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RF130'.
  LT_PARAM-FIELD     = 'ABWZE'.
  LT_PARAM-LOW       = ABWZENT.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RFPDO'.
  LT_PARAM-FIELD     = 'DOPOKONZ'.
  LT_PARAM-LOW       = KONZVER.
  APPEND LT_PARAM.

  LT_PARAM-STRUCTURE = 'RF022'.
  LT_PARAM-FIELD     = 'XBUKR'.
  LT_PARAM-LOW       = P_XBUKR.
  APPEND LT_PARAM.

  LS_WITEM-WF_WITEM = WF_WITEM.
  LS_WITEM-WF_WLIST = WF_WLIST.
*
  LS_SCMA_EVENT-WF_WITEM = WF_WITEM.
  LS_SCMA_EVENT-WF_OKEY  = WF_OKEY.
  IF G_E_MSG = SPACE.
    LS_SCMA_EVENT-WF_EVENT = CS_WF_EVENTS-FINISHED.
  ELSE.
    LS_SCMA_EVENT-WF_EVENT = CS_WF_EVENTS-ERROR.
  ENDIF.

  IF ICOMMAND = 'START'.
*   clear ls_witem.
*   ls_witem-wf_witem = wf_witem.
*   ls_witem-wf_wlist = wf_wlist.

    CALL FUNCTION 'KPEP_MONI_INIT_RECORD'
      EXPORTING
        LS_DETAIL  = LS_DETAIL
        LS_WITEM   = LS_WITEM
*       LS_APPL    =
*       LD_WORKLIST_FLAG = ' '
      IMPORTING
        LS_KEY     = LS_KEY_STATIC
      TABLES
        LT_SELKRIT = LT_SELKRIT
        LT_PARAM   = LT_PARAM.
  ELSEIF ICOMMAND = 'STOP'.
    LD_APLSTAT  = '0'.
    IF G_E_MSG = 'X'.
      LD_APLSTAT  = '4'.    "set status for schedman
      IF SY-BATCH = 'X'.
        MESSAGE S348(SY).
      ENDIF.
    ENDIF. "error occurred
*   ls_scma_event-wf_event = 'FINISHED'.
*   ls_scma_event-wf_witem = wf_witem.
*   ls_scma_event-wf_okey  = wf_okey.
    LS_MESSAGE-LOG_HANDLE = G_LOG_HANDLE.

* save messages
    APPEND G_LOG_HANDLE TO LT_LOG_HANDLE.
    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING
*       I_IN_UPDATE_TASK =
        I_SAVE_ALL       = ' '
        I_T_LOG_HANDLE   = LT_LOG_HANDLE
      EXCEPTIONS
        LOG_NOT_FOUND    = 1
        SAVE_NOT_ALLOWED = 2
        NUMBERING_ERROR  = 3
        OTHERS           = 4.

    IF SY-SUBRC = 2.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ELSEIF SY-SUBRC > 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    CALL FUNCTION 'KPEP_MONI_CLOSE_RECORD'
      EXPORTING
        LS_KEY        = LS_KEY_STATIC
        LS_MESSAGE    = LS_MESSAGE
*       LD_OBJECTS    =
*       LS_EXT        =
*       LS_RL         =
        LS_SCMA_EVENT = LS_SCMA_EVENT
      TABLES
        LT_SPOOL      = GT_SPONO
      CHANGING
        LD_APLSTAT    = LD_APLSTAT
      EXCEPTIONS
*       NO_ID_GIVEN   = 1
        OTHERS        = 0.


  ENDIF.
  COMMIT WORK.

ENDFORM.                    "schedman_start_stop

*&--------------------------------------------------------------------*
*&      FORM LOG_ALMSG_init                                           *
*&--------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM LOG_ALMSG_INIT.
  DATA: L_S_LOG TYPE BAL_S_LOG.

  CLEAR L_S_LOG.
  L_S_LOG-ALDATE = SY-DATLO.
  L_S_LOG-ALTIME = SY-TIMLO.
  L_S_LOG-ALUSER = SY-UNAME.
  L_S_LOG-ALPROG = 'SAPF130K'.
  L_S_LOG-OBJECT = 'FIAP'.
  L_S_LOG-SUBOBJECT = 'FIAP_F130'.

  CALL FUNCTION 'BAL_LOG_CREATE'
    EXPORTING
      I_S_LOG                 = L_S_LOG
    IMPORTING
      E_LOG_HANDLE            = G_LOG_HANDLE
    EXCEPTIONS
      LOG_HEADER_INCONSISTENT = 1
      OTHERS                  = 2.
  IF SY-SUBRC <> 0.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG.
    ENDIF.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    "LOG_ALMSG_init

*&---------------------------------------------------------------------*
*&       FORM log_almsg_var                                            *
*&---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM LOG_ALMSG_VAR  USING I_MSGID
                          I_MSGTY
                          I_MSGNO
                          I_MSGV1
                          I_MSGV2
                          I_MSGV3
                          I_MSGV4.

  SY-MSGID = I_MSGID.
  SY-MSGTY = I_MSGTY.
  SY-MSGNO = I_MSGNO.
  SY-MSGV1 = I_MSGV1.
  SY-MSGV2 = I_MSGV2.
  SY-MSGV3 = I_MSGV3.
  SY-MSGV4 = I_MSGV4.

  PERFORM LOG_ALMSG.

  CLEAR SY-MSGID.
  CLEAR SY-MSGTY.
  CLEAR SY-MSGNO.
  CLEAR SY-MSGV1.
  CLEAR SY-MSGV2.
  CLEAR SY-MSGV3.
  CLEAR SY-MSGV4.

  IF I_MSGTY = 'X'
  OR I_MSGTY = 'A'
  OR I_MSGTY = 'E'.
    PERFORM SCHEDMAN_START_STOP USING 'STOP'.
  ENDIF.
ENDFORM.                    "LOG_almsg_var

*&---------------------------------------------------------------------*
*&       FORM log_almsg                                                *
*&---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM LOG_ALMSG.

  DATA: I_PROBCLASS TYPE BAL_S_MSG-PROBCLASS,
        L_S_MSG     TYPE BAL_S_MSG.
* entry check
  CHECK SY-MSGNO NE 0.
  CHECK SY-MSGID NE SPACE.
* define data of message for Application Log
  L_S_MSG-MSGTY     = SY-MSGTY.
  L_S_MSG-MSGID     = SY-MSGID.
  L_S_MSG-MSGNO     = SY-MSGNO.
  L_S_MSG-MSGV1     = SY-MSGV1.
  L_S_MSG-MSGV2     = SY-MSGV2.
  L_S_MSG-MSGV3     = SY-MSGV3.
  L_S_MSG-MSGV4     = SY-MSGV4.

  CASE SY-MSGTY.
    WHEN MSGTY_X.
      I_PROBCLASS = PROBCLASS_VERY_HIGH.  G_E_MSG = 'X'.
    WHEN MSGTY_A.
      I_PROBCLASS = PROBCLASS_VERY_HIGH.  G_E_MSG = 'X'.
    WHEN MSGTY_E.
      I_PROBCLASS = PROBCLASS_HIGH.       G_E_MSG = 'X'.
    WHEN MSGTY_W.
      I_PROBCLASS = PROBCLASS_MEDIUM.
    WHEN MSGTY_I.
      I_PROBCLASS = PROBCLASS_LOW.
    WHEN MSGTY_S.
      I_PROBCLASS = PROBCLASS_LOW.
    WHEN MSGTY_NONE.
      I_PROBCLASS = PROBCLASS_NONE.
  ENDCASE.
* bis hier temporär
  L_S_MSG-PROBCLASS = I_PROBCLASS.
* add this message to log file

  CALL FUNCTION 'BAL_LOG_MSG_ADD'
    EXPORTING
      I_LOG_HANDLE  = G_LOG_HANDLE
      I_S_MSG       = L_S_MSG
*   IMPORTING
*     E_S_MSG_HANDLE            =
*     E_MSG_WAS_LOGGED          =
*     E_MSG_WAS_DISPLAYED       =
    EXCEPTIONS
      LOG_NOT_FOUND = 1
*     MSG_INCONSISTENT          = 2
*     LOG_IS_FULL   = 3
      OTHERS        = 4.

  IF SY-SUBRC <> 0.
    IF NOT G_SCMA IS INITIAL.
      PERFORM LOG_ALMSG.
    ENDIF.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    "LOG_almsg

*&---------------------------------------------------------------------*
*&      Form  FILL_ITCFX
*&---------------------------------------------------------------------*
*       for fax cover sheet. Created by note 1119965.
*----------------------------------------------------------------------*

FORM FILL_ITCFX .
*  select single * from lfa1 where lifnr eq bsik-filkd.
*  if sy-subrc eq 0.
*    select single * from adrc where addrnumber eq lfa1-adrnr.
*    if sy-subrc eq 0.
*      itcfx-rstreet  = adrc-str_suppl1.
*    endif.
*  endif.
  ITCFX-RTITLE     = DKADR-ANRED.
  ITCFX-RNAME1     = DKADR-NAME1.
  ITCFX-RNAME2     = DKADR-NAME2.
  ITCFX-RNAME3     = DKADR-NAME3.
  ITCFX-RNAME4     = DKADR-NAME4.
  ITCFX-RPOCODE    = DKADR-PSTLZ.
  ITCFX-RCITY1     = DKADR-ORT01.
  ITCFX-RCITY2     = DKADR-ORT02.
  ITCFX-RPOCODE2   = DKADR-PSTL2.
  ITCFX-RPOBOX     = DKADR-PFACH.
  ITCFX-RPOPLACE   = DKADR-PFORT.
  ITCFX-RSTREET    = DKADR-STRAS.
  ITCFX-RCOUNTRY   = DKADR-LAND1.
  ITCFX-RREGIO     = DKADR-REGIO.
  ITCFX-RLANGU     = SAVE_LANGU.
  ITCFX-RHOMECNTRY = DKADR-INLND.
  ITCFX-RLINES     = '9'.
  ITCFX-RCTITLE    = SPACE.
  ITCFX-RCFNAME    = SPACE.
  ITCFX-RCLNAME    = SPACE.
  ITCFX-RCNAME1    = FINAA-NAMEP.
  ITCFX-RCNAME2    = SPACE.
  ITCFX-RCDEPTM    = FINAA-ABTEI.
  ITCFX-RCFAXNR    = FINAA-TDTELENUM.
  ITCFX-STITLE     = SADR-ANRED.
  ITCFX-SNAME1     = SADR-NAME1.
  ITCFX-SNAME2     = SADR-NAME2.
  ITCFX-SNAME3     = SADR-NAME3.
  ITCFX-SNAME4     = SADR-NAME4.
  ITCFX-SPOCODE    = SADR-PSTLZ.
  ITCFX-SCITY1     = SADR-ORT01.
  ITCFX-SCITY2     = SADR-ORT02.
  ITCFX-SPOCODE2   = SADR-PSTL2.
  ITCFX-SPOBOX     = SADR-PFACH.
  ITCFX-SPOPLACE   = SADR-PFORT.
  ITCFX-SSTREET    = SADR-STRAS.
  ITCFX-SCOUNTRY   = SADR-LAND1.
  ITCFX-SREGIO     = SADR-REGIO.
  ITCFX-SLINES     = '9'.
  ITCFX-SCTITLE    =  FSABE-SALUT.
  ITCFX-SCFNAME    =  FSABE-FNAME.
  ITCFX-SCLNAME    =  FSABE-LNAME.
  ITCFX-SCNAME1    =  FSABE-NAMP1.
  ITCFX-SCNAME2    =  FSABE-NAMP2.
  ITCFX-SCDEPTM    =  FSABE-ABTEI.
  ITCFX-SCCOSTC    =  FSABE-KOSTL.
  ITCFX-SCROOMN    =  FSABE-ROOMN.
  ITCFX-SCBUILD    =  FSABE-BUILD.
  CONCATENATE FSABE-TELF1 FSABE-TEL_EXTEN1
              INTO ITCFX-SCPHONENR1.
  CONCATENATE FSABE-TELF2 FSABE-TEL_EXTEN2
              INTO ITCFX-SCPHONENR2 .
  CONCATENATE FSABE-TELFX FSABE-FAX_EXTENS
              INTO ITCFX-SCFAXNR.
  ITCFX-HEADER     =  T001G-TXTKO.
  ITCFX-FOOTER     =  T001G-TXTFU.
  ITCFX-SIGNATURE  =  T001G-TXTUN.
  ITCFX-TDID       =  T001G-TTXID.
  ITCFX-TDLANGU    =  T001-SPRAS.
  ITCFX-SUBJECT    =  SPACE.

ENDFORM.                    " FILL_ITCFX

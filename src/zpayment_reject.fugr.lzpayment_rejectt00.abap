*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPAYMENT_REJECT.................................*
DATA:  BEGIN OF STATUS_ZPAYMENT_REJECT               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZPAYMENT_REJECT               .
CONTROLS: TCTRL_ZPAYMENT_REJECT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZPAYMENT_REJECT               .
TABLES: ZPAYMENT_REJECT                .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .

*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPAYMENT........................................*
DATA:  BEGIN OF STATUS_ZPAYMENT                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZPAYMENT                      .
CONTROLS: TCTRL_ZPAYMENT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZPAYMENT                      .
TABLES: ZPAYMENT                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .

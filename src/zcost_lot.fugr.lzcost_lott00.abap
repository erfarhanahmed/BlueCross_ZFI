*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZCOST_LOT.......................................*
DATA:  BEGIN OF STATUS_ZCOST_LOT                     .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZCOST_LOT                     .
CONTROLS: TCTRL_ZCOST_LOT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZCOST_LOT                     .
TABLES: ZCOST_LOT                      .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .

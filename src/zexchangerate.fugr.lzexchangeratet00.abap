*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEXCHANGERATE...................................*
DATA:  BEGIN OF STATUS_ZEXCHANGERATE                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEXCHANGERATE                 .
CONTROLS: TCTRL_ZEXCHANGERATE
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZEXCHANGERATE                 .
TABLES: ZEXCHANGERATE                  .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .

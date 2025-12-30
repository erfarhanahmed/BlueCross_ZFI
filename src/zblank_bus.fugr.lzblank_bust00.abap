*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZBLANK_BUS......................................*
DATA:  BEGIN OF STATUS_ZBLANK_BUS                    .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZBLANK_BUS                    .
CONTROLS: TCTRL_ZBLANK_BUS
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZBLANK_BUS                    .
TABLES: ZBLANK_BUS                     .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .

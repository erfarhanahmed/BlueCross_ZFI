"Name: \PR:SAPFF001\FO:BELEGNUMMER_VERGEBEN\SE:END\EI
ENHANCEMENT 0 ZF43_DMS_GOS.

*----------------------------------------------------------------------*
* Project      : Bluecross DMS
* Request	     : BCDK925304
* Requested by : Vaibhav
* Date         : 27.11.2019
*----------------------------------------------------------------------*
* Short description of the program:
*    - To activate GOS for F-43, F-02 and FB01.
*----------------------------------------------------------------------*

*& Begin of insertion
   IF sy-tcode EQ 'FB01' AND sy-ucomm EQ 'BU'.
     DATA: t_ZDMS_GOS TYPE STANDARD TABLE OF ZDMS_GOS.
     FIELD-SYMBOLS:<fs> LIKE LINE OF t_ZDMS_GOS.
     DATA: lv_key   TYPE string.

     CONCATENATE bkpf-bukrs bkpf-belnr bkpf-gjahr INTO lv_key.
     CONDENSE lv_key.

     SELECT *
       FROM zdms_gos
       INTO TABLE t_zdms_gos
      WHERE doc_key EQ 'FIDMS'
        AND zdate   EQ sy-datum.
       IF sy-subrc EQ 0.
         DATA(lt_zdms_gos) = t_zdms_gos.
         LOOP AT t_zdms_gos ASSIGNING <fs>.
           <fs>-doc_key = lv_key.
         ENDLOOP.
         DELETE zdms_gos FROM TABLE lt_zdms_gos.
         IF sy-subrc EQ 0.
         COMMIT WORK AND WAIT.
         ENDIF.
         MODIFY zdms_gos FROM TABLE t_zdms_gos.
         IF sy-subrc EQ 0.
           COMMIT WORK AND WAIT.
         ENDIF.
       ENDIF.
     ENDIF.
*& End of insertion

ENDENHANCEMENT.

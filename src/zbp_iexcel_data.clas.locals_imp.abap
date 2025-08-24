CLASS lhc_XLData DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR XLData RESULT result.

    METHODS processData FOR MODIFY
      IMPORTING keys FOR ACTION XLData~processData RESULT result.

ENDCLASS.

CLASS lhc_XLData IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD processData.


"Read the data to be modified
    READ ENTITIES OF ziexcel_user IN LOCAL MODE
    ENTITY XLData FIELDS ( GrQuantity PoItem PoNumber )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_excel_data).

    "Update File Status
    LOOP AT lt_excel_data INTO DATA(ls_excel_data).



" Validate with STandard CDS - API
" IF Error

    APPEND VALUE #( %tky = ls_excel_data-%tky ) TO failed-xldata.

        " Report error message and highlight the PoNumber field in UI
        APPEND VALUE #( %tky = ls_excel_data-%tky
                         %state_area         = 'VALIDATE_PO'
                        %msg = new_message_with_text(
                                                       text = 'Invalid PO '
                                                       severity = if_abap_behv_message=>severity-error )
                        %element-PoNumber = if_abap_behv=>mk-on )

          TO reported-xldata.

    ENDLOOP.



  ENDMETHOD.

ENDCLASS.

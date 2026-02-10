CLASS zcl_buffer9 DEFINITION PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS buffer9
      IMPORTING n         TYPE i
      RETURNING VALUE(result) TYPE i.
  PRIVATE SECTION.
    CLASS-METHODS digit_sum
      IMPORTING n         TYPE i
      RETURNING VALUE(result) TYPE i.
ENDCLASS.

CLASS zcl_buffer9 IMPLEMENTATION.
  METHOD buffer9.
    result = n.
    WHILE digit_sum( result ) <> 9.
      result = result + 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD digit_sum.
    DATA(num) = abs( n ).
    result = 0.
    WHILE num > 0.
      result = result + num MOD 10.
      num = num DIV 10.
    ENDWHILE.
  ENDMETHOD.
ENDCLASS.

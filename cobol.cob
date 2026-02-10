       IDENTIFICATION DIVISION.
       PROGRAM-ID. BUFFER9.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-INPUT       PIC 9(10).
       01 WS-RESULT      PIC 9(10).
       01 WS-DIGIT-SUM   PIC 9(10).
       01 WS-TEMP        PIC 9(10).
       01 WS-DIGIT       PIC 9.
       01 WS-REMAINDER   PIC 9(10).

       PROCEDURE DIVISION.
       BUFFER9-PARA.
           MOVE WS-INPUT TO WS-RESULT.
           PERFORM CALC-DIGIT-SUM.
           PERFORM UNTIL WS-DIGIT-SUM = 9
               ADD 1 TO WS-RESULT
               PERFORM CALC-DIGIT-SUM
           END-PERFORM.
           STOP RUN.

       CALC-DIGIT-SUM.
           MOVE 0 TO WS-DIGIT-SUM.
           MOVE WS-RESULT TO WS-TEMP.
           PERFORM UNTIL WS-TEMP = 0
               DIVIDE WS-TEMP BY 10
                   GIVING WS-TEMP
                   REMAINDER WS-REMAINDER
               ADD WS-REMAINDER TO WS-DIGIT-SUM
           END-PERFORM.

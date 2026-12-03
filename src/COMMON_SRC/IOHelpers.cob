       *> Shared transcript and 1-digit menu helpers extracted from the
       *> main program so new feature work does not keep inflating it.
       PRINT-LINE.
           MOVE FUNCTION TRIM(LINE-TEXT) TO OUTPUT-REC
           DISPLAY FUNCTION TRIM(LINE-TEXT)
           WRITE OUTPUT-REC.

       PRINT-MAJOR-DIVIDER.
           MOVE UI-MAJOR-DIVIDER TO LINE-TEXT
           PERFORM PRINT-ACCENT-LINE.

       PRINT-SECTION-DIVIDER.
           MOVE UI-SECTION-DIVIDER TO LINE-TEXT
           PERFORM PRINT-LINE.

       PRINT-SCREEN-HEADER.
           PERFORM PRINT-MAJOR-DIVIDER
           PERFORM PRINT-CENTERED-ACCENT-TITLE
           PERFORM PRINT-MAJOR-DIVIDER.

       PRINT-CENTERED-ACCENT-TITLE.
           MOVE SPACES TO UI-CENTERED-TITLE
           COMPUTE UI-TITLE-LENGTH = FUNCTION LENGTH(FUNCTION TRIM(UI-TITLE))
           COMPUTE UI-TITLE-START =
               (72 - UI-TITLE-LENGTH) / 2 + 1
           MOVE FUNCTION TRIM(UI-TITLE)
               TO UI-CENTERED-TITLE(UI-TITLE-START:UI-TITLE-LENGTH)
           MOVE FUNCTION TRIM(UI-TITLE) TO OUTPUT-REC
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               DISPLAY UI-COLOR-CYAN UI-CENTERED-TITLE UI-COLOR-RESET
           ELSE
               DISPLAY FUNCTION TRIM(UI-TITLE)
           END-IF
           WRITE OUTPUT-REC.

       PRINT-CENTERED-SUCCESS-LINE.
           MOVE SPACES TO UI-CENTERED-TITLE
           COMPUTE UI-TITLE-LENGTH = FUNCTION LENGTH(FUNCTION TRIM(LINE-TEXT))
           COMPUTE UI-TITLE-START =
               (72 - UI-TITLE-LENGTH) / 2 + 1
           MOVE FUNCTION TRIM(LINE-TEXT)
               TO UI-CENTERED-TITLE(UI-TITLE-START:UI-TITLE-LENGTH)
           MOVE FUNCTION TRIM(LINE-TEXT) TO OUTPUT-REC
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               DISPLAY UI-COLOR-GREEN UI-CENTERED-TITLE UI-COLOR-RESET
           ELSE
               DISPLAY FUNCTION TRIM(LINE-TEXT)
           END-IF
           WRITE OUTPUT-REC.

       PRINT-ACCENT-LINE.
           MOVE FUNCTION TRIM(LINE-TEXT) TO OUTPUT-REC
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               DISPLAY UI-COLOR-CYAN FUNCTION TRIM(LINE-TEXT)
                   UI-COLOR-RESET
           ELSE
               DISPLAY FUNCTION TRIM(LINE-TEXT)
           END-IF
           WRITE OUTPUT-REC.

       PRINT-SUCCESS-LINE.
           MOVE FUNCTION TRIM(LINE-TEXT) TO OUTPUT-REC
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               DISPLAY UI-COLOR-GREEN FUNCTION TRIM(LINE-TEXT)
                   UI-COLOR-RESET
           ELSE
               DISPLAY FUNCTION TRIM(LINE-TEXT)
           END-IF
           WRITE OUTPUT-REC.

       PRINT-ERROR-LINE.
           MOVE FUNCTION TRIM(LINE-TEXT) TO OUTPUT-REC
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               DISPLAY UI-COLOR-RED FUNCTION TRIM(LINE-TEXT)
                   UI-COLOR-RESET
           ELSE
               DISPLAY FUNCTION TRIM(LINE-TEXT)
           END-IF
           WRITE OUTPUT-REC.

       PRINT-WRAPPED-LINE.
           MOVE SPACES TO WRAP-SOURCE
           MOVE FUNCTION TRIM(LINE-TEXT) TO WRAP-SOURCE
           COMPUTE WRAP-LENGTH = FUNCTION LENGTH(FUNCTION TRIM(WRAP-SOURCE))
           MOVE 1 TO WRAP-START

           PERFORM UNTIL WRAP-START > WRAP-LENGTH
               COMPUTE WRAP-REMAINING = WRAP-LENGTH - WRAP-START + 1
               IF WRAP-REMAINING <= 72
                   MOVE SPACES TO LINE-TEXT
                   MOVE WRAP-SOURCE(WRAP-START:WRAP-REMAINING)
                       TO LINE-TEXT
                   PERFORM PRINT-LINE
                   ADD WRAP-REMAINING TO WRAP-START
               ELSE
                   MOVE 72 TO WRAP-SCAN
                   COMPUTE WRAP-POS = WRAP-START + WRAP-SCAN - 1
                   PERFORM UNTIL WRAP-SCAN = 1
                       OR WRAP-SOURCE(WRAP-POS:1) = SPACE
                       SUBTRACT 1 FROM WRAP-SCAN
                       COMPUTE WRAP-POS = WRAP-START + WRAP-SCAN - 1
                   END-PERFORM

                   IF WRAP-SCAN = 1
                       MOVE 72 TO WRAP-CHUNK-LENGTH
                   ELSE
                       COMPUTE WRAP-CHUNK-LENGTH = WRAP-SCAN - 1
                   END-IF

                   MOVE SPACES TO LINE-TEXT
                   MOVE WRAP-SOURCE(WRAP-START:WRAP-CHUNK-LENGTH)
                       TO LINE-TEXT
                   PERFORM PRINT-LINE
                   ADD WRAP-CHUNK-LENGTH TO WRAP-START

                   PERFORM UNTIL WRAP-START > WRAP-LENGTH
                       OR WRAP-SOURCE(WRAP-START:1) NOT = SPACE
                       ADD 1 TO WRAP-START
                   END-PERFORM
               END-IF
           END-PERFORM.

       READ-NEXT-INPUT.
           IF FUNCTION TRIM(RUN-MODE) = "INTERACTIVE"
               ACCEPT INPUT-REC
               SET INPUT-EOF-NO TO TRUE
           ELSE
               READ INPUT-FILE
                   AT END
                       SET INPUT-EOF-YES TO TRUE
                       MOVE " " TO INPUT-REC
                   NOT AT END
                       SET INPUT-EOF-NO TO TRUE
                       IF ECHO-ON
                           MOVE FUNCTION TRIM(INPUT-REC) TO LINE-TEXT
                           PERFORM PRINT-LINE
                       END-IF
               END-READ
           END-IF

           IF INPUT-EOF-NO
               MOVE 0 TO INPUT-PIPE-COUNT
               INSPECT INPUT-REC TALLYING INPUT-PIPE-COUNT FOR ALL "|"
               IF INPUT-PIPE-COUNT > 0
                   MOVE "The | character is not allowed" TO LINE-TEXT
                   PERFORM PRINT-ERROR-LINE
                   MOVE SPACES TO INPUT-REC
               END-IF

               IF PROFILE-EDIT-IS-ACTIVE
                  AND (FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "CANCEL"
                   OR FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "BACK")
                   SET PROFILE-EDIT-WAS-CANCELLED TO TRUE
                   MOVE SPACES TO INPUT-REC
               END-IF
           END-IF.

       GET-MENU-CHOICE.
           PERFORM READ-NEXT-INPUT
           IF INPUT-EOF-YES
               MOVE 0 TO MENU-CHOICE
           ELSE
               IF INPUT-REC(1:1) >= "0" AND INPUT-REC(1:1) <= "9"
                   COMPUTE MENU-CHOICE = FUNCTION NUMVAL(INPUT-REC(1:1))
               ELSE
                   MOVE 0 TO MENU-CHOICE
               END-IF
           END-IF.

       GET-POST-CHOICE.
           PERFORM READ-NEXT-INPUT
           IF INPUT-EOF-YES
               MOVE 0 TO POST-CHOICE
           ELSE
               IF INPUT-REC(1:1) >= "0" AND INPUT-REC(1:1) <= "9"
                   COMPUTE POST-CHOICE = FUNCTION NUMVAL(INPUT-REC(1:1))
               ELSE
                   MOVE 0 TO POST-CHOICE
               END-IF
           END-IF.

       GET-SKILL-CHOICE.
           PERFORM READ-NEXT-INPUT
           IF INPUT-EOF-YES
               MOVE 6 TO SKILL-CHOICE
           ELSE
               IF INPUT-REC(1:1) >= "0" AND INPUT-REC(1:1) <= "9"
                   COMPUTE SKILL-CHOICE = FUNCTION NUMVAL(INPUT-REC(1:1))
               ELSE
                   MOVE 0 TO SKILL-CHOICE
               END-IF
           END-IF.

       START-SCREEN.
           PERFORM UNTIL MENU-CHOICE = 9

               *> Display main menu
               MOVE "Welcome to InCollege" TO UI-TITLE
               PERFORM PRINT-SCREEN-HEADER

               MOVE "1. Log In" TO LINE-TEXT
               PERFORM PRINT-LINE

               MOVE "2. Create New Account" TO LINE-TEXT
               PERFORM PRINT-LINE

               MOVE "9. Exit" TO LINE-TEXT
               PERFORM PRINT-LINE

               PERFORM PRINT-SECTION-DIVIDER

               MOVE "Enter your choice: " TO LINE-TEXT
               PERFORM PRINT-LINE

               PERFORM GET-MENU-CHOICE

               MOVE " " TO LINE-TEXT
               PERFORM PRINT-LINE

               EVALUATE MENU-CHOICE
                   WHEN 1
                       PERFORM LOGIN
                   WHEN 2
                       PERFORM CREATE-NEW-ACCOUNT
                   WHEN 9
                       PERFORM PRINT-MAJOR-DIVIDER
                       MOVE "End of Program Execution" TO LINE-TEXT
                       PERFORM PRINT-LINE
                       PERFORM PRINT-MAJOR-DIVIDER
                   WHEN OTHER
                       MOVE "Invalid choice. Try again." TO LINE-TEXT
                       PERFORM PRINT-ERROR-LINE
               END-EVALUATE

           END-PERFORM.

       LOGIN.
           *> Unlimited attempts required (we keep looping until correct login)
           SET LOGIN-NO TO TRUE
           SET LOGIN-IS-ACTIVE TO TRUE
           MOVE 0 TO CURRENT-USER-INDEX

           PERFORM UNTIL LOGIN-YES OR LOGIN-WAS-CANCELLED
               MOVE "Log In" TO UI-TITLE
               PERFORM PRINT-SCREEN-HEADER
               MOVE "Type 'BACK' to return" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "Please enter your username: " TO LINE-TEXT
               PERFORM PRINT-LINE
               PERFORM READ-NEXT-INPUT
               IF FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "BACK"
                  OR FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "CANCEL"
                   SET LOGIN-WAS-CANCELLED TO TRUE
                   EXIT PERFORM
               END-IF
               MOVE FUNCTION TRIM(INPUT-REC) TO USERNAME-IN

               MOVE " " TO LINE-TEXT
               PERFORM PRINT-LINE

               MOVE "Please enter your password: " TO LINE-TEXT
               PERFORM PRINT-LINE
               PERFORM READ-NEXT-INPUT
               IF FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "BACK"
                  OR FUNCTION UPPER-CASE(FUNCTION TRIM(INPUT-REC)) = "CANCEL"
                   SET LOGIN-WAS-CANCELLED TO TRUE
                   EXIT PERFORM
               END-IF
               MOVE FUNCTION TRIM(INPUT-REC) TO PASSWORD-IN

               PERFORM CHECK-LOGIN

               IF LOGIN-YES
                   PERFORM PRINT-MAJOR-DIVIDER
                   MOVE "You have successfully logged in" TO LINE-TEXT
                   PERFORM PRINT-CENTERED-SUCCESS-LINE
                   PERFORM PRINT-MAJOR-DIVIDER
                   MOVE " " TO LINE-TEXT
                   PERFORM PRINT-LINE




                   SET IS-LOGGED-IN TO TRUE
                   PERFORM POST-LOGIN-MENU
               ELSE
                   MOVE " " TO LINE-TEXT
                   PERFORM PRINT-LINE

                   MOVE "Incorrect username/password, please try again" TO LINE-TEXT
                   PERFORM PRINT-ERROR-LINE
                   MOVE " " TO LINE-TEXT
                   PERFORM PRINT-LINE
               END-IF
           END-PERFORM.

           IF LOGIN-WAS-CANCELLED
               MOVE "Login cancelled" TO LINE-TEXT
               PERFORM PRINT-LINE
           END-IF.

       CHECK-LOGIN.
           *> Search the table for matching username + password
           SET LOGIN-NO TO TRUE

           PERFORM VARYING I FROM 1 BY 1 UNTIL I > ACCOUNT-COUNT
               IF FUNCTION UPPER-CASE(FUNCTION TRIM(USERNAME-IN))
                  = FUNCTION UPPER-CASE(FUNCTION TRIM(STORED-USERNAME(I)))
                  AND FUNCTION TRIM(PASSWORD-IN)
                  = FUNCTION TRIM(STORED-PASSWORD(I))
                   SET LOGIN-YES TO TRUE
                   MOVE I TO CURRENT-USER-INDEX
               END-IF
           END-PERFORM.

       POST-LOGIN-MENU.
           MOVE 0 TO POST-CHOICE
           PERFORM UNTIL POST-CHOICE = 9
               MOVE SPACES TO UI-TITLE
               STRING "Welcome, "
                      FUNCTION TRIM(STORED-USERNAME(CURRENT-USER-INDEX))
                      "!"
                      DELIMITED BY SIZE
                      INTO UI-TITLE
               END-STRING
               PERFORM PRINT-SCREEN-HEADER

               *> menu shows Create/Edit + View first
               MOVE "1. Create/Edit My Profile" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "2. View My Profile" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "3. Job Search / Internship" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "4. Find someone you know" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "5. Learn a New Skill" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "6. View My Pending Connection Requests" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "7. View My Network" TO LINE-TEXT
               PERFORM PRINT-LINE
               MOVE "8. Messages" TO LINE-TEXT
               PERFORM PRINT-LINE


               *> logout terminates
               MOVE "9. Logout" TO LINE-TEXT
               PERFORM PRINT-LINE
               PERFORM PRINT-SECTION-DIVIDER

               MOVE "Enter your choice: " TO LINE-TEXT
               PERFORM PRINT-LINE

               PERFORM GET-POST-CHOICE

               EVALUATE POST-CHOICE
                   WHEN 1
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE
                       
                       PERFORM CREATE-EDIT-PROFILE
                   WHEN 2
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM VIEW-MY-PROFILE
                   WHEN 3
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM JOB-SEARCH-INTERNSHIP-MENU
                   WHEN 4
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM SEARCH-USER-BY-NAME
                   WHEN 5
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM LEARN-NEW-SKILL
                   WHEN 6
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM MANAGE-PENDING-REQUESTS
                   WHEN 7
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM VIEW-MY-NETWORK
                   WHEN 8
                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       PERFORM MESSAGES-MENU
                   WHEN 9
                       SET NOT-LOGGED-IN TO TRUE

                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE

                       EXIT PERFORM

                   WHEN OTHER
                       MOVE "Invalid choice. Try again." TO LINE-TEXT
                       PERFORM PRINT-ERROR-LINE

                       MOVE " " TO LINE-TEXT
                       PERFORM PRINT-LINE
               END-EVALUATE
           END-PERFORM.

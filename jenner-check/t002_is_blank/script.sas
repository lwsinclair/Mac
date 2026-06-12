/* Caller for macro/common/is_blank.sas from MrKajibmap/Mac
   Tests the %is_blank macro that checks if a macro variable is empty */

%macro is_blank(mpValue);
   %sysevalf(%superq(&mpValue)=,boolean)
%mend is_blank;

%macro test_is_blank;
   /* Test 1: empty string should be blank */
   %let mvEmpty = ;
   %if %is_blank(mvEmpty) %then %put TEST1 PASS: empty variable detected as blank;
   %else %put TEST1 FAIL: empty variable not detected as blank;

   /* Test 2: non-empty string should not be blank */
   %let mvFull = Hello;
   %if not %is_blank(mvFull) %then %put TEST2 PASS: non-empty variable detected as not blank;
   %else %put TEST2 FAIL: non-empty variable detected as blank;

   /* Test 3: spaces only - should be blank */
   %let mvSpaces = %str(   );
   %if %is_blank(mvSpaces) %then %put TEST3 PASS: spaces-only variable detected as blank;
   %else %put TEST3 FAIL: spaces-only variable not detected as blank;

   %put All is_blank tests complete.;
%mend test_is_blank;

%test_is_blank;

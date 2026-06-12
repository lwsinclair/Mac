/* Caller for macro/common/rand_between.sas from MrKajibmap/Mac
   Tests the %rand_between macro that returns a random integer within a range */

%macro is_blank(mpValue);
   %sysevalf(%superq(&mpValue)=,boolean)
%mend is_blank;

%macro rand_between(mpMin, mpMax);
   %sysevalf(&mpMin + %sysfunc(floor((1+&mpMax-&mpMin)*%sysfunc(rand(uniform)))))
%mend rand_between;

/* Test: generate random values and verify they fall within the range */
data test_rand;
   do i = 1 to 20;
      val = %rand_between(100, 200);
      in_range = (val >= 100 and val <= 200);
      output;
   end;
run;

proc print data=test_rand noobs;
   title "rand_between(100, 200) - should all be in [100, 200]";
run;

proc means data=test_rand n min max;
   var val;
   title "Summary: min and max should be within [100, 200]";
run;

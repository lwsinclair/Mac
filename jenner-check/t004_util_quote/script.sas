/* Caller for macro/common/util_quote.sas from MrKajibmap/Mac
   Tests the %util_quote macro that wraps a value in double quotes
   Simplified version using %sysfunc(quote()) directly */

%macro util_quote(mpValue);
   %sysfunc(quote(&mpValue))
%mend util_quote;

/* Test: apply util_quote for use in a WHERE IN clause */
%put Quoted value: %util_quote(APPLE);

/* Demonstrate typical usage: build a quoted list for SQL WHERE IN */
data items;
   input name $10.;
   datalines;
APPLE
BANANA
CHERRY
DATE
;
run;

proc sql;
   select name
   from items
   where name in (%util_quote(APPLE), %util_quote(BANANA));
quit;

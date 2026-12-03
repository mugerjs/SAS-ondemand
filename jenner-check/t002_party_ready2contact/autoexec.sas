/* cap input rows for the captured run */
options obs=100;

/* stand-in for party.xlsx: the invited and contacts sheets, a few rows each */
libname party ".";
data party.invited;
	length Name $ 9 Invite_Method $ 13;
	input Name $ Invite_Method & $13. Plus;
	datalines;
Nina  Mail  1
Ciara  Hand delivery  0
Ezekial  Mail  2
Barbara  Mail  0
Amy  Hand delivery  1
Chris  Mail  0
Simon  Mail  0
;
run;
data party.contacts;
	length Last_Name First_Name $ 9 Address $ 20 Phone $ 8 City $ 10 State $ 2 Email $ 24;
	input Last_Name $ First_Name $ Address & $20. Phone $ City $ State $ Email $;
	datalines;
Harnet  Nina  123 Addition Ave  555-0294  Albany  NY  nhar@email.com
Scholl  Barbara  234 Addition Ave  555-2144  Harlem  NY  bschol@email.com
Weston  Ciara  530 Apt C South St  555-1231  Raleigh  NC  ciwest22@company.com
Cruz  Ezekial  134 Sum St  555-1252  Charlotte  NC  ecruz54@email.edu
Smith  Chris  527 Difference Dr  555-2894  Cary  NC  chrissmit@email.com
Reynolds  Tony  1 North St  555-2352  Albany  NY  tony@email.org
;
run;

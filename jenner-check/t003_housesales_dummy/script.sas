TITLE "Analysis - HouseSales";

* sample rows inlined from HouseSales.txt, stratified across Region x Type;
DATA Price;
input Region $ Type $ Price Cost;
datalines;
M	SF	348744	53000.00
M	SF	274455	41000.00
M	SF	277720	44650.00
M	SF	307373	41292.00
M	SF	271105	45000.00
M	SF	262740	44900.00
M	SF	175000	28000.00
M	T	112740	20700.00
M	T	179365	32200.00
M	T	155870	24650.00
M	T	155270	19600.00
M	T	116415	19600.00
M	T	147905	24650.00
M	T	139955	30400.00
S	SF	301500	59000.00
S	SF	309075	82250.00
S	SF	290190	82250.00
S	SF	322920	82250.00
S	SF	319602	82250.00
S	SF	294990	57000.00
S	SF	286758	57000.00
S	T	335000	68375.00
S	T	294450	73400.00
S	T	267060	73400.00
S	T	250800	73400.00
S	T	269410	73400.00
S	T	267640	73400.00
S	T	260100	73400.00
;
RUN;


DATA Price;
set Price;
H1=(Type="T");
R1=(Region="M");
RUN;


PROC PRINT data=Price;
RUN;


PROC SGSCATTER;
  title "Scatterplot Matrix - Selling Price and Other Individual Attributes";
  matrix Price Cost H1 R1;
RUN;


PROC REG CORR;
title "Residual Plots - Selling Price, Cost, Home and Region";
model Price= Cost H1 R1;
RUN;


PROC REG;
model Price= Cost H1 R1;
RUN;


PROC REG;
model Price= Cost H1;
RUN;


PROC SGSCATTER;
  title "Scatterplot Matrix - Selling Price, Cost and Home";
  matrix Price Cost H1;
RUN;


PROC REG corr;
title "Residual Plots - Selling Price, Cost and Home";
model Price= Cost H1;
plot student.*predicted.;
plot student.*(Cost H1);
plot npp.*student.;
RUN;

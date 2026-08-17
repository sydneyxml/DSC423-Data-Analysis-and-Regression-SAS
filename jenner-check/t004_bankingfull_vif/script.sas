TITLE "Analysis of Bankingfull";

* sample rows inlined from Bankingfull.txt;
DATA Balance;
input Age Education Income HomeVal Wealth Balance;
datalines;
35.9	14.8	91033.00	183104.00	220741.00	38517.00
37.7	13.8	86748.00	163843.00	223152.00	40618.00
36.8	13.8	72245.00	142732.00	176926.00	35206.00
35.3	13.2	70639.00	145024.00	166260.00	33434.00
35.3	13.2	64879.00	135951.00	148868.00	28162.00
34.8	13.7	75591.00	155334.00	188310.00	36708.00
39.3	14.4	80615.00	181265.00	201743.00	38766.00
36.6	13.9	76507.00	149880.00	189727.00	34811.00
35.7	16.1	107935.00	276139.00	211085.00	41032.00
40.5	15.1	82557.00	182088.00	220782.00	41742.00
37.9	14.2	58294.00	123500.00	132432.00	29950.00
43.1	15.8	88041.00	194369.00	267556.00	51107.00
37.7	12.9	64597.00	119305.00	186156.00	34936.00
36	13.1	64894.00	141011.00	160017.00	32387.00
40.4	16.1	61091.00	194928.00	113559.00	32150.00
33.8	13.6	76771.00	159531.00	197264.00	37996.00
36.4	13.5	55609.00	123085.00	105582.00	24672.00
37.7	12.8	74091.00	143750.00	217869.00	37603.00
36.2	12.9	53713.00	112649.00	117441.00	26785.00
39.1	12.7	60262.00	126928.00	161322.00	32576.00
39.4	16.1	111548.00	230893.00	331009.00	56569.00
36.1	12.8	48600.00	105737.00	106671.00	26144.00
35.3	12.7	51419.00	104149.00	111168.00	24558.00
37.5	12.8	51182.00	106898.00	88370.00	23584.00
34.4	12.8	60753.00	95869.00	143115.00	26773.00
;
RUN;

PROC PRINT data=Balance;
RUN;

/*1A*/
PROC SGSCATTER;
  title "Scatterplot Matrix - Balance and Other Variables";
  matrix Balance Age Education Income HomeVal Wealth;
RUN;

/*1B*/
PROC CORR;
var Balance Age Education Income HomeVal Wealth;
RUN;


/*1C*/
PROC REG;
title "Regression Model - Balance and Other Variables";
model Balance= Age Education Income HomeVal Wealth /vif;
RUN;


/*1D*/
/*Drop Wealth*/
DATA Balance_1;
set Balance;
drop Wealth;
RUN;

PROC PRINT data= Balance_1;
RUN;

PROC REG;
title "Regression Model - Balance and Other Variables New 1";
model Balance= Age Education Income HomeVal /vif;
RUN;

/*Drop Income*/
DATA Balance_2;
set Balance;
drop Income;
RUN;

PROC PRINT data= Balance_2;
RUN;

PROC REG;
title "Residual Plots - Balance and Other Variables New 2";
model Balance= Age Education HomeVal Wealth /vif;
plot student.*(Age Education HomeVal Wealth predicted.);
plot npp.*student.;
RUN;


PROC REG;
title "Outliers - Balance and Other Variables New 2";
model Balance= Age Education HomeVal Wealth /influence r;
plot student.*(Age Education HomeVal Wealth predicted.);
plot npp.*student.;
RUN;

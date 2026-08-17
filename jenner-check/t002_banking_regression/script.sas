*1A - sample rows inlined from banking.txt;
DATA salary;
input Age Education Income Balance;
datalines;
35.9	14.8	91033	38517
37.7	13.8	86748	40618
36.8	13.8	72245	35206
35.3	13.2	70639	33434
35.3	13.2	64879	28162
34.8	13.7	75591	36708
39.3	14.4	80615	38766
36.6	13.9	76507	34811
35.7	16.1	107935	41032
40.5	15.1	82557	41742
37.9	14.2	58294	29950
43.1	15.8	88041	51107
37.7	12.9	64597	34936
36	13.1	64894	32387
40.4	16.1	61091	32150
33.8	13.6	76771	37996
36.4	13.5	55609	24672
37.7	12.8	74091	37603
36.2	12.9	53713	26785
39.1	12.7	60262	32576
;
RUN;

TITLE "Histogram for Distribution of Average Account Balance";
PROC UNIVARIATE normal;
var Balance;
histogram / normal (mu=est sigma=est);
inset median mean mode min max range Q1 Q3 kurtosis skewness;
RUN;


*1B;
PROC SGSCATTER;
  title "Scatterplot Matrix for Bank Balance and the Other Variables";
  matrix Balance Age Education Income;
RUN;

PROC CORR;
  var Balance Age Education Income;
RUN;


*1CDE;
PROC REG CORR;
TITLE "Regression for All the Variables";
model Balance = Age Education Income;
RUN;


*1F;
PROC REG CORR;
TITLE "Regression for Removing Education Variable";
model Balance = Age Income;
RUN;

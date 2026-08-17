*2A - sample rows inlined from voting_1992.txt (tab-delimited in the source repo);
DATA county;
infile datalines dlm='09'x dsd truncover;
length County $20;
input County $ Pct_Voted MedianAge MeanSavings Pct_Poverty PopulationDensity Gender $;
datalines;
Floyd, IA	47.59	37.9	134049	12.7	33.8	F
Yellowstone, MT	35.72	33.5	87121	12.6	44.8	M
Harney, OR	28.86	35.7	89645	12.8	0.7	M
Crook, WY	21.17	33.4	113381	10.3	1.9	M
Morrow, OR	33.79	33.6	54786	7.3	4	M
Sullivan, TN	36.74	36.9	65711	16.1	354.7	M
Caroline, VA	48.63	33.2	62698	14.6	37.6	F
Christian, IL	51.4	36.3	117869	11.1	48.7	F
Chickasaw, IA	43.87	35.7	173639	9.4	26.4	F
Jackson, IA	47.51	35	131448	13	31.6	F
Kent, DE	38.17	31.1	120322	13	196.4	M
Cass, MO	34.26	32.3	57171	9.2	96.4	M
Rio Grande, CO	34	33.7	52253	23	11.7	M
Sheboygan, WI	37.7	33.8	83360	7.3	204.8	M
Harford, MD	33.67	32.1	53662	6	442.6	F
Laurens, SC	38.59	34	48839	16	82.7	M
Fayette, TN	48.91	32.3	54592	25.1	37	M
Marion, OR	37.28	33.7	74478	14.9	202.4	M
Ford, KS	25.44	30.2	91769	15.7	25.3	F
Wise, VA	51.7	33.9	89207	23	109.3	F
Calhoun, TX	37.62	32.7	117404	17.8	39	M
Kings, NY	70.7	32.3	100509	31.6	32360.3	M
St. Johns, FL	30.74	37	81562	11.8	148.3	M
Carroll, MD	28.12	33.3	91878	4.6	289.8	F
Kenton, KY	30.76	31.8	65586	13.2	880.7	F
;
RUN;


*2C;
PROC print;
RUN;


*2D;
TITLE "Descriptives";
PROC MEANS data = county min max median p25 p75;
VAR Pct_Voted MedianAge;
RUN;


*2E;
TITLE "Histogram";
PROC UNIVARIATE normal;
VAR Pct_Voted;
histogram / normal (mu=est sigma=est);
inset median mean range kurtosis skewness;
RUN;


*2F;
DATA county;
set county;
length Majority_gender $10;
if gender='M' then Majority_gender='Male';
else Majority_gender='Female';
RUN;

TITLE "Boxplot - Percentage of People Voted by Gender";
PROC SORT;
by Majority_gender;
RUN;

PROC boxplot;
plot Pct_Voted*Majority_gender;
RUN;


*2G;
TITLE "Gender Breakdown";
proc freq;
tables Majority_gender;;
RUN;

TITLE "Analysis of pgatour2006";

* sample rows inlined from pgatour2006.csv;
DATA PGATour;
length Name $20;
input Name $ PrizeMoney DrivingAccuracy GIR PuttingAverage BirdieConversion PuttsPerRound;
datalines;
Aaron_Baddeley 60661 60.73 58.26 1.745 31.36 27.96
Adam_Scott 262045 62 69.12 1.767 30.39 29.28
Alex_Aragon 3635 51.12 59.11 1.787 29.89 29.2
Alex_Cejka 17516 66.4 67.7 1.777 29.33 29.46
Arjun_Atwal 16683 63.24 64.04 1.761 29.32 28.93
Arron_Oberholser 107294 62.53 69.27 1.775 29.2 29.56
Bart_Bryant 50620 72.76 68.67 1.812 24.95 30.06
Ben_Crane 57273 63.51 62.01 1.736 32.28 28.46
Ben_Curtis 86782 66.61 65.25 1.798 26.36 29.5
Bernhard_Langer 23396 62.41 65.66 1.778 28.94 29.17
Bill_Haas 29567 57.71 64.24 1.786 29.39 29.04
Billy_Andrade 44080 62.84 66.44 1.788 27.7 29.31
Billy_Mayfair 47172 70.14 66.55 1.796 26.65 29.36
Bo_Van_Pelt 49640 60.72 66.45 1.772 31.09 29.24
Bob_Estes 53610 64.01 66.73 1.777 28.07 29.16
Bob_May 26129 61.9 69.09 1.785 27.86 29.47
Bob_Tway 11989 61.16 64.17 1.771 27.68 29.08
Brad_Faxon 20911 57.56 58.05 1.771 28.13 28.5
Brandt_Jobe 28658 61.12 67.23 1.79 28.02 29.59
Brent_Geiberger 19683 67.04 64.95 1.778 28.04 28.96
;
RUN;

PROC PRINT data=PGATour;
RUN;

/*2B*/
TITLE "Histogram - Distribution of PrizeMoney";

PROC UNIVARIATE normal;
var PrizeMoney;
histogram / normal (mu=est sigma=est);
inset median mean min max range Q1 Q3 kurtosis skewness /pos = ne;
RUN;

/*2C*/
DATA PGATour;
set PGATour;
ln_Prize = log(PrizeMoney);

PROC PRINT;
RUN;

TITLE "Histogram - Distribution of ln_Prize = log(PrizeMoney)";
PROC UNIVARIATE normal;
var ln_Prize;
histogram / normal (mu=est sigma=est);
inset median mean min max range Q1 Q3 kurtosis skewness /pos = ne;
RUN;

/*2D*/
/*Regression Model - All Variables*/
PROC REG corr;
title "Regression Model - All Variables";
model ln_Prize = DrivingAccuracy GIR PuttingAverage BirdieConversion PuttsPerRound;
RUN;

/*Regression Model - Remove DrivingAccuracy*/
PROC REG corr;
title "Regression Model - Remove DrivingAccuracy";
model ln_Prize = GIR PuttingAverage BirdieConversion PuttsPerRound;
RUN;

/*Regression Model - Remove DrivingAccuracy & PuttingAverage*/
PROC REG corr;
title "Regression Model - Remove DrivingAccuracy & PuttingAverage";
model ln_Prize = GIR BirdieConversion PuttsPerRound /influence r;
RUN;

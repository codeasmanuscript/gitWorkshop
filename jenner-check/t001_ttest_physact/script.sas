/* Adapted from exercises/running.sas (codeasmanuscript/gitWorkshop).
   Original script ran PROC TTEST against a pre-existing WORK dataset loaded
   during the live workshop session (no DATA= source is defined anywhere in
   the repo). This bundle supplies a small mock dataset with the same
   PhyAct / EnergyIntake columns so the exercise runs standalone. */

data work.study;
	input SubjID PhyAct EnergyIntake;
	datalines;
1 22.4 1980
2 35.1 2210
3 18.7 1750
4 41.9 2430
5 29.3 2050
6 15.2 1690
7 33.8 2300
8 27.6 1990
9 38.4 2360
10 21.1 1870
11 30.5 2120
12 24.9 1940
;
run;

proc ttest data=work.study;
	var PhyAct EnergyIntake;
run;

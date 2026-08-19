/* Adapted from exercises/testing.sas (codeasmanuscript/gitWorkshop).
   Original script assumed a WORK dataset (olddatasetname) already present
   from the live workshop session; no DATA= source is defined anywhere in
   the repo. This bundle supplies a small mock health-survey dataset with
   the same height/weight/edu/glasses/sex/bmi/vitd columns so the PROC
   MEANS, PROC FREQ, and closing DATA step run unmodified against it. */

data olddatasetname;
	input subj height weight edu glasses sex $ bmi vitd;
	datalines;
1 165 70 12 1 F 25.7 28.4
2 178 82 16 0 M 25.9 19.2
3 160 58 14 0 F 22.7 41.0
4 182 95 10 1 M 28.7 15.8
5 170 66 18 1 F 22.8 33.6
6 175 88 12 0 M 28.7 21.1
7 158 54 16 0 F 21.6 44.9
8 188 101 9 1 M 28.6 12.3
9 163 61 14 0 F 23.0 36.7
10 180 90 12 1 M 27.8 17.5
;
run;

proc means data=olddatasetname;
	var height weight edu glasses;
run;

proc freq data=olddatasetname;
	table sex bmi vitd;
run;

data datasetname;
	set olddatasetname;
	y = 0;
run;

proc print data=datasetname;
run;

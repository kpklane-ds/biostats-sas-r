/* Assignment 4 BASE
   Adapted from A4BASE.sas (kpklane-ds/biostats-sas-r) for Jenner:
   the original reads hca202.frmgham from a UC Davis course library
   (libname hca202in "/courses/..."), which isn't reachable outside that
   course. Replaced the two data-loading statements with a small inline
   sample carrying the same columns (sex, death, cursmoke, age, bmi,
   diabetes, hdlc) so the four PROC LOGISTIC models below are unchanged
   from the original. */

data hca202.frmgham;
	input sex death curSmoke age bmi diabetes hdlc;
	datalines;
1 0 1 38 22.4 0 52
2 0 0 41 24.1 0 61
1 0 0 52 27.8 1 45
2 0 1 34 21.6 0 58
1 1 1 61 31.2 1 39
2 0 0 44 23.5 0 55
1 0 0 49 26.9 0 48
2 0 1 58 33.8 1 41
1 1 1 63 29.0 0 44
2 0 0 29 20.9 0 66
1 0 0 55 34.5 1 37
2 0 1 47 25.3 0 50
1 1 1 66 36.1 1 33
2 0 0 39 22.8 0 60
1 0 0 51 28.4 0 46
2 0 1 60 32.6 1 42
1 0 1 43 24.7 0 53
2 1 0 57 30.5 1 40
1 0 0 36 21.3 0 62
2 0 1 45 27.1 0 49
1 1 1 64 35.0 0 36
2 1 0 40 23.9 1 57
1 0 1 48 26.2 0 47
2 0 0 59 31.9 1 43
;
run;


/*Problem 1, logit model used with a binary outcome variable*/
proc logistic data=hca202.frmgham;
	title 'Assignment 4, Problem 1';
	class sex death;
	model death = sex;
run;


/*Problem 2*/
proc logistic data=hca202.frmgham;
	title 'Assignment 4, Problem 2';
	class sex death curSmoke;
	model curSmoke = sex;
run;


/*Problem 3*/
proc logistic data=hca202.frmgham;
	title 'Assignment 4, Problem 3';
	class sex death;
	model death = age sex bmi;
run;

/*Problem 4*/
proc logistic data=hca202.frmgham;
	title 'Assignment 4, Problem 4';
	class sex death;
	model diabetes = age sex bmi hdlc;
run;

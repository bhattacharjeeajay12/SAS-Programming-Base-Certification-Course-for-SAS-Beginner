/* Section 4 (work with data): if/then/else, subsetting, arrays.
   score_data_0 stands in for the imported score_data_miss workbook. */
data score_data_0;
	input gender $ score1 score2 score3;
	datalines;
m 95 92 98
f 85 . 88
m 72 70 75
f 61 64 58
m 40 52 47
f . . .
;
run;

Data score_data_1;
	set score_data_0;
	total_score = sum(score1, score2, score3);
	avg_score = mean(score1, score2, score3);
run;

Data score_data_if_then;
	set work.score_data_0;
	/* Score sum	 */
	total_score = sum(score1, score2, score3);
	
	/* Score Average	 */
	avg_score = mean(score1, score2, score3);
	
	/* Gender code	 */
	if gender="m" then gender_code = 1;
	
	/* 	Take */
	if score1 NE . and score2 NE . and score3 NE . then take = "complete";
	
	/* Grade & Pass	 */
	if avg_score >= 90 then do;
		grade = "A";
		pass = "pass";
	end;
run;

data sustet_if;
	set score_data_if_then;
	if take ='complete';
run;

data sustet_delete;
	set score_data_if_then;
	if take EQ 'incomplete' then delete;
run;

/* 6. One_D Array in SAS (score_data_miss999 stand-in) */
data score_data_miss999;
	input score1 score2 score3;
	datalines;
90 999 85
999 70 80
60 65 999
;
run;

data scoredata1;
	set score_data_miss999;
	ARRAY score_var(3) score1 score2 score3;
	Do i=1 to 3;
		if score_var(i)=999 then score_var(i)=.;
	END;
run;

/* 7. QUIZ (score_data_miss777 stand-in) */
data score_data0;
	input score1 score2 score3;
	datalines;
90 777 85
777 70 80
60 65 777
;
run;

Data score_data1;
	set score_data0;
	Array score_var(3) score1 score2 score3;
	Array NS(3) NS1 NS2 NS3;
	
	do i = 1 to 3;
		if score_var(i) EQ 777 then NS(i)=.;
		else NS(i)=score_var(i);
	END;
	
	avg_score = mean(NS1, NS2, NS3);
run;

proc print data=score_data1;
run;

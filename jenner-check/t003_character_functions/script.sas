/* Section 6 (character functions): SCAN, SUBSTR, TRIM/CATX, INDEX,
   case functions, TRANWRD. Chara_data1/Chara_data2 stand-ins. */
data score_data0;
	length full_name $30 phone $10 DOB $10 raw_score $8;
	input full_name & $30. phone $ DOB $ raw_score $;
	datalines;
Smith, john  000-1234  9/23/2007  88
doe: jane  408-5555  1/5/2006  missing
lee, ann marie  000-9876  12/1/2007  95
;
run;

data scoredata2;
	set score_data0;
	last_name = SCAN(full_name, 1, ',: ');
run;

proc print data=scoredata2;
run;

DATA score_data1;
	set score_data0;
	Exchange = SUBSTR(phone, 1, 3);  /* EXTRACT */
RUN;

DATA score_data2;
	set score_data1;
	if Exchange = '000' then SUBSTR(phone, 1, 3)='408'; /* REPLACE */
RUN;

data score_data1;
	set score_data0;
	last_name = SCAN(full_name, 1, ',: ');
	first_name = SCAN(full_name, 2, ',: ');
run;

data score_data2;
	set score_data1;
	student_name1 =  trim(last_name) || ', ' || trim(first_name);
	
	length student_name2 $25.;
	student_name2 = catx(', ', last_name, first_name);
run;

data score_data1;
	set score_data0;
	index_num = index(phone, '408');
run;

data score_data1;
	set score_data0;
	up_name = upcase(full_name);
	low_name = lowcase(full_name);
	prop_name = propcase(full_name);
run;

data score_data1;
	set score_data0;
	length phone_update $10.;
	phone_update = TRANWRD(phone, '000', '408');
run;

DATA scoredata1;
	set score_data0;
	DOB_year = SCAN(DOB, 3, '/');
	DOB_day = SCAN(DOB, 2, '/' );
	DOB_Month = substr(DOB, 1, 1);
run;

DATA scoredata2;
	set scoredata1;
	DOB_new1 = trim (DOB_year) || ',' || trim(DOB_Month) || ',' || trim(DOB_day);
	DOB_new2 = catx(',', DOB_year, DOB_Month, DOB_day);
run;

DATA CD2;
	set score_data0;
	where index(DOB, '2007') NE 0;
run;

proc print data=CD2;
run;

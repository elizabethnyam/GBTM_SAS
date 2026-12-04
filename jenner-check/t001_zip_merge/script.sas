/* mock stand-ins for the two permanent datasets the original reads from the P: drive */
data h4p_aht_init_cohort2000_2018;
  input Patient_Id Zip_Delivery :$10. preterm;
  datalines;
1 02118-1234 0
2 02119 0
3 02118-5678 1
4 02120-0001 0
5 99999 0
6 02119-4321 0
;
run;

data SES_variables;
  length zip $10;
  input zip $ SES_Flag;
  datalines;
02118 1
02119 1
02120 0
;
run;

DATA h4p_aht_init_cohort2000_2018;
set h4p_aht_init_cohort2000_2018;
zip=substr(Zip_Delivery,1,5);
run;

proc print data=h4p_aht_init_cohort2000_2018 (obs=500);
var Zip_Delivery zip;
run;

proc sort data=h4p_aht_init_cohort2000_2018;
by zip;
run;

proc sort data=SES_variables;
by zip;
run;

data AHT_merged;
merge h4p_aht_init_cohort2000_2018 (in=inh4p_aht_init_cohort2000_2018) SES_variables (in=inSES_variables);
by zip;
if inh4p_aht_init_cohort2000_2018 and inSES_variables;
run;

proc print data=AHT_merged (obs=100);
run;

data AHT_merged;
set AHT_merged;
if SES_Flag=1;
run;

proc print data=AHT_merged;
run;

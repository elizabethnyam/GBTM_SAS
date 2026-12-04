/* mock stand-in for traj_merged: PDC by interval plus the trajectory Group assigned by PROC TRAJ */
data traj_merged;
  input Patient_Id Group AnyAHT_PDC_preg_M1_M5 AnyAHT_PDC_preg_M6 AnyAHT_PDC_preg_M7 AnyAHT_PDC_preg_M8 AnyAHT_PDC_preg_M9;
  datalines;
1 1 100 100 95 90 100
2 2 80 70 60 50 40
3 3 0 0 0 0 0
4 1 100 100 100 100 100
5 2 55 60 65 70 75
6 3 30 20 10 0 0
7 4 90 85 80 75 70
8 4 100 90 80 70 60
9 2 20 40 60 80 100
10 3 10 10 10 10 10
11 4 65 65 65 65 65
12 1 95 100 100 100 100
;
run;

proc means data=traj_merged n mean stderr lclm uclm alpha=0.05;
class Group;
var AnyAHT_PDC_preg_M1_M5
AnyAHT_PDC_preg_M6
AnyAHT_PDC_preg_M7
AnyAHT_PDC_preg_M8
AnyAHT_PDC_preg_M9;
output out=PDC_4groups N=n MEAN=mean LCLM=lclm UCLM=uclm STDERR=stderr;
run;

proc print data=PDC_4groups;
run;

data group1_sample;
set traj_merged;
where group=1;
run;

data group1_sample_long;
set group1_sample;
interval=AnyAHT_PDC_preg_M1_M5; time=1; t=1; output;
interval=AnyAHT_PDC_preg_M6; time=2; t=2; output;
interval=AnyAHT_PDC_preg_M7; time=3; t=3; output;
interval=AnyAHT_PDC_preg_M8; time=4; t=4; output;
interval=AnyAHT_PDC_preg_M9; time=5; t=5; output;
drop AnyAHT_PDC_preg_M1_M5
AnyAHT_PDC_preg_M6
AnyAHT_PDC_preg_M7
AnyAHT_PDC_preg_M8
AnyAHT_PDC_preg_M9;
run;

data group1_sample_long;
set group1_sample_long;
keep Patient_Id interval time t;
run;

proc print data=group1_sample_long;
run;

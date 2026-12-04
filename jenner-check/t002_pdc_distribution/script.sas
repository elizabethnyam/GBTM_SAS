/* mock stand-in for traj_term: five biweekly-interval PDC variables for 12 pregnancies */
data traj_term;
  input Patient_Id AnyAHT_PDC_Preg_M1_M5 AnyAHT_PDC_Preg_M6 AnyAHT_PDC_Preg_M7 AnyAHT_PDC_Preg_M8 AnyAHT_PDC_Preg_M9;
  datalines;
1 100 100 95 90 100
2 80 70 60 50 40
3 0 0 0 0 0
4 100 100 100 100 100
5 55 60 65 70 75
6 30 20 10 0 0
7 90 85 80 75 70
8 100 90 80 70 60
9 20 40 60 80 100
10 10 10 10 10 10
11 65 65 65 65 65
12 95 100 100 100 100
;
run;

proc means data=traj_term mean std Min P5 P25 P50 P75 P90 P95 P99 Max;
var 
AnyAHT_PDC_Preg_M1_M5
AnyAHT_PDC_Preg_M6
AnyAHT_PDC_Preg_M7
AnyAHT_PDC_Preg_M8
AnyAHT_PDC_Preg_M9
;
run;

data traj_term;
set traj_term;
gest_interval_M1_M5=1;
gest_interval_M6=2;
gest_interval_M7=3;
gest_interval_M8=4;
gest_interval_M9=5;
run;

proc print data=traj_term;
run;

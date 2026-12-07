data work.members;
    input member_id age diabetes_flag;
    datalines;
101 18 1
102 75 1
103 17 1
104 76 1
105 45 0
106 60 1
107 52 .
108 . 1
;
run;

proc print data=work.members noobs;
run;
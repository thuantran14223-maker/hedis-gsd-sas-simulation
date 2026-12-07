data work.labs;
    input member_id lab_date :yymmdd10. hba1c;
    format lab_date yymmdd10. hba1c 5.1;

    datalines;
101 2026-03-15 8.4
101 2026-10-20 7.2
102 2026-05-10 9.3
102 2026-11-05 8.7
106 2026-07-22 7.9
106 2025-12-18 8.1
999 2026-08-03 7.0
;
run;

proc print data=work.labs noobs;
run;
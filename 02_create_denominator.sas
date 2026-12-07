data work.gsd_denominator;
    set work.members;
    where age >= 18 and age <= 75 and diabetes_flag = 1;
run;

proc print data=work.gsd_denominator noobs;
run;

proc sql;
    select count(*) as denominator_rows
    from work.gsd_denominator;
quit;
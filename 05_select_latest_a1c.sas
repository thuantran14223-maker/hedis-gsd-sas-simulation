/*Bước 1 — Lọc xét nghiệm theo năm đo lường*/
data work.labs_2026;
    set work.labs;
    where lab_date >= '01JAN2026'd
      and lab_date <  '01JAN2027'd;
run;

proc print data=work.labs_2026;
    title "HbA1c tests in measurement year 2026";
run;
title;
/*Bước 2 — Giữ các xét nghiệm của thành viên trong mẫu số*/
proc sql;
    create table work.gsd_labs_2026 as
    select l.member_id, l.lab_date, l.hba1c
    from work.labs_2026 as l
    inner join work.gsd_denominator as d
        on l.member_id = d.member_id
    order by l.member_id, l.lab_date;
quit;

proc print data=work.gsd_labs_2026 noobs;
    title "2026 HbA1c tests for denominator members";
run;
title;
/*Bước 3 — Chọn xét nghiệm gần nhất cho mỗi thành viên*/
proc sort data=work.gsd_labs_2026 out=work.gsd_labs_sorted;
    by member_id descending lab_date;
run;

data work.gsd_latest_a1c;
    set work.gsd_labs_sorted;
    by member_id;
    if first.member_id;
run;

proc print data=work.gsd_latest_a1c noobs;
    title "Latest HbA1c test in 2026 for each denominator member";
run;
title;
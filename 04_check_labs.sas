/*Bước 2 — Kiểm tra ID xét nghiệm có trong danh sách thành viên*/
proc sql;
    select l.member_id, l.lab_date, l.hba1c
    from work.labs as l
    left join work.members as m
        on l.member_id = m.member_id
    where missing(l.member_id) or missing(m.member_id);
quit;
/*Bước 3 — Kiểm tra ngày xét nghiệm*/
title "Lab dates missing or outside measurement year 2026";

proc sql;
    select member_id, lab_date, hba1c
    from work.labs
    where missing(lab_date)
       or lab_date < '01JAN2026'd
       or lab_date > '31DEC2026'd;
quit;

title;
/*Bước 4 — Kiểm tra giá trị HbA1c*/
title "HbA1c data quality check";

proc sql;
    select count(*) as n_labs,
           count(*) - count(hba1c) as n_missing_hba1c,
           sum(case
                   when not missing(hba1c)
                    and (hba1c <= 0 or hba1c > 100) then 1
                   else 0
               end) as n_out_of_range,
           min(hba1c) as min_hba1c format=5.1,
           max(hba1c) as max_hba1c format=5.1
    from work.labs;
quit;

title;
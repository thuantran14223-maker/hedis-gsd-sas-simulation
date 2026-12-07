proc sql;
    create table work.gsd_member_a1c as
    select
        d.*,
        l.hba1c as latest_hba1c
    from work.gsd_denominator as d
    left join work.gsd_latest_a1c as l
        on d.member_id = l.member_id
    order by d.member_id;
quit;

proc print data=work.gsd_member_a1c noobs;
    var member_id latest_hba1c;
run;
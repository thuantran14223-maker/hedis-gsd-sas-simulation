data work.gsd_member_flags;
    set work.gsd_member_a1c;

    a1c_missing = missing(latest_hba1c);
    a1c_lt8 = (not a1c_missing and latest_hba1c < 8);
    a1c_gt9_or_missing = (latest_hba1c > 9 or a1c_missing);
run;

proc print data=work.gsd_member_flags noobs;
    var member_id latest_hba1c
        a1c_missing a1c_lt8 a1c_gt9_or_missing;
run;
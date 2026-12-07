proc sql;
    create table work.gsd_rates as
    select
        count(*) as denominator,
        sum(a1c_lt8) as n_lt8,
        sum(a1c_gt9_or_missing) as n_gt9_or_missing,
        sum(a1c_missing) as n_missing,
        calculated n_lt8 / calculated denominator
            as rate_lt8 format=percent8.2,
        calculated n_gt9_or_missing / calculated denominator
            as rate_gt9_or_missing format=percent8.2,
        calculated n_missing / calculated denominator
            as rate_missing format=percent8.2
    from work.gsd_member_flags;
quit;

proc print data=work.gsd_rates noobs;
run;
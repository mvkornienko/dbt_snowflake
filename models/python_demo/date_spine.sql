{{
    config(
        materialized='view'
    )
}}


select dateadd(day,seq4(), to_date('2019-01-01')) as DATE_DAY
from table(generator(rowcount=>31))
where DATE_DAY<to_date('2019-02-01')

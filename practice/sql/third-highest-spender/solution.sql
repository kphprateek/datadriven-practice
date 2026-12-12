with t1 as (select user_id,sum(total_amount) as total_spend from transactions 
group by user_id order by total_spend DESC)

select * from t1 where total_spend=(select total_spend from t1 offset 2);

with t1 as(select t.transaction_id,u.username,t.total_amount from transactions as t join users as u
 on t.user_id=u.user_id where u.username="alice" or u.username="aaron42")
 
 -- t2 as(select *,lag(total_amount) over() as amt from t1)
 
 -- select transaction_id,username,total_amount,(total_amount+amt) as running_total from t2;
 
 SELECT *,
       SUM(total_amount) OVER (ORDER BY transaction_id) AS running_sum
FROM t1;
 
 -- select transaction_id,username,total_amount,sum(total_amount) over() as running_total
 -- from t1;

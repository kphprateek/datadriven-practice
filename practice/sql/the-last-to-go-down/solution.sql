with t1 as(select svc_name,round(avg(uptime),2) as avg_uptime from svc_health
 group by svc_name having(count(*)>=5))

select *,dense_rank() over(order by avg_uptime DESC) as board_position from t1 limit 3;

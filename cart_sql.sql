create database prime_cart;
use prime_cart;

select* from cart;

-- duplicate sessions 
select 
Session_ID ,
count(*) AS total_records
from cart
group by Session_ID
having count(*) > 1;

-- missing values
select
count(*) AS total_rows,
sum(case when Session_ID is null then 1 else 0 end ) as missing_sessions_id,
sum(case when Device_Type is null then 1 else 0 end ) as missing_device,
sum(case when Traffic_Source is null then 1 else 0 end ) as missing_source,
sum(case when Total_Cart_Value is null then 1 else 0 end ) as missing_cart_value
from cart;

-- q1what percentage of shopping sessions succesfully resulted in a purchase?
select count(*) as total_sessions,
sum(
case when Drop_off_Stage = "Success"
then 1
else 0
end) as succesful_purchase,
round(100.0*sum(
case when Drop_off_Stage = "Success"
then 1 
else 0
end
) /count(*),2)as conversion_rate
from cart;

-- q2 at which stage are customers dropping off the most ?

select
Drop_off_Stage , count(*) AS total_sessions,
round(100.0*count(*) /(select count(*) from cart), 2) AS percentage_of_total
from cart
group by Drop_off_Stage
order by case Drop_off_Stage
        WHEN 'Homepage' THEN 1
        WHEN 'Product Page' THEN 2
        WHEN 'Cart' THEN 3
        WHEN 'Checkout' THEN 4
        WHEN 'Payment' THEN 5
        WHEN 'Success' THEN 6
        ELSE 7
    END;
    
    -- q3 Non-prime memebers abandoning their carts more frequently than prime members?
    
    select Prime_Member_Status,
    count(*) AS Total_Sessions,
    sum(case when Items_in_Cart > 0 Then 1
    else 0
    end ) As cart_sessions,
    sum(
    case when Items_in_Cart > 0 
    and Drop_off_Stage <> 'Success'
    then 1
    else 0 
    end ) As abandoned_carts,
   ROUND(
    100.0 * SUM(
        CASE
            WHEN Items_in_Cart > 0
             AND Drop_off_Stage <> 'Success'
            THEN 1 ELSE 0
        END
    ) /
    NULLIF(SUM(
        CASE
            WHEN Items_in_Cart > 0
            THEN 1 ELSE 0
        END
    ), 0),
    2
) AS cart_abandonment_rate
    from cart
    group by Prime_Member_Status
    order by cart_abandonment_rate desc;
    
    -- Q4 which device has the highest cart abandonment rate - mobile, desktop or tablet?
    
    select Device_Type,count(*) As total_sessions,
    sum(
    case when Items_in_Cart > 0 Then 1
    else 0
    end) AS cart_sessions,
    sum( case when Items_in_cart > 0 
    And Drop_off_Stage <> 'Success'
    then 1 
    else 0
    end ) as Abandoned_carts,
     round(100.0*sum(case
     when Items_in_Cart > 0 
     AND Drop_off_Stage <> 'Success'
     then 1
     else 0
     end ) / nullif(sum(
     case when Items_in_Cart > 0 then 1
     else 0
     end ),0),2) As Abndonment_rate
     from cart
     group by Device_Type
     order by Abndonment_rate desc;
    
    -- Q5 which traffic sourcce brings customers who abandon their carts the most ?
  
  SELECT
Traffic_Source,
COUNT(*) AS Total_Sessions,
SUM(
CASE WHEN Items_in_Cart > 0 THEN 1
ELSE 0
END
) AS Cart_Sessions,
SUM(
CASE WHEN Items_in_Cart > 0 
AND Drop_off_Stage <> 'Success'
THEN 1
ELSE 0
        END
    ) AS Abandoned_Carts,
ROUND(
100.0 * SUM(
CASE
WHEN Items_in_Cart > 0
AND Drop_off_Stage <> 'Success'
THEN 1
ELSE 0
END
) /
NULLIF(SUM(
CASE  WHEN Items_in_Cart > 0 THEN 1
ELSE 0 END ),
0),
2 ) AS Abandonment_Rate
FROM CART
GROUP BY Traffic_Source
ORDER BY Abandonment_Rate DESC;

-- Q6 Which traffic source is responsible for the highest potential revenue loss due to abandoned carts?
select Traffic_Source , 
count(*) As Total_Sessions,
sum(case when Items_in_Cart > 0 and
Drop_off_Stage <> 'Success'
then 1 
else 0 
end ) as abandoned_carts,
round(sum(case
when Items_in_Cart > 0
	AND Drop_off_Stage <> 'Success'
	AND Total_Cart_Value IS NOT NULL
	THEN Total_Cart_Value
	ELSE 0
	END),2) As revenue_at_risk
    from cart
    group by Traffic_Source
    order by revenue_at_risk Desc;
    
    -- Q7 What is the average value of an abandoned cart?
    select count(*) as total_abandoned_carts,
    round(avg(Total_Cart_Value),2)
    as avg_abandoned_cart_value,
    round(min(Total_Cart_Value),2)
    as min_cart_value,
    round(max(Total_Cart_Value),2)
    as max_cart_value
    from cart 
    where 
    Items_in_Cart > 0 
    and Drop_off_Stage <> 'Success'
    and Total_Cart_Value is not null
    and Total_Cart_Value between 0 and 1000
    and Items_in_cart <=20;
    
    -- Q8 Do customers who successfully purchase spend more time on the platform than customers who abandon their carts?
    select case 
    when Drop_off_Stage ='Success'
    then "succesful_purchase"
    else "abandoned_cart"
    end as session_outcome,
    count(*) as total_sessions,
    round(avg(Session_Duration_Mins),2)
    as Average_duration,
    round(min(Session_Duration_Mins),2)
    as min_duration,
    round(max(Session_Duration_Mins),2)
    as max_duration
    from cart
    where Items_in_Cart > 0
    AND Session_Duration_Mins IS NOT NULL
    AND Session_Duration_Mins <= 180
    group by session_outcome;
    
-- validating power bi queries
SELECT COUNT(*) AS total_sessions,
SUM(CASE   WHEN Drop_off_Stage = 'Success' THEN 1
ELSE 0
END) AS successful_purchases,
ROUND(
100.0 * SUM(CASE
WHEN Drop_off_Stage = 'Success' THEN 1
ELSE 0
END) / COUNT(*), 2
) AS conversion_rate,

SUM(CASE
WHEN Items_in_Cart > 0 THEN 1
ELSE 0
END) AS cart_sessions,
SUM(CASE
WHEN Items_in_Cart > 0
AND Drop_off_Stage <> 'Success' THEN 1
ELSE 0
END) AS abandoned_carts,
ROUND(
100.0 * SUM(CASE
WHEN Items_in_Cart > 0
AND Drop_off_Stage <> 'Success' THEN 1
ELSE 0
END) /
NULLIF(SUM(CASE
WHEN Items_in_Cart > 0 THEN 1
ELSE 0
END), 0), 2
) AS cart_abandonment_rate,
ROUND(SUM(CASE
WHEN Items_in_Cart > 0
AND Drop_off_Stage <> 'Success'
AND Total_Cart_Value BETWEEN 0 AND 1000
AND Items_in_Cart <= 20
THEN Total_Cart_Value
ELSE 0
END),sum(CASE
WHEN Items_in_Cart > 0
AND Drop_off_Stage <> 'Success'
AND Total_Cart_Value BETWEEN 0 AND 1000
AND Items_in_Cart <= 20
THEN Total_Cart_Value
ELSE NULL
END), 2) AS avg_abandoned_cart_value
FROM cart;
    


# Play With Date and Time
# Extract Part of Date
# Date Related Querry
/*
| Symbol | Meaning                | Example Output |
| ------ | ---------------------- | -------------- |
| `%Y`   | Year (4-digit)         | 2025           |
| `%y`   | Year (2-digit)         | 25             |
| `%m`   | Month (2-digit)        | 01–12          |
| `%b`   | Abbreviated month      | Jan            |
| `%M`   | Full month             | January        |
| `%d`   | Day of month (2-digit) | 01–31          |
| `%H`   | Hour (24-hour)         | 00–23          |
| `%h`   | Hour (12-hour)         | 01–12          |
| `%i`   | Minutes                | 00–59          |
| `%s`   | Seconds                | 00–59          |
| `%W`   | Weekday (Full)         | Monday         |
| `%a`   | Weekday (Short)        | Mon            |
*/

SELECT 
    Order_date,
    order_time,
    YEAR(order_date) Year,
    MONTH(order_date) Month,
    CURRENT_DATE() CurrentDate,
    DAY(CURRENT_DATE()) AS CURRENT__DATE,
    MONTH(CURRENT_DATE()) AS CURRENT_MONTH,
    YEAR(CURRENT_DATE()) AS CURRENT_YEAR,
	YEAR (order_date) Order_Year,
# Extract Name part of date
    DAYNAME(CURRENT_DATE()) AS CURRENT_DAY,
    MONTHNAME(CURRENT_DATE()) AS CURRENT_MONTH,
    DAYNAME(order_date) Order_Day,
    MONTHNAME(order_date) Order_Month,
# Extract part of date
    DAY(order_date) Day,
    DAYOFWEEK(order_date), # Number of days from date  1=Sunday, 7=Saturday
    dayofmonth (current_date()) as No_of_Day_In_Month,
    dayofyear (current_date()) as Number_of_Days,
    year(current_date()) - year(order_date) as Year_Gap 
FROM     pizza_dup;


# Time Related Querry
# Extract Time Parts
SELECT 
    order_time,
    HOUR(Order_time),
    MINUTE(order_time),
    SECOND(Order_time),
    CURRENT_TIME() Currenttime
FROM
    pizza_dup;

#  Convert to custom format Date
SELECT DATE_FORMAT(NOW(), '%d-%m-%Y');
SELECT DATE_FORMAT(NOW(), '%W, %M %d %Y');
SELECT DATE_FORMAT('2025-11-25', '%D-%M-%Y');        #  USE CHATGPT FOR MORE LEARNING WIHT DATE_FORMAT SPECIFIER
SELECT DATE_FORMAT('2025-11-25 16:30:00', '%d %M %Y %h:%i %p');
SELECT DATE_FORMAT('2025-11-25 16:30:00', '%h');
SELECT DATE_FORMAT('2025-11-25', '%b');
SELECT DATE_FORMAT('2025-11-25 16:30:00', '%h:%i');
SELECT DATE_FORMAT('2025-11-25 16:30:32', '%S');
SELECT DATE_FORMAT('2025-11-25', '%M');
SELECT DATE_FORMAT('2025-11-25', '%W');
SELECT DATE_FORMAT('2025-11-25', '%a');
SELECT DATE_FORMAT('2025-11-25 16:30:00', '%H');
SELECT DATE_FORMAT('2025-11-25 16:30:00', '%h');

# Add or Subtract Date / Time
# Add days, months, years
SELECT DATE_ADD('2025-11-21', INTERVAL 10 DAY);    	# Add 10 Days in string date 
SELECT DATE_ADD('2025-11-21', INTERVAL 2 MONTH);	# Add 2 Months in string date
SELECT DATE_ADD('2025-11-21', INTERVAL 2 YEAR);		# Add 2 Year in string date

# Subtract Days, Months, Years
SELECT DATE_SUB('2025-11-21', INTERVAL 5 DAY);   	# Subtract 5 Days in string date
SELECT DATE_SUB('2025-11-21', INTERVAL 5 month);   	# Subtract 5 Month in string date
SELECT DATE_SUB('2025-11-21', INTERVAL 5 year);		# Subtract 5 Years in string date

# Difference Between Two Dates
SELECT DATEDIFF('2025-11-30', '2025-11-21'); -- 9 days
# Convert String to Date
SELECT STR_TO_DATE('21-11-2025', '%d-%m-%Y');

# Two date difference using DATEDIFF()
SELECT DATEDIFF('2025-12-31', '2025-12-01') AS Days_Difference;

# Timestampiff function
SELECT TIMESTAMPDIFF(YEAR, '2000-05-10', '2025-11-25') AS Year_Difference;			# Year 
SELECT TIMESTAMPDIFF(MONTH, '2025-01-01', '2025-11-25') AS Month_Difference;	 	# Month
SELECT TIMESTAMPDIFF(DAY, '2025-01-01', '2025-11-25') AS Day_Difference;		 	# Day 
SELECT TIMESTAMPDIFF(HOUR, '2025-11-25 10:00:00', '2025-11-25 16:00:00') AS Hour_Difference;    # Hour 
SELECT TIMESTAMPDIFF(MINUTE, '2025-11-25 10:00:00', '2025-11-25 10:45:00') AS Min_Difference;	# Minute
SELECT TIMESTAMPDIFF(SECOND, '2025-11-25 10:00:00', '2025-11-25 10:00:30') AS Sec_Difference;	# Second












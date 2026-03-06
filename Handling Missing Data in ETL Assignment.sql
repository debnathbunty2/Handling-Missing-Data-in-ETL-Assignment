use physicswallah;
CREATE TABLE CustomerData (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(100),
    Monthly_Sales INT,
    Income INT,
    Region VARCHAR(100)
);
INSERT INTO CustomerData (Customer_ID, Name, City, Monthly_Sales, Income, Region) VALUES
(101, 'Rahul Mehta', 'Mumbai', 12000, 65000, 'West'),
(102, 'Anjali Rao', 'Bengaluru', NULL, NULL, 'South'),
(103, 'Suresh Iyer', 'Chennai', 15000, 72000, 'South'),
(104, 'Neha Singh', 'Delhi', NULL, NULL, 'North'),
(105, 'Amit Verma', 'Pune', 18000, 58000, NULL),
(106, 'Karan Shah', 'Ahmedabad', NULL, 61000, 'West'),
(107, 'Pooja Das', 'Kolkata', 14000, NULL, 'East'),
(108, 'Riya Kapoor', 'Jaipur', 16000, 69000, 'North');

# Identify affected rows where Region is missing
select * from CustomerData
where Region is null;

# Show the dataset after deletion.
delete from CustomerData where Customer_ID=105;

select * from CustomerData
where Region is not null;

# Mention how many records were lost.
DELETE FROM CustomerData WHERE Region IS NULL;
SELECT ROW_COUNT() AS Records_Lost; #---1

select * from customerData;

# 1.Apply forward fill
# 2.Show before vs after values
Alter table customerData
add column Monthly_Sales_after int;
UPDATE customerData SET Monthly_Sales_after = 12000 WHERE Customer_ID = 101;
UPDATE customerData SET Monthly_Sales_after = 12000 WHERE Customer_ID = 102;
UPDATE customerData SET Monthly_Sales_after = 15000 WHERE Customer_ID = 103;
UPDATE customerData SET Monthly_Sales_after = 15000 WHERE Customer_ID = 104;
UPDATE customerData SET Monthly_Sales_after = 15000 WHERE Customer_ID = 106;
UPDATE customerData SET Monthly_Sales_after = 14000 WHERE Customer_ID = 107;
UPDATE customerData SET Monthly_Sales_after = 16000 WHERE Customer_ID = 108;

#Create Income_Missing_Flag (0 = present, 1 = missing)
# Show updated dataset
select Customer_ID,Name,City,Income,
case when Income is null then 1
else 0
end as Income_Missing_Flag
 from customerData;
 
 #Count how many customers have missing income
 select count(*)  from 
 (
 select Customer_ID,Name,City,Income,
case when Income is null then 1
else 0
end as Income_Missing_Flag
 from customerData
 ) t where Income_Missing_Flag=1;
 
 select * from customerData;










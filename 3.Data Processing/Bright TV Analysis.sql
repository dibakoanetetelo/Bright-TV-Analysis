SELECT*
FROM workspace.default.viewership;

SELECT*
FROM workspace.default.user_profiles;

--How many rows in each datasets
SELECT COUNT(*) AS count_view
FROM workspace.default.viewership_sast;

SELECT COUNT(*) AS count_user
FROM workspace.default.user_profiles;

SELECT COUNT(DISTINCT UserID0)
FROM workspace.default.viewership_sast;

SELECT COUNT(DISTINCT UserID)
FROM workspace.default.user_profiles;

--Create clean view with SAST
CREATE OR REPLACE VIEW workspace.default.viewership_sast AS SELECT
UserID0,
Channel2,
from_utc_timestamp(RecordDate2, 'Africa/Johannesburg') as RecordDate_SAST, `Duration 2`
FROM workspace.default.viewership;

--check viewership
SELECT MIN(RecordDate_SAST),
MAX(RecordDATE_SAST)
FROM workspace.default.viewership_sast;

 ---check the most watched channels
 SELECT Channel2,
 COUNT(*) AS views
 FROM workspace.default.viewership_sast
 GROUP BY Channel2
 ORDER BY views DESC
 LIMIT 10;

 SELECT 'Duration2',
 COUNT(*) AS views
 FROM workspace.default.viewership_sast
 GROUP BY 'Duration2'
 ORDER BY 'Duration2'
 LIMIT 20;

 --checking viewrship by province
 SELECT Province,
 COUNT(*)
 FROM workspace.default.user_profiles
 GROUP BY Province
 ORDER BY COUNT(*) DESC;

 --How many with no soical media
 SELECT 'Social Media Handle'
 FROM workspace.default.user_profiles
 WHERE `Social Media Handle` IS NULL OR `Social Media Handle` = 'None';

--How many with no emails
 SELECT Email
 FROM workspace.default.user_profiles
 WHERE Email IS NULL OR Email='None';

--checking NULL/None values
 SELECT COUNT (Name) AS NO_NAMES,
 COUNT(Surname) AS NO_SURNAMES,
 COUNT(Email)AS NO_Emails,
 COUNT(Gender) AS NO_Gender,
 COUNT(Race) AS NO_Race,
 COUNT(Age) AS NO_Age,
 COUNT(Province) AS NO_Province
 FROM workspace.default.user_profiles
 WHERE Name IS NULL OR Name='None'
 OR Surname IS NULL OR Surname='None'
 OR Email IS NULL OR Email='None'
 OR Gender IS NULL OR Gender='None'
 OR Race IS NULL OR Race='None'
 OR Age IS NULL OR CAST(Age AS STRING)='None'
 OR Province IS NULL OR Province='None';
 

 

 SELECT Race
 FROM workspace.default.user_profiles
 WHERE Race IS NULL OR Race='None';

 SELECT Province
 FROM workspace.default.user_profiles
 WHERE Province IS NULL OR Province='None';

 SELECT Name
 FROM workspace.default.user_profiles
 WHERE Name IS NULL OR Name='None';

SELECT Surname
FROM workspace.default.user_profiles
WHERE Surname IS NULL OR Surname ='None';





 --to check the different types of age groups
 SELECT CASE
          WHEN Age < 18 THEN 'Under 18'
          WHEN Age BETWEEN 18 AND 24 THEN '18-24'
          WHEN Age BETWEEN 25 AND 34 THEN '25-34'
          WHEN Age BETWEEN 35 AND 44 THEN '35-44'
          WHEN Age BETWEEN 45 AND 54 THEN '45-54'
          WHEN Age BETWEEN 55 AND 64 THEN '55-64'
          ELSE '65+'
        END AS Age_group,
        COUNT(*)
        FROM workspace.default.user_profiles
        GROUP BY Age_group;
--Joining both tables 
SELECT *
FROM workspace.default.user_profiles AS A INNER JOIN workspace.default.viewership_sast AS B ON A.UserID = B.UserID0;

--Convert duration to minutes
SELECT HOUR(B.`Duration 2`)*60+
MINUTE(B.`Duration 2`) AS Duration_minutes
FROM workspace.default.user_profiles AS A INNER JOIN workspace.default.viewership_sast AS B ON A.UserID = B.UserID0
WHERE A.Age != 0;

--BIG CODE
CREATE OR REPLACE TABLE
workspace.default.bright_tv_enriched AS SELECT
A.UserID,
A.Name,
A.Surname,
A.Email,
A.Gender,
A.Race,
A.Age,
A.Province,
A.`Social Media Handle` AS Social_Media_Handle,
B.UserID0,
B.Channel2,
B.RecordDate_SAST,
CASE
  WHEN A.Age < 18 THEN 'Kids'
  WHEN A.Age BETWEEN 18 AND 24 THEN 'Young_adults'
  WHEN A.Age BETWEEN 25 AND 34 THEN 'Adults'
  WHEN A.Age BETWEEN 35 AND 44 THEN 'Matured adults' 
  WHEN A.Age BETWEEN 45 AND 54 THEN 'Middle_aged'
  WHEN A.Age BETWEEN 55 AND 64 THEN 'Retired adults'
  ELSE 'Pensioners'
END AS Age_group,
date_format(B.RecordDate_SAST, 'EEEE') AS Day_of_week,
CASE 
WHEN date_format(B.RecordDate_SAST, 'EEE') IN ('Sat','Sun') THEN 'Weekend'
WHEN date_format(B.RecordDate_SAST, 'EEE') IN ('Mon','Tue','Wed','Thu','Fri') THEN 'Weekday'
END AS Weekday,
CASE
WHEN date_format(B.RecordDate_SAST, 'HH:mm:ss') BETWEEN '00:00:00' AND '06:00:00' THEN 'Night'
WHEN date_format(B.RecordDate_SAST, 'HH:mm:ss') BETWEEN '06:00:00' AND '12:00:00' THEN 'Morning'
WHEN date_format(B.RecordDate_SAST, 'HH:mm:ss') BETWEEN '12:00:00' AND '18:00:00' THEN 'Afternoon'
WHEN date_format(B.RecordDate_SAST, 'HH:mm:ss') BETWEEN '18:00:00' AND '23:59:59' THEN 'Evening'
END AS Time_of_day,
HOUR(B.`Duration 2`)*60+
MINUTE(B.`Duration 2`) AS Duration_minute, 
COALESCE(A.UserID, B.UserID0) AS Sub_id
FROM workspace.default.user_profiles AS A INNER JOIN workspace.default.viewership_sast AS B ON A.UserID = B.UserID0
WHERE A.Age !=0
AND CAST(A.Province AS STRING) !='None'
AND CAST(A.Race AS STRING) !='None'
AND CAST(A.Gender AS STRING) !='None';


--checking new table
SELECT COUNT(*)
FROM workspace.default.bright_tv_enriched;

SELECT*
FROM workspace.default.bright_tv_enriched;





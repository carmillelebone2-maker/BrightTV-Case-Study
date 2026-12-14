---BrightTV Code
---Separated into User Profiles, Viewership and the Big code
------------------------------------------------------------------------------------------------------
---------------------USER PROFILES------------------------
--Pulling the entire table
SELECT * 
FROM bright_tv.tv.user_profiles;

--Checking the total number of records
SELECT
    COUNT(*) AS total_records
FROM bright_tv.tv.user_profiles;

--Identifying missing values in each column

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN UserID IS NULL THEN 1 ELSE 0 END) AS missing_userid,
    SUM(CASE WHEN Name IS NULL OR TRIM(Name) = '' THEN 1 ELSE 0 END) AS missing_name,
    SUM(CASE WHEN Surname IS NULL OR TRIM(Surname) = '' THEN 1 ELSE 0 END) AS missing_surname,
    SUM(CASE WHEN Email IS NULL OR TRIM(Email) = '' THEN 1 ELSE 0 END) AS missing_email,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Gender IS NULL OR TRIM(Gender) = '' THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN Race IS NULL OR TRIM(Race) = '' THEN 1 ELSE 0 END) AS missing_race,
    SUM(CASE WHEN Province IS NULL OR TRIM(Province) = '' THEN 1 ELSE 0 END) AS missing_province,
    SUM(CASE WHEN `Social Media Handle` IS NULL OR TRIM(`Social Media Handle`) = '' THEN 1 ELSE 0 END) AS missing_social_handle
FROM bright_tv.tv.user_profiles;

--Checking for duplicate userIDs
SELECT
    UserID,
    COUNT(*) AS duplicate_count
FROM bright_tv.tv.user_profiles
GROUP BY UserID
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

--Checking the age column
SELECT
    MIN(Age) AS minimum_age,
    MAX(Age) AS maximum_age,
    AVG(Age) AS average_age,
    COUNT(*) AS total_records

FROM bright_tv.tv.user_profiles;

---------------------------------------------------------------
----------------------VIEWERSHIP-------------------------------
--Pulling the entire viewership table
SELECT * FROM bright_tv.tv.viewership;

--Checking the total number of records
SELECT
    COUNT(*) AS total_records
FROM bright_tv.tv.viewership;

--Checking for missing values
SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN UserID0 IS NULL OR TRIM(CAST(UserID0 AS STRING)) = ''
        THEN 1 ELSE 0
    END) AS missing_userid0,
    SUM(CASE
        WHEN UserID4 IS NULL OR TRIM(CAST(UserID4 AS STRING)) = ''
        THEN 1 ELSE 0
    END) AS missing_userid4,
    SUM(CASE
        WHEN Channel2 IS NULL OR TRIM(Channel2) = ''
        THEN 1 ELSE 0
    END) AS missing_channel,
    SUM(CASE
        WHEN RecordDate2 IS NULL
        THEN 1 ELSE 0
    END) AS missing_record_date,
    SUM(CASE
        WHEN `Duration 2` IS NULL
        THEN 1 ELSE 0
    END) AS missing_duration
FROM bright_tv.tv.viewership;

--Checking the 2 userid columns
SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN UserID0 IS NOT NULL AND UserID4 IS NOT NULL
        THEN 1 ELSE 0
    END) AS both_ids_present,
    SUM(CASE
        WHEN UserID0 IS NULL AND UserID4 IS NULL
        THEN 1 ELSE 0
    END) AS both_ids_missing,
    SUM(CASE
        WHEN UserID0 IS NOT NULL AND UserID4 IS NULL
        THEN 1 ELSE 0
    END) AS only_userid0_present,
    SUM(CASE
        WHEN UserID0 IS NULL AND UserID4 IS NOT NULL
        THEN 1 ELSE 0
    END) AS only_userid4_present,
    SUM(CASE
        WHEN UserID0 IS NOT NULL
             AND UserID4 IS NOT NULL
             AND TRIM(CAST(UserID0 AS STRING))
                 <> TRIM(CAST(UserID4 AS STRING))
        THEN 1 ELSE 0
    END) AS mismatched_ids
FROM bright_tv.tv.viewership;

--Check for duplicate records
SELECT
    UserID0,
    UserID4,
    Channel2,
    RecordDate2,
    `Duration 2`,
    COUNT(*) AS duplicate_count
FROM bright_tv.tv.viewership

GROUP BY
    UserID0,
    UserID4,
    Channel2,
    RecordDate2,
    `Duration 2`
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

--Checking the data range
SELECT
    MIN(RecordDate2) AS earliest_record,
    MAX(RecordDate2) AS latest_record
FROM bright_tv.tv.viewership;

-----------------------------------------------------------------
-------------------------BIG CODE--------------------------------
WITH
--CTE 1: Preparing and classifying User Profiles
user_profiles AS 
(SELECT
    UserID,

--Classifying gender
 CASE
     WHEN Gender IS NULL OR LOWER(TRIM(Gender)) IN ('none', 'unknown', '', 'null') THEN 'Unknown'
     WHEN LOWER(TRIM(Gender)) IN ('male', 'man') THEN 'Male'
     WHEN LOWER(TRIM(Gender)) IN ('female', 'woman') THEN 'Female'
ELSE 'Unknown'
END AS gender_category,

--Cleaning the race column
CASE
     WHEN Race IS NULL OR LOWER(TRIM(Race)) IN ('none', '', 'null') THEN 'Unknown'
ELSE TRIM(Race)
END AS Race,

--Classifying provinces
CASE
     WHEN Province IS NULL OR TRIM(Province) = '' THEN 'Unknown'
     WHEN LOWER(TRIM(Province)) = 'gauteng' THEN 'Gauteng'
     WHEN LOWER(TRIM(Province)) = 'limpopo' THEN 'Limpopo'
     WHEN LOWER(TRIM(Province)) = 'mpumalanga' THEN 'Mpumalanga'
     WHEN LOWER(TRIM(Province)) IN ('north west', 'northwest') THEN 'North West'
     WHEN LOWER(TRIM(Province)) IN ('free state', 'freestate') THEN 'Free State'
     WHEN LOWER(TRIM(Province)) = 'eastern cape' THEN 'Eastern Cape'
     WHEN LOWER(TRIM(Province)) = 'western cape' THEN 'Western Cape'
     WHEN LOWER(TRIM(Province)) = 'northern cape' THEN 'Northern Cape'
     WHEN LOWER(TRIM(Province)) IN ('kwazulu-natal', 'kwazulu natal', 'kzn' ) THEN 'KwaZulu-Natal'
ELSE 'Unknown'
END AS province_category,

--Creating age groups
CASE
   WHEN Age BETWEEN 0 AND 1 THEN 'Infants'
   WHEN Age BETWEEN 2 AND 4 THEN 'Toddlers'
   WHEN Age BETWEEN 5 AND 12 THEN 'Children'
   WHEN Age BETWEEN 13 AND 17 THEN 'Teenagers'
   WHEN Age BETWEEN 18 AND 24 THEN 'Young Adults'
   WHEN Age BETWEEN 25 AND 44 THEN 'Adults'
   WHEN Age BETWEEN 45 AND 64 THEN 'Middle-aged Adults'
   WHEN Age BETWEEN 65 AND 110 THEN 'Geriatrics'
ELSE 'Unknown'
END AS age_group

FROM bright_tv.tv.user_profiles),

-- CTE 2: Preparing and classifying Viewership
viewership AS 
(SELECT COALESCE(UserID0, UserID4) AS userid,

--Converting the original UTC timestamp to South African time
FROM_UTC_TIMESTAMP (RecordDate2,'Africa/Johannesburg') AS SA_RecordDate,

--Including TV channels in the columns
Channel2 AS Channel,

--Extracting day information using South African time
DAYOFWEEK(TO_DATE(SA_RecordDate)) AS Num_of_day_of_week,
DAYNAME(TO_DATE(SA_RecordDate)) AS Day_name,

--Extracting month information
DATE_FORMAT(TO_DATE(SA_RecordDate), 'MMMM') AS Month_name,
DATE_FORMAT(TO_DATE(SA_RecordDate), 'yyyyMM') AS Month_id,

--Extracting date and time
TO_DATE(SA_RecordDate) AS Watch_date,
DATE_FORMAT(SA_RecordDate, 'HH:mm:ss') AS Time,

--Classifying weekdays and weekends
CASE
    WHEN SA_RecordDate IS NULL THEN 'Unknown'
    WHEN DAYNAME(TO_DATE(SA_RecordDate)) IN ('Sat', 'Sun') THEN 'Weekend'
ELSE 'Weekday'
END AS day_classification,

--Extracting the viewing hour
HOUR(SA_RecordDate) AS Hour_of_day,

--Creating viewing time periods
CASE
    WHEN SA_RecordDate IS NULL THEN 'Unknown'
    WHEN HOUR(SA_RecordDate) BETWEEN 0 AND 6 THEN 'Early Morning'
    WHEN HOUR(SA_RecordDate) BETWEEN 6 AND 12 THEN 'Morning'
    WHEN HOUR(SA_RecordDate) BETWEEN 12 AND 18 THEN 'Afternoon'
    WHEN HOUR(SA_RecordDate) BETWEEN 18 AND 21 THEN 'Evening'
    WHEN HOUR(SA_RecordDate) BETWEEN 21 AND 0 THEN 'Late Night'
ELSE 'Unknown'
END AS time_period,


--Creating 3 hour interval time buckets
--Combining time periods and 3-hour time buckets
CASE
    WHEN SA_RecordDate IS NULL THEN 'Unknown'
    WHEN HOUR(SA_RecordDate) BETWEEN 0 AND 6 THEN 'Early Morning (00:00 - 06:00)'
    WHEN HOUR(SA_RecordDate) BETWEEN 6 AND 12 THEN 'Morning (06:00 - 12:00)'
    WHEN HOUR(SA_RecordDate) BETWEEN 12 AND 18 THEN 'Afternoon (12:00 - 18:00)'
    WHEN HOUR(SA_RecordDate) BETWEEN 18 AND 20 THEN 'Evening (18:00 - 21:00)'
    WHEN HOUR(SA_RecordDate) BETWEEN 21 AND 23 THEN 'Late Night (21:00 - 00:00)'
ELSE 'Unknown'
END AS time_bucket,

--Converting viewing duration into hours
(CAST(DATE_FORMAT(`Duration 2`, 'HH') AS INT) * 3600 +
CAST(DATE_FORMAT(`Duration 2`, 'mm') AS INT) * 60 +
CAST(DATE_FORMAT(`Duration 2`, 'ss') AS INT)) / 3600.0 AS duration_hours,

--Classifying viewing duration (in hours)
CASE
    WHEN duration_hours IS NULL THEN 'Unknown'
    WHEN duration_hours = 0 THEN 'No Viewing Time'
    WHEN duration_hours > 0 AND duration_hours < 0.5 THEN 'Very Short' --between 0 and 30 minutes
    WHEN duration_hours BETWEEN 0.5 AND 1 THEN 'Short' --between 30 minutes and 1 hour
    WHEN duration_hours > 1 AND duration_hours <= 2 THEN 'Long'
    WHEN duration_hours > 2 THEN 'Extended'
ELSE 'Unknown'
END AS viewing_duration

FROM bright_tv.tv.viewership)

--FINAL STEP: Joining the two CTEs
SELECT COALESCE (u.UserID, v.userid) AS UserID,
    u.gender_category,
    u.Race,
    u.province_category,
    u.age_group,
    v.Channel,
    v.time_bucket,
    v.Num_of_day_of_week,
    v.Day_name,
    v.Month_name,
    v.Month_id,
    v.Watch_date,
    v.Time,
    v.day_classification,
    v.Hour_of_day,
    v.time_period,
    v.duration_hours,
    v.viewing_duration
FROM viewership v
FULL OUTER JOIN user_profiles u ON v.userid = u.UserID;

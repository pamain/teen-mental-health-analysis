/*
Teen Social Media Use, Sleep and Mental Health: SQL analysis
Database: teen_health
Table: teen_mental_health (1,200 rows, 13 columns)
*/

# SETUP

CREATE DATABASE IF NOT EXISTS teen_health;
USE teen_health;

CREATE TABLE teen_mental_health (
    age TINYINT,
    gender VARCHAR(10),
    daily_social_media_hours DECIMAL(3,1),
    platform_usage VARCHAR(20),
    sleep_hours DECIMAL(3,1),
    screen_time_before_sleep DECIMAL(3,1),
    academic_performance DECIMAL(3,2),
    physical_activity DECIMAL(3,1),
    social_interaction_level VARCHAR(10),
    stress_level TINYINT,
    anxiety_level TINYINT,
    addiction_level TINYINT,
    depression_label TINYINT
);

# Replace the path with the location of the CSV on your computer.
# Use forward slashes. Local loading must be enabled on server and client.
LOAD DATA LOCAL INFILE 'path/to/Teen_Mental_Health_Dataset.csv'
INTO TABLE teen_mental_health
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

# Check: should return 1200, then 1169 not depressed and 31 depressed
SELECT COUNT(*) FROM teen_mental_health;
SELECT depression_label, COUNT(*) AS teens
FROM teen_mental_health
GROUP BY depression_label;


# SECTION 1: OVERVIEW

# Query 1: overall averages
SELECT
    COUNT(*) AS total_teens,
    ROUND(AVG(age), 2) AS avg_age,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(screen_time_before_sleep), 2) AS avg_screen_before_sleep,
    ROUND(AVG(academic_performance), 2) AS avg_academic,
    ROUND(AVG(physical_activity), 2) AS avg_activity,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(addiction_level), 2) AS avg_addiction
FROM teen_mental_health;

# Query 2: minimum and maximum values
SELECT
    MIN(age) AS min_age, MAX(age) AS max_age,
    MIN(daily_social_media_hours) AS min_social, MAX(daily_social_media_hours) AS max_social,
    MIN(sleep_hours) AS min_sleep, MAX(sleep_hours) AS max_sleep,
    MIN(academic_performance) AS min_academic, MAX(academic_performance) AS max_academic
FROM teen_mental_health;

# Query 3: category breakdowns
SELECT 'gender' AS category, gender AS grp, COUNT(*) AS teens,
       ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM teen_mental_health), 1) AS pct
FROM teen_mental_health GROUP BY gender
UNION ALL
SELECT 'platform', platform_usage, COUNT(*),
       ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM teen_mental_health), 1)
FROM teen_mental_health GROUP BY platform_usage
UNION ALL
SELECT 'social_interaction', social_interaction_level, COUNT(*),
       ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM teen_mental_health), 1)
FROM teen_mental_health GROUP BY social_interaction_level;


# SECTION 2: GROUP COMPARISONS

# Query 4: by gender
SELECT
    gender,
    COUNT(*) AS teens,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(addiction_level), 2) AS avg_addiction,
    ROUND(AVG(academic_performance), 2) AS avg_academic
FROM teen_mental_health
GROUP BY gender;

# Query 5: by platform
SELECT
    platform_usage,
    COUNT(*) AS teens,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(addiction_level), 2) AS avg_addiction,
    ROUND(AVG(academic_performance), 2) AS avg_academic
FROM teen_mental_health
GROUP BY platform_usage;

# Query 6: by social interaction level
SELECT
    social_interaction_level,
    COUNT(*) AS teens,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(addiction_level), 2) AS avg_addiction,
    ROUND(AVG(academic_performance), 2) AS avg_academic
FROM teen_mental_health
GROUP BY social_interaction_level;


# SECTION 3: DEPRESSION PROFILE

# Query 7: depressed vs not depressed
SELECT
    depression_label,
    COUNT(*) AS teens,
    ROUND(AVG(age), 2) AS avg_age,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(screen_time_before_sleep), 2) AS avg_screen_before_sleep,
    ROUND(AVG(academic_performance), 2) AS avg_academic,
    ROUND(AVG(physical_activity), 2) AS avg_activity,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(addiction_level), 2) AS avg_addiction
FROM teen_mental_health
GROUP BY depression_label;

# Query 8: depression rate by group
SELECT 'gender' AS category, gender AS grp,
       COUNT(*) AS teens, SUM(depression_label) AS depressed,
       ROUND(AVG(depression_label) * 100, 2) AS depression_rate_pct
FROM teen_mental_health GROUP BY gender
UNION ALL
SELECT 'platform', platform_usage, COUNT(*), SUM(depression_label),
       ROUND(AVG(depression_label) * 100, 2)
FROM teen_mental_health GROUP BY platform_usage
UNION ALL
SELECT 'social_interaction', social_interaction_level, COUNT(*), SUM(depression_label),
       ROUND(AVG(depression_label) * 100, 2)
FROM teen_mental_health GROUP BY social_interaction_level;

# Query 9: four warning signs together
SELECT
    COUNT(*) AS teens_with_all_four_signs,
    SUM(depression_label) AS of_which_depressed
FROM teen_mental_health
WHERE daily_social_media_hours >= 6
  AND sleep_hours <= 5.5
  AND stress_level >= 7
  AND anxiety_level >= 7;


# SECTION 4: USAGE AND SLEEP BANDS

# Query 10: social media usage bands
SELECT
    CASE
        WHEN daily_social_media_hours < 3 THEN '1 to 3'
        WHEN daily_social_media_hours < 5 THEN '3 to 5'
        WHEN daily_social_media_hours < 6 THEN '5 to 6'
        ELSE '6 to 8'
    END AS usage_band,
    COUNT(*) AS teens,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(academic_performance), 2) AS avg_academic,
    SUM(depression_label) AS depressed,
    ROUND(AVG(depression_label) * 100, 2) AS depression_rate_pct
FROM teen_mental_health
GROUP BY usage_band
ORDER BY MIN(daily_social_media_hours);

# Query 11: sleep bands
SELECT
    CASE
        WHEN sleep_hours < 5 THEN 'Under 5'
        WHEN sleep_hours < 6.5 THEN '5 to 6.5'
        WHEN sleep_hours < 8 THEN '6.5 to 8'
        ELSE '8 and above'
    END AS sleep_band,
    COUNT(*) AS teens,
    ROUND(AVG(daily_social_media_hours), 2) AS avg_social_hours,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(anxiety_level), 2) AS avg_anxiety,
    ROUND(AVG(academic_performance), 2) AS avg_academic,
    SUM(depression_label) AS depressed,
    ROUND(AVG(depression_label) * 100, 2) AS depression_rate_pct
FROM teen_mental_health
GROUP BY sleep_band
ORDER BY MIN(sleep_hours);


-- =====================================================
-- PODCAST VIDEO-FIRST DISCOVERY FEED A/B TEST
-- Experiment ID: EXP-PODVID-014
-- SQL Analysis
-- =====================================================


-- 1. DATA AUDIT: Total users and activity rows

SELECT COUNT(*) AS total_users
FROM users_experiment_map;

SELECT COUNT(*) AS total_activity_rows
FROM daily_user_activity;


-- 2. CHECK DUPLICATE USER-DAYS

SELECT
    User_ID,
    Date,
    COUNT(*) AS duplicate_count
FROM daily_user_activity
GROUP BY User_ID, Date
HAVING COUNT(*) > 1;


-- 3. CHECK ORPHAN ACTIVITY RECORDS

SELECT COUNT(*) AS orphan_rows
FROM daily_user_activity a
LEFT JOIN users_experiment_map u
    ON a.User_ID = u.User_ID
WHERE u.User_ID IS NULL;


-- 4. CHECK MISSING PODCAST MINUTES

SELECT COUNT(*) AS missing_podcast_minutes
FROM daily_user_activity
WHERE Podcast_Minutes_Listened IS NULL;


-- 5. CHECK IMPOSSIBLE PODCAST MINUTES

SELECT COUNT(*) AS impossible_podcast_minutes
FROM daily_user_activity
WHERE Podcast_Minutes_Listened > 1440;


-- 6. CLEAN USERS

WITH clean_users AS (
    SELECT
        User_ID,
        Variant,

        CASE UPPER(TRIM(Region))
            WHEN 'NORTH AMERICA' THEN 'North America'
            WHEN 'EUROPE' THEN 'Europe'
            WHEN 'LATAM' THEN 'LATAM'
            WHEN 'APAC' THEN 'APAC'
            WHEN 'MEA' THEN 'MEA'
        END AS Region,

        Premium_Status,
        Account_Age_Days

    FROM users_experiment_map
),


-- 7. REMOVE DUPLICATE USER-DAYS

deduped_activity AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY User_ID, Date
            ORDER BY Date
        ) AS rn

    FROM daily_user_activity
),


-- 8. CLEAN ACTIVITY DATA

clean_activity AS (
    SELECT
        User_ID,
        Date,
        Podcast_Minutes_Listened AS podcast_min,
        Music_Minutes_Listened AS music_min,
        Discovery_Feed_Clicks AS clicks,
        App_Crashes AS crashes

    FROM deduped_activity

    WHERE rn = 1
      AND (
          Podcast_Minutes_Listened IS NULL
          OR Podcast_Minutes_Listened <= 1440
      )
      AND User_ID IN (
          SELECT User_ID
          FROM users_experiment_map
      )
),


-- 9. BUILD USER-LEVEL METRICS

user_metrics AS (
    SELECT
        u.User_ID,
        u.Variant,
        u.Region,
        u.Premium_Status,
        u.Account_Age_Days,

       CASE
           WHEN COUNT(a.Date) = 0 THEN 0
           WHEN COUNT(a.podcast_min) = 0 THEN NULL
           ELSE SUM(a.podcast_min) / 14.0
        END
            AS avg_daily_podcast_min,

        COALESCE(SUM(a.music_min), 0) / 14.0
            AS avg_daily_music_min,

        COALESCE(SUM(a.clicks), 0) / 14.0
            AS avg_daily_clicks,

        COALESCE(SUM(a.crashes), 0) / 14.0
            AS avg_daily_crashes,

        COUNT(a.Date) / 14.0
            AS active_day_rate,

        COALESCE(
            SUM(CASE WHEN a.podcast_min > 0 THEN 1 ELSE 0 END),
            0
        ) AS podcast_days

    FROM clean_users u

    LEFT JOIN clean_activity a
        ON u.User_ID = a.User_ID

    GROUP BY
        u.User_ID,
        u.Variant,
        u.Region,
        u.Premium_Status,
        u.Account_Age_Days
)


-- 10. FINAL VARIANT-LEVEL SUMMARY

SELECT
    Variant,
    COUNT(*) AS total_users,

    ROUND(AVG(avg_daily_podcast_min), 4)
        AS avg_daily_podcast_minutes,

    ROUND(AVG(avg_daily_music_min), 4)
        AS avg_daily_music_minutes,

    ROUND(AVG(avg_daily_clicks), 4)
        AS avg_daily_feed_clicks,

    ROUND(AVG(avg_daily_crashes), 4)
        AS avg_daily_app_crashes,

    ROUND(AVG(active_day_rate), 4)
        AS active_day_rate,

    ROUND(AVG(podcast_days), 4)
        AS avg_podcast_listening_days

FROM user_metrics
GROUP BY Variant;

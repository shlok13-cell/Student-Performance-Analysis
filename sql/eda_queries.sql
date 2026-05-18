-- =====================================================
-- STUDENT PERFORMANCE ANALYSIS PROJECT
-- Exploratory Data Analysis (EDA)
-- =====================================================

USE student_performance_analysis;

-- =====================================================
-- SECTION 1: DATASET OVERVIEW
-- =====================================================
-- STEP 1 — Basic Statistics                              --Understand overall performance distribution
--======================================================

SELECT 
    COUNT(*) AS total_students,
    ROUND(AVG(Exam_Score),2) AS average_score,
    MIN(Exam_Score) AS minimum_score,
    MAX(Exam_Score) AS maximum_score
FROM student_performance_cleaned;

-- =====================================================
-- STEP 2 — Average Study Hours
--======================================================
SELECT 
    ROUND(AVG(Hours_Studied),2) AS average_study_hours
FROM student_performance_cleaned;

-- =====================================================
-- STEP 3 — Average sleep Hours
--======================================================
SELECT 
    ROUND(AVG(Sleep_Hours),2) AS average_sleep_hours
FROM student_performance_cleaned;

-- =====================================================
-- SECTION 2 — Study Habits Analysis
--======================================================
--STEP 4 — Study Hours vs Exam Score                    --Do scores increase with study hours?
                                                        --Is there a point where improvement slows?
--======================================================
SELECT 
    Hours_Studied,
    ROUND(AVG(Exam_Score),2) AS average_exam_score
FROM student_performance_cleaned
GROUP BY Hours_Studied
ORDER BY Hours_Studied;

--======================================================
--STEP 5 — Categorize Students by Study Time            --segmentation analysis
                                                        --executive-friendly insights
--======================================================
SELECT
    CASE
        WHEN Hours_Studied <= 2 THEN 'Low Study'
        WHEN Hours_Studied BETWEEN 3 AND 5 THEN 'Moderate Study'
        ELSE 'High Study'
    END AS study_category,
    
    COUNT(*) AS total_students,
    
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY study_category;

-- =====================================================
-- SECTION 3 — Sleep Analysis
--======================================================
-- =====================================================
-- STEP 6 — Sleep Hours vs Exam Score
--======================================================
SELECT 
    Sleep_Hours,
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY Sleep_Hours
ORDER BY Sleep_Hours;

-- =====================================================
-- STEP 7 — Best Sleep Range
--======================================================
SELECT 
    CASE
        WHEN Sleep_Hours < 6 THEN 'Low Sleep'
        WHEN Sleep_Hours BETWEEN 6 AND 8 THEN 'Healthy Sleep'
        ELSE 'Extra Sleep'
    END AS sleep_category,
    
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY sleep_category;

-- =====================================================
-- SECTION 4 — Attendance Analysis
--======================================================
-- =====================================================
-- STEP 8 — Attendance Impact
--======================================================
SELECT 
    CASE
        WHEN Attendance >= 90 THEN 'Excellent Attendance'
        WHEN Attendance >= 75 THEN 'Good Attendance'
        ELSE 'Low Attendance'
    END AS attendance_category,
    
    COUNT(*) AS total_students,
    
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY attendance_category;

-- =====================================================
-- SECTION 5 —Extracurricular Activities
--======================================================
-- =====================================================
-- STEP 9 — Activity Participation Impact
--======================================================
SELECT 
    Extracurricular_Activities,
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY Extracurricular_Activities;

-- =====================================================
-- SECTION 6 —Parental Influence
--======================================================
-- =====================================================
-- STEP 10 — Parental Involvement Impact
--======================================================
SELECT 
    Parental_Involvement,
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY Parental_Involvement
ORDER BY average_score DESC;

-- =====================================================
-- SECTION 7 —Top Performers Analysis
--======================================================
-- =====================================================
-- STEP 11 — Top 10 Students
--======================================================
SELECT 
    student_id,
    Hours_Studied,
    Attendance,
    Sleep_Hours,
    Previous_Scores,
    Motivation_Level,
    Exam_Score
FROM student_performance_cleaned
ORDER BY Exam_Score DESC
LIMIT 10;

-- =====================================================
-- STEP 12 — Top 10 Students
--======================================================
SELECT 
    ROUND(AVG(Hours_Studied),2) AS avg_hours,
    ROUND(AVG(Sleep_Hours),2) AS avg_sleep,
    ROUND(AVG(Attendance),2) AS avg_attendance,
    ROUND(AVG(Previous_Scores),2) AS avg_previous_scores,
    ROUND(AVG(Exam_Score),2) AS avg_exam_score
FROM student_performance_cleaned
WHERE Exam_Score >= 85;

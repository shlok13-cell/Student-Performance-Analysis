-- =====================================================
-- SECTION 1 — WINDOW FUNCTIONS
-- =====================================================
-- STEP 1 — Rank Students by Exam Score                --analytical ranking,leaderboard systems,enterprise SQL capability
--======================================================
USE student_performance_analysis;

SELECT 
    student_id,
    Exam_Score,
    
    RANK() OVER(ORDER BY Exam_Score DESC) AS student_rank
FROM student_performance_cleaned;

-- =====================================================
-- -- STEP 2 — Rank Students Within Gender
-- =====================================================

SELECT 
    student_id,
    Gender,
    Exam_Score,
    
    RANK() OVER(
        PARTITION BY Gender
        ORDER BY Exam_Score DESC
    ) AS gender_rank
FROM student_performance_cleaned;


-- =====================================================
-- SECTION 2 — CTEs (COMMON TABLE EXPRESSIONS)
-- =====================================================
-- -- STEP 3 — Find Above Average Students
-- ===================================================
WITH average_score_cte AS (
    SELECT AVG(Exam_Score) AS avg_score
    FROM student_performance_cleaned
)

SELECT 
    student_id,
    Exam_Score
FROM student_performance_cleaned,
     average_score_cte
WHERE Exam_Score > avg_score
ORDER BY Exam_Score DESC;
-- =====================================================
--  STEP 4 — Top Performing Study Category
-- ===================================================

WITH study_groups AS (
    SELECT 
        CASE
            WHEN Hours_Studied <= 2 THEN 'Low Study'
            WHEN Hours_Studied BETWEEN 3 AND 5 THEN 'Moderate Study'
            ELSE 'High Study'
        END AS study_category,
        
        Exam_Score
    FROM student_performance_cleaned
)

SELECT 
    study_category,
    ROUND(AVG(Exam_Score),2) AS average_score
FROM study_groups
GROUP BY study_category
ORDER BY average_score DESC;
-- =====================================================
-- SECTION 3-PERFORMANCE SEGMENTATION
-- ===================================================
--  STEP 5 — Create Performance Categories
-- ===================================================

SELECT 
    student_id,
    Exam_Score,
    
    CASE
        WHEN Exam_Score >= 85 THEN 'Excellent'
        WHEN Exam_Score >= 70 THEN 'Good'
        WHEN Exam_Score >= 50 THEN 'Average'
        ELSE 'Poor'
    END AS performance_category
FROM student_performance_cleaned;
-- ===================================================
--  STEP 6 — Count Students by Performance Group
-- ===================================================

SELECT 
    CASE
        WHEN Exam_Score >= 85 THEN 'Excellent'
        WHEN Exam_Score >= 70 THEN 'Good'
        WHEN Exam_Score >= 50 THEN 'Average'
        ELSE 'Poor'
    END AS performance_category,
    
    COUNT(*) AS total_students
FROM student_performance_cleaned
GROUP BY performance_category
ORDER BY total_students DESC;


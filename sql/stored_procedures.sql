-- =====================================================
-- SECTION 5-STORED PROCEDURES
-- ===================================================
--  STEP 9 — Create Stored Procedure
-- ===================================================
USE student_performance_analysis;

DELIMITER //

CREATE PROCEDURE GetTopStudents()
BEGIN
    SELECT 
        student_id,
        Exam_Score,
        Hours_Studied,
        Attendance
    FROM student_performance_cleaned
    ORDER BY Exam_Score DESC
    LIMIT 10;
END //

DELIMITER ;

-- ===================================================
--  STEP 10 — Execute Procedure
-- ===================================================
CALL GetTopStudents();

-- ===================================================
--  STEP 11 —Procedure With Parameter
-- ===================================================
DELIMITER //

CREATE PROCEDURE GetStudentsByScore(IN min_score INT)
BEGIN
    SELECT 
        student_id,
        Exam_Score,
        Hours_Studied,
        Attendance
    FROM student_performance_cleaned
    WHERE Exam_Score >= min_score
    ORDER BY Exam_Score DESC;
END //

DELIMITER ;
-- ===================================================
--  STEP 12 — Run Parameterized Procedure
-- ==================================================
CALL GetStudentsByScore(80);

-- =====================================================
-- SECTION 6 — BUSINESS INSIGHTS QUERIES
-- ===================================================
--  STEP 13 — Identify Ideal Student Pattern
-- ===================================================
SELECT 
    ROUND(AVG(Hours_Studied),2) AS avg_hours,
    ROUND(AVG(Sleep_Hours),2) AS avg_sleep,
    ROUND(AVG(Attendance),2) AS avg_attendance
FROM student_performance_cleaned
WHERE Exam_Score >= 85;

-- ===================================================
--  STEP 14 — Best Combination for Success
-- ===================================================
SELECT 
    Motivation_Level,
    Parental_Involvement,
    
    ROUND(AVG(Exam_Score),2) AS average_score
FROM student_performance_cleaned
GROUP BY Motivation_Level, Parental_Involvement
ORDER BY average_score DESC;
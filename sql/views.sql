-- =====================================================
-- SECTION 4-VIEWS
-- ===================================================
--  STEP 7 — Create High Performers View
-- ===================================================
USE student_performance_analysis;

CREATE VIEW high_performers AS
SELECT 
    student_id,
    Hours_Studied,
    Attendance,
    Sleep_Hours,
    Motivation_Level,
    Exam_Score
FROM student_performance_cleaned
WHERE Exam_Score >= 85;

-- ===================================================
--  STEP 8 — Use the View
-- ===================================================

SELECT *
FROM high_performers;
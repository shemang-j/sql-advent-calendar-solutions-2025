-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH ranked AS (
  SELECT
    subject,
    score,
    quiz_date,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date) AS rn_asc,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date DESC) AS rn_desc
  FROM daily_quiz_scores
)

SELECT
  subject,
  MAX(CASE WHEN rn_asc = 1 THEN score END) AS first_score,
  MAX(CASE WHEN rn_desc = 1 THEN score END) AS last_score,
  MAX(CASE WHEN rn_desc = 1 THEN score END)
  - MAX(CASE WHEN rn_asc = 1 THEN score END) AS score_improvement
FROM ranked
GROUP BY subject;

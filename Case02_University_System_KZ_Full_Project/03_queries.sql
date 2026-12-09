-- =====================================================================
-- CASE 02: UNIVERSITY MANAGEMENT SYSTEM (Университет жүйесі)
-- 03_queries.sql - Барлық міндетті SQL модульдері (1-6 модульдер)
-- =====================================================================

-- 1-МОДУЛЬ: СҮЗУ ЖӘНЕ ШЫҒАРУ
SELECT DISTINCT academic_degree AS ғылыми_дәреже FROM teachers;

SELECT student_id, first_name AS аты, last_name AS тегі, group_id AS топ_id
FROM students 
WHERE status_id = 1 AND grant_holder = TRUE AND group_id IN (1, 2, 3);

SELECT course_code AS пән_коды, course_name AS пән_атауы, credits AS кредит_саны
FROM courses 
WHERE (course_name LIKE '%Алгоритм%' OR course_name LIKE '%қауіпсіздік%' OR course_code LIKE 'CS%')
  AND credits = 5;

SELECT enrollment_id, midterm_score AS аралық_бақылау, final_score AS емтихан, total_score AS қорытынды_балл, letter_grade AS әріптік_баға
FROM grades 
WHERE total_score BETWEEN 80.00 AND 94.99 
ORDER BY total_score DESC 
LIMIT 15;

SELECT payment_id, fee_id, amount_paid AS төленген_сома, payment_method AS төлем_тәсілі, payment_date AS күні
FROM payments 
WHERE NOT payment_method = 'Қолма-қол ақша' AND amount_paid > 400000;

SELECT course_code AS пән_коды, course_name AS пән_атауы, department_id AS кафедра_id
FROM courses 
WHERE is_elective = FALSE AND department_id IN (1, 2) 
ORDER BY course_code;

SELECT room_number AS аудитория, building AS ғимарат, capacity AS сыйымдылық, room_type AS түрі
FROM classrooms 
WHERE building = 'Бас ғимарат' AND capacity BETWEEN 50 AND 100;

SELECT student_id, first_name AS аты, last_name AS тегі, status_id AS статус_id, email
FROM students 
WHERE status_id NOT IN (1) 
ORDER BY last_name;

-- 2-МОДУЛЬ: АГРЕГАТТАУ
SELECT COUNT(*) AS белсенді_студенттер_саны FROM students WHERE status_id = 1;
SELECT SUM(amount_paid) AS жалпы_түсім_тг FROM payments;
SELECT ROUND(AVG(total_score), 2) AS орташа_балл, ROUND(AVG(gpa_point), 2) AS орташа_gpa FROM grades;
SELECT MIN(salary) AS минималды_жалақы, MAX(salary) AS максималды_жалақы FROM teachers;
SELECT SUM(amount_due - discount_amount) AS жалпы_қарыз_тг FROM tuition_fees WHERE payment_status IN ('Мерзімі өткен', 'Төленбеген');

-- 3-МОДУЛЬ: ТОПТАУ ЖӘНЕ СҮЗУ (GROUP BY + HAVING)
SELECT department_id AS кафедра_id, COUNT(teacher_id) AS оқытушы_саны, ROUND(AVG(salary), 2) AS орташа_жалақы
FROM teachers
WHERE hire_date < '2025-01-01'
GROUP BY department_id
HAVING AVG(salary) > 500000;

SELECT e.student_id AS студент_id, COUNT(g.grade_id) AS қарыз_пәндер_саны
FROM enrollments e
JOIN grades g ON e.enrollment_id = g.enrollment_id
WHERE g.letter_grade = 'F'
GROUP BY e.student_id
HAVING COUNT(g.grade_id) >= 1;

SELECT payment_method AS төлем_тәсілі, COUNT(*) AS транзакция_саны, SUM(amount_paid) AS жалпы_сома
FROM payments
WHERE payment_date >= '2026-01-01'
GROUP BY payment_method
HAVING SUM(amount_paid) > 10000000;

SELECT e.course_id AS пән_id, COUNT(*) AS студент_саны, ROUND(AVG(g.total_score), 2) AS орташа_балл
FROM enrollments e
JOIN grades g ON e.enrollment_id = g.enrollment_id
WHERE e.semester_id = 10
GROUP BY e.course_id
HAVING AVG(g.total_score) < 75.00;

SELECT group_id AS топ_id, COUNT(student_id) AS студенттер_саны
FROM students
WHERE status_id = 1
GROUP BY group_id
HAVING COUNT(student_id) > 12;

-- 4-МОДУЛЬ: РЕЛЯЦИЯЛЫҚ JOIN (Аналитикалық есептер)
-- 4.1 Факультеттер бойынша орташа GPA
SELECT f.faculty_name AS факультет, COUNT(DISTINCT s.student_id) AS студент_саны, ROUND(AVG(g.gpa_point), 2) AS орташа_gpa
FROM faculties f
INNER JOIN departments d ON f.faculty_id = d.faculty_id
INNER JOIN programs p ON d.department_id = p.department_id
INNER JOIN groups gr ON p.program_id = gr.program_id
INNER JOIN students s ON gr.group_id = s.group_id
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY f.faculty_name
ORDER BY орташа_gpa DESC;

-- 4.2 Оқу ақысы бойынша берешегі бар студенттер
SELECT s.student_id, s.first_name || ' ' || s.last_name AS студент_аты_жөні, gr.group_name AS тобы, sem.semester_name AS семестр,
       (tf.amount_due - tf.discount_amount) AS қарыз_сомасы, tf.payment_status AS статус
FROM tuition_fees tf
INNER JOIN students s ON tf.student_id = s.student_id
INNER JOIN groups gr ON s.group_id = gr.group_id
INNER JOIN semesters sem ON tf.semester_id = sem.semester_id
WHERE tf.payment_status IN ('Мерзімі өткен', 'Ішінара төленді', 'Төленбеген')
ORDER BY қарыз_сомасы DESC;

-- 4.3 Оқытушылардың апталық жүктемесі
SELECT t.teacher_id, t.last_name || ' ' || t.first_name AS оқытушы, d.department_name AS кафедра, COUNT(sch.schedule_id) AS апталық_сабақ_саны
FROM teachers t
INNER JOIN departments d ON t.department_id = d.department_id
INNER JOIN schedules sch ON t.teacher_id = sch.teacher_id
GROUP BY t.teacher_id, оқытушы, d.department_name
ORDER BY апталық_сабақ_саны DESC;

-- 4.4 LEFT JOIN: Барлық пәндер
SELECT c.course_code AS код, c.course_name AS пән_атауы, COUNT(e.enrollment_id) AS жазылғандар_саны
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name
ORDER BY жазылғандар_саны ASC;

-- 4.5 LEFT JOIN: Төленбеген шоттар
SELECT tf.fee_id, tf.student_id, tf.amount_due AS есептелген_сома, tf.payment_status AS статус, p.payment_id
FROM tuition_fees tf
LEFT JOIN payments p ON tf.fee_id = p.fee_id
WHERE p.payment_id IS NULL AND tf.amount_due > 0;

-- 4.6 RIGHT JOIN: Аудиториялар жүктемесі
SELECT sch.schedule_id, sch.day_of_week AS күн, sch.start_time AS уақыты, cl.room_number AS аудитория, cl.building AS ғимарат
FROM schedules sch
RIGHT JOIN classrooms cl ON sch.classroom_id = cl.classroom_id
ORDER BY cl.room_number;

-- 4.7 FULL OUTER JOIN: Кафедралар мен оқытушылар
SELECT d.department_name AS кафедра, t.last_name AS оқытушы_тегі, t.academic_degree AS дәрежесі
FROM departments d
FULL OUTER JOIN teachers t ON d.department_id = t.department_id;

-- 4.8 UNION: Академиялық және қаржылық қарыздар
SELECT s.student_id, s.last_name AS тегі, 'Академиялық қарыз (F)' AS қарыз_түрі
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.status = 'Қарыз (F)'
UNION
SELECT s.student_id, s.last_name AS тегі, 'Қаржылық қарыз (Оқу ақысы)' AS қарыз_түрі
FROM students s
JOIN tuition_fees tf ON s.student_id = tf.student_id
WHERE tf.payment_status = 'Мерзімі өткен';

-- 5-МОДУЛЬ: ШАРТТЫ ЛОГИКА (CASE WHEN)
SELECT s.student_id, s.last_name AS тегі, ROUND(AVG(g.gpa_point), 2) AS gpa,
    CASE 
        WHEN AVG(g.gpa_point) >= 3.67 THEN 'Қызыл дипломға үміткер'
        WHEN AVG(g.gpa_point) >= 3.00 THEN 'Екпінді (Жоғары шәкіртақы)'
        WHEN AVG(g.gpa_point) >= 2.00 THEN 'Қанағаттанарлық'
        ELSE 'Оқудан шығарылу қаупі бар'
    END AS академиялық_деңгейі
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id, s.last_name;

SELECT teacher_id, last_name AS тегі, academic_degree AS дәрежесі, salary AS жалақы,
    CASE academic_degree
        WHEN 'Профессор' THEN ROUND(salary * 0.25, 2)
        WHEN 'Қауымдастырылған профессор' THEN ROUND(salary * 0.15, 2)
        WHEN 'Аға оқытушы' THEN ROUND(salary * 0.10, 2)
        ELSE ROUND(salary * 0.05, 2)
    END AS ғылыми_үстемеақы
FROM teachers;

SELECT e.student_id,
    COUNT(CASE WHEN a.status = 'Қатысты' THEN 1 END) AS қатысқан_саны,
    COUNT(CASE WHEN a.status = 'Қатыспады' THEN 1 END) AS жіберген_саны,
    CASE 
        WHEN COUNT(CASE WHEN a.status = 'Қатыспады' THEN 1 END) >= 3 THEN 'Емтиханға жіберілмейді (Көп қалдырған)'
        WHEN COUNT(CASE WHEN a.status = 'Қатыспады' THEN 1 END) BETWEEN 1 AND 2 THEN 'Ескерту'
        ELSE 'Үздік қатысу'
    END AS тәртіп_статусы
FROM enrollments e
JOIN attendance a ON e.enrollment_id = a.enrollment_id
GROUP BY e.student_id;

SELECT fee_id, student_id, amount_due AS сомасы,
    CASE 
        WHEN amount_due = 0 THEN 'Мемлекеттік білім гранты'
        WHEN amount_due >= 600000 THEN 'Жоғары тариф (IT / Магистратура)'
        ELSE 'Стандартты ақылы бөлім'
    END AS қаржылық_санат
FROM tuition_fees;

-- 6-МОДУЛЬ: ДЕРЕКТЕРДІ БАСҚАРУ (UPDATE, DELETE, ALTER, DROP)
UPDATE tuition_fees
SET discount_amount = amount_due * 0.10
WHERE semester_id = 10 AND amount_due > 0 AND student_id IN (
    SELECT e.student_id FROM enrollments e JOIN grades g ON e.enrollment_id = g.enrollment_id GROUP BY e.student_id HAVING AVG(g.gpa_point) >= 3.80
);

UPDATE students
SET status_id = 3
WHERE student_id IN (
    SELECT e.student_id FROM enrollments e JOIN grades g ON e.enrollment_id = g.enrollment_id WHERE g.letter_grade = 'F' GROUP BY e.student_id HAVING COUNT(*) >= 3
);

DELETE FROM attendance WHERE remarks = 'Тест қатесі';

ALTER TABLE courses ADD COLUMN lab_hours INT NOT NULL DEFAULT 15 CHECK (lab_hours >= 0);
ALTER TABLE faculties ALTER COLUMN phone TYPE VARCHAR(30);

CREATE TABLE temp_old_schedules (id INT, note TEXT);
DROP TABLE temp_old_schedules;

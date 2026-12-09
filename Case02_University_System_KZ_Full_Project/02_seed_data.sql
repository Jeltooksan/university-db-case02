-- =====================================================================
-- CASE 02: UNIVERSITY MANAGEMENT SYSTEM (Университет жүйесі)
-- 02_seed_data.sql - Тестілік деректерді енгізу (DML)
-- =====================================================================

-- 1. Академиялық статустар (4)
INSERT INTO academic_statuses (status_name, description) VALUES
('Белсенді', 'Ағымдағы курста білім алуда'),
('Академиялық демалыс', 'Денсаулығына немесе отбасылық жағдайына байланысты демалыста'),
('Оқудан шығарылған', 'Академиялық үлгермеушілік немесе төлем жасамағаны үшін шығарылған'),
('Түлек', 'Оқу бағдарламасын толық аяқтаған');

-- 2. Факультеттер (5)
INSERT INTO faculties (faculty_name, dean_name, building, phone) VALUES
('Ақпараттық технологиялар факультеті', 'Ахметов Б.Қ.', 'Бас ғимарат', '+77272001101'),
('Экономика және бизнес факультеті', 'Сүлейменова А.М.', 'Б корпусы', '+77272001102'),
('Инженерлік-техникалық факультет', 'Нұрпейісов Т.Е.', 'Зертханалық корпус', '+77272001103'),
('Жаратылыстану ғылымдары факультеті', 'Ким Е.В.', 'В корпусы', '+77272001104'),
('Құқық және халықаралық қатынастар факультеті', 'Омаров Д.С.', 'Г корпусы', '+77272001105');

-- 3. Кафедралар (10)
INSERT INTO departments (faculty_id, department_name, head_name, office_room) VALUES
(1, 'Бағдарламалық инженерия кафедрасы', 'Ысқақов Р.Т.', '101A'),
(1, 'Ақпараттық жүйелер кафедрасы', 'Бекенова Г.А.', '105A'),
(1, 'Киберқауіпсіздік кафедрасы', 'Садықов М.Н.', '110A'),
(2, 'Қаржы және есеп кафедрасы', 'Тілеубергенова Л.Қ.', '201B'),
(2, 'Менеджмент және маркетинг кафедрасы', 'Жұмабаев Е.О.', '208B'),
(3, 'Автоматтандыру және робототехника кафедрасы', 'Әлиев Қ.Р.', '302L'),
(3, 'Энергетика кафедрасы', 'Болатов А.С.', '310L'),
(4, 'Жоғары математика кафедрасы', 'Пак В.И.', '401C'),
(5, 'Құқықтану кафедрасы', 'Қасымов Н.Ж.', '501D'),
(5, 'Халықаралық қатынастар кафедрасы', 'Дәулетова З.Б.', '505D');

-- 4. Білім беру бағдарламалары (10)
INSERT INTO programs (department_id, program_code, program_name, degree_level, annual_tuition) VALUES
(1, '6B06101', 'Бағдарламалық инженерия', 'Бакалавриат', 1200000),
(2, '6B06102', 'Ақпараттық жүйелер', 'Бакалавриат', 1150000),
(3, '6B06301', 'Киберқауіпсіздік жүйелері', 'Бакалавриат', 1250000),
(4, '6B04101', 'Қаржы және аналитика', 'Бакалавриат', 1050000),
(5, '6B04102', 'Цифрлық маркетинг', 'Бакалавриат', 980000),
(6, '6B07101', 'Робототехника және мехатроника', 'Бакалавриат', 1100000),
(7, '6B07102', 'Электр энергетикасы', 'Бакалавриат', 1000000),
(8, '6B05401', 'Қолданбалы математика', 'Бакалавриат', 900000),
(9, '6B04201', 'Корпоративтік құқық', 'Бакалавриат', 1100000),
(1, '7M06101', 'Жоғары жүктемелі жүйелер архитектурасы', 'Магистратура', 1450000);

-- 5. Академиялық топтар (12)
INSERT INTO groups (program_id, group_name, admission_year, curator_name) VALUES
(1, 'БИ-24-1', 2024, 'Ысқақов Р.Т.'),
(1, 'БИ-24-2', 2024, 'Мұратов А.Б.'),
(2, 'АЖ-24-1', 2024, 'Бекенова Г.А.'),
(2, 'АЖ-23-1', 2023, 'Төлегенова С.М.'),
(3, 'КҚ-24-1', 2024, 'Садықов М.Н.'),
(4, 'ҚАР-24-1', 2024, 'Тілеубергенова Л.Қ.'),
(5, 'МРК-24-1', 2024, 'Жұмабаев Е.О.'),
(6, 'РОБ-24-1', 2024, 'Әлиев Қ.Р.'),
(7, 'ЭЛ-23-1', 2023, 'Болатов А.С.'),
(8, 'МАТ-24-1', 2024, 'Пак В.И.'),
(9, 'ҚҰҚ-24-1', 2024, 'Қасымов Н.Ж.'),
(10, 'МБИ-25-1', 2025, 'Ысқақов Р.Т.');

-- 6. Семестрлер (10)
INSERT INTO semesters (semester_name, academic_year, start_date, end_date, is_current) VALUES
('Күзгі 2022', '2022-2023', '2022-09-01', '2022-12-25', FALSE),
('Көктемгі 2023', '2022-2023', '2023-01-20', '2023-05-25', FALSE),
('Күзгі 2023', '2023-2024', '2023-09-01', '2023-12-25', FALSE),
('Көктемгі 2024', '2023-2024', '2024-01-20', '2024-05-25', FALSE),
('Күзгі 2024', '2024-2025', '2024-09-01', '2024-12-25', FALSE),
('Көктемгі 2025', '2024-2025', '2025-01-20', '2025-05-25', FALSE),
('Жазғы 2025', '2024-2025', '2025-06-02', '2025-07-15', FALSE),
('Күзгі 2025', '2025-2026', '2025-09-01', '2025-12-25', FALSE),
('Көктемгі 2026', '2025-2026', '2026-01-20', '2026-05-25', FALSE),
('Күзгі 2026', '2026-2027', '2026-09-01', '2026-12-25', TRUE);

-- 7. Аудиториялар (15)
INSERT INTO classrooms (room_number, building, capacity, room_type)
SELECT 
    'Ауд-' || (100 + g),
    CASE WHEN g % 3 = 0 THEN 'Бас ғимарат' WHEN g % 3 = 1 THEN 'Б корпусы' ELSE 'Зертханалық корпус' END,
    25 + (g % 5) * 20,
    CASE WHEN g % 4 = 0 THEN 'Дәріс залы' WHEN g % 4 = 1 THEN 'Компьютерлік класс' WHEN g % 4 = 2 THEN 'Зертхана' ELSE 'Семинар бөлмесі' END
FROM generate_series(1, 15) AS g;

-- 8. Оқытушылар (25)
INSERT INTO teachers (department_id, first_name, last_name, academic_degree, email, hire_date, salary)
SELECT
    (g % 10) + 1,
    (ARRAY['Асхат','Данияр','Айгүл','Ерлан','Мәдина','Тимур','Жанар','Руслан','Сәуле','Алмас'])[1 + (g % 10)],
    (ARRAY['Сәрсенов','Құрманғалиев','Байжанова','Оспанов','Нұрғалиева','Төлеуов','Аманжолова','Есенғалиев','Қадырова','Мұхамеджанов'])[1 + ((g * 3) % 10)] || '_' || g,
    (ARRAY['Оқытушы','Аға оқытушы','Қауымдастырылған профессор','Профессор'])[1 + (g % 4)],
    'teacher' || g || '@university.edu.kz',
    DATE '2015-09-01' + (g * 90),
    350000 + (g % 4) * 120000
FROM generate_series(1, 25) AS g;

-- 9. Оқу пәндері (15)
INSERT INTO courses (department_id, course_code, course_name, credits, is_elective) VALUES
(1, 'CS101', 'Алгоритмдер және деректер құрылымы', 5, FALSE),
(2, 'DB201', 'SQL және деректер қорын басқару', 5, FALSE),
(1, 'WEB202', 'Веб-бағдарламалау және Frontend', 4, FALSE),
(3, 'SEC301', 'Желілік қауіпсіздік негіздері', 5, FALSE),
(8, 'MAT101', 'Дискретті математика', 4, FALSE),
(4, 'FIN105', 'Корпоративтік қаржы', 4, FALSE),
(5, 'MKT210', 'Цифрлық маркетинг және аналитика', 3, TRUE),
(6, 'ROB110', 'Робототехникаға кіріспе', 5, FALSE),
(7, 'EL205', 'Электротехника және электр тізбектері', 4, FALSE),
(9, 'LAW102', 'ҚР Азаматтық құқығы', 4, FALSE),
(1, 'GO305', 'Go тіліндегі жоғары жүктемелі жүйелер', 5, TRUE),
(2, 'SYS220', 'Linux операциялық жүйелері', 4, FALSE),
(8, 'STAT201', 'Ықтималдықтар теориясы және статистика', 4, FALSE),
(5, 'PM301', 'IT-жобаларды басқару', 3, TRUE),
(10, 'IR101', 'Әлемдік экономика', 3, TRUE);

-- 10. Студенттер (160 жазба)
INSERT INTO students (group_id, status_id, first_name, last_name, iin, email, birth_date, grant_holder)
SELECT
    (g % 12) + 1,
    CASE WHEN g % 25 = 0 THEN 3 WHEN g % 18 = 0 THEN 2 ELSE 1 END,
    (ARRAY['Әлихан','Аружан','Санжар','Диана','Нұрсұлтан','Әмина','Бекзат','Томирис','Ерасыл','Айзере'])[1 + (g % 10)],
    (ARRAY['Қайратұлы','Серікқызы','Болатұлы','Маратқызы','Асқарұлы','Ерланқызы','Талғатұлы','Дәулетқызы','Бақытұлы','Нұрланқызы'])[1 + ((g * 7) % 10)] || '_' || g,
    LPAD((40000000000 + g)::TEXT, 12, '0'),
    'student' || g || '@edu.kz',
    DATE '2004-01-15' + (g * 7),
    (g % 3 = 0)
FROM generate_series(1, 160) AS g;

-- 11. Сабақ кестесі (60 жазба)
INSERT INTO schedules (group_id, course_id, teacher_id, classroom_id, semester_id, day_of_week, start_time, end_time)
SELECT
    (g % 12) + 1,
    (g % 15) + 1,
    (g % 25) + 1,
    (g % 15) + 1,
    10,
    (ARRAY['Дүйсенбі','Сейсенбі','Сәрсенбі','Бейсенбі','Жұма'])[1 + (g % 5)],
    TIME '09:00:00' + ((g % 5) * INTERVAL '90 minutes'),
    TIME '10:20:00' + ((g % 5) * INTERVAL '90 minutes')
FROM generate_series(1, 60) AS g;

-- 12. Пәндерге тіркелу - Enrollments (640 жазба)
INSERT INTO enrollments (student_id, course_id, semester_id, enrollment_date, status)
SELECT
    s.student_id,
    ((s.student_id + c) % 15) + 1,
    10,
    DATE '2026-08-25',
    CASE WHEN (s.student_id + c) % 14 = 0 THEN 'Қарыз (F)' ELSE 'Аяқталған' END
FROM students s
CROSS JOIN generate_series(1, 4) AS c;

-- 13. Бағалар - Grades (640 жазба)
INSERT INTO grades (enrollment_id, midterm_score, final_score, letter_grade, gpa_point)
SELECT
    e.enrollment_id,
    CASE WHEN e.status = 'Қарыз (F)' THEN 35 + (e.enrollment_id % 15) ELSE 65 + (e.enrollment_id % 35) END,
    CASE WHEN e.status = 'Қарыз (F)' THEN 30 + (e.enrollment_id % 18) ELSE 68 + (e.enrollment_id % 32) END,
    CASE 
        WHEN e.status = 'Қарыз (F)' THEN 'F'
        WHEN (e.enrollment_id % 35) > 28 THEN 'A'
        WHEN (e.enrollment_id % 35) > 20 THEN 'B+'
        WHEN (e.enrollment_id % 35) > 10 THEN 'B'
        ELSE 'C+'
    END,
    CASE 
        WHEN e.status = 'Қарыз (F)' THEN 0.00
        WHEN (e.enrollment_id % 35) > 28 THEN 4.00
        WHEN (e.enrollment_id % 35) > 20 THEN 3.33
        WHEN (e.enrollment_id % 35) > 10 THEN 3.00
        ELSE 2.33
    END
FROM enrollments e;

-- 14. Сабаққа қатысу - Attendance (1280 жазба)
INSERT INTO attendance (enrollment_id, schedule_id, lesson_date, status, remarks)
SELECT
    e.enrollment_id,
    (e.enrollment_id % 60) + 1,
    DATE '2026-09-07' + (w * 7),
    CASE WHEN (e.enrollment_id + w) % 9 = 0 THEN 'Қатыспады' WHEN (e.enrollment_id + w) % 7 = 0 THEN 'Кешікті' ELSE 'Қатысты' END,
    CASE WHEN (e.enrollment_id + w) % 9 = 0 THEN 'Себепсіз қалды' ELSE NULL END
FROM enrollments e
CROSS JOIN generate_series(1, 2) AS w;

-- 15. Оқу ақысын есептеу - Tuition Fees (320 жазба)
INSERT INTO tuition_fees (student_id, semester_id, amount_due, discount_amount, due_date, payment_status)
SELECT
    s.student_id,
    sem,
    CASE WHEN s.grant_holder THEN 0 ELSE p.annual_tuition / 2 END,
    CASE WHEN NOT s.grant_holder AND s.student_id % 10 = 0 THEN 50000 ELSE 0 END,
    CASE WHEN sem = 9 THEN DATE '2026-02-15' ELSE DATE '2026-09-15' END,
    CASE 
        WHEN s.grant_holder THEN 'Мемлекеттік грант'
        WHEN s.student_id % 8 = 0 THEN 'Мерзімі өткен'
        WHEN s.student_id % 6 = 0 THEN 'Ішінара төленді'
        ELSE 'Төленді'
    END
FROM students s
JOIN groups g ON s.group_id = g.group_id
JOIN programs p ON g.program_id = p.program_id
CROSS JOIN (VALUES (9), (10)) AS t(sem);

-- 16. Төлемдер - Payments (~240+ жазба)
INSERT INTO payments (fee_id, amount_paid, payment_date, payment_method, transaction_ref)
SELECT
    tf.fee_id,
    CASE WHEN tf.payment_status = 'Ішінара төленді' THEN (tf.amount_due - tf.discount_amount) / 2 ELSE (tf.amount_due - tf.discount_amount) END,
    tf.due_date - INTERVAL '3 days',
    (ARRAY['Kaspi QR','Банк картасы','Банктік аударым','Қолма-қол ақша'])[1 + (tf.fee_id % 4)],
    'TXN-2026-' || LPAD(tf.fee_id::TEXT, 6, '0')
FROM tuition_fees tf
WHERE tf.payment_status IN ('Төленді', 'Ішінара төленді');

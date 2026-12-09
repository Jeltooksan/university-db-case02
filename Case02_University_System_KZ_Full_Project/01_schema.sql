-- =====================================================================
-- CASE 02: UNIVERSITY MANAGEMENT SYSTEM (Университет жүйесі)
-- 01_schema.sql - Деректер қорының құрылымы (DDL, 16 кесте, 3NF)
-- =====================================================================

-- 1. Академиялық статустар анықтамалығы
CREATE TABLE academic_statuses (
    status_id SERIAL PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- 2. Факультеттер
CREATE TABLE faculties (
    faculty_id SERIAL PRIMARY KEY,
    faculty_name VARCHAR(150) NOT NULL UNIQUE,
    dean_name VARCHAR(100) NOT NULL,
    building VARCHAR(50) NOT NULL,
    phone VARCHAR(20)
);

-- 3. Кафедралар
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    faculty_id INT NOT NULL REFERENCES faculties(faculty_id) ON DELETE RESTRICT,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    head_name VARCHAR(100) NOT NULL,
    office_room VARCHAR(20)
);

-- 4. Білім беру бағдарламалары
CREATE TABLE programs (
    program_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    program_code VARCHAR(20) NOT NULL UNIQUE,
    program_name VARCHAR(150) NOT NULL,
    degree_level VARCHAR(30) NOT NULL CHECK (degree_level IN ('Бакалавриат', 'Магистратура', 'Докторантура')),
    annual_tuition NUMERIC(10, 2) NOT NULL CHECK (annual_tuition > 0)
);

-- 5. Академиялық топтар
CREATE TABLE groups (
    group_id SERIAL PRIMARY KEY,
    program_id INT NOT NULL REFERENCES programs(program_id) ON DELETE RESTRICT,
    group_name VARCHAR(30) NOT NULL UNIQUE,
    admission_year INT NOT NULL CHECK (admission_year BETWEEN 2020 AND 2030),
    curator_name VARCHAR(100)
);

-- 6. Студенттер
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    group_id INT NOT NULL REFERENCES groups(group_id) ON DELETE RESTRICT,
    status_id INT NOT NULL DEFAULT 1 REFERENCES academic_statuses(status_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    iin VARCHAR(12) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    birth_date DATE NOT NULL CHECK (birth_date < '2010-01-01'),
    grant_holder BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 7. Оқытушылар
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    academic_degree VARCHAR(50) NOT NULL CHECK (academic_degree IN ('Оқытушы', 'Аға оқытушы', 'Қауымдастырылған профессор', 'Профессор')),
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0)
);

-- 8. Оқу пәндері
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 10),
    is_elective BOOLEAN NOT NULL DEFAULT FALSE
);

-- 9. Семестрлер
CREATE TABLE semesters (
    semester_id SERIAL PRIMARY KEY,
    semester_name VARCHAR(50) NOT NULL UNIQUE,
    academic_year VARCHAR(15) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK (end_date > start_date)
);

-- 10. Аудиториялар
CREATE TABLE classrooms (
    classroom_id SERIAL PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL UNIQUE,
    building VARCHAR(50) NOT NULL,
    capacity INT NOT NULL CHECK (capacity BETWEEN 10 AND 500),
    room_type VARCHAR(40) NOT NULL CHECK (room_type IN ('Дәріс залы', 'Зертхана', 'Семинар бөлмесі', 'Компьютерлік класс'))
);

-- 11. Сабақ кестесі
CREATE TABLE schedules (
    schedule_id SERIAL PRIMARY KEY,
    group_id INT NOT NULL REFERENCES groups(group_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    teacher_id INT NOT NULL REFERENCES teachers(teacher_id) ON DELETE RESTRICT,
    classroom_id INT NOT NULL REFERENCES classrooms(classroom_id) ON DELETE RESTRICT,
    semester_id INT NOT NULL REFERENCES semesters(semester_id) ON DELETE CASCADE,
    day_of_week VARCHAR(20) NOT NULL CHECK (day_of_week IN ('Дүйсенбі', 'Сейсенбі', 'Сәрсенбі', 'Бейсенбі', 'Жұма', 'Сенбі')),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    CHECK (end_time > start_time)
);

-- 12. Пәндерге тіркелу (Enrollments)
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES courses(course_id) ON DELETE RESTRICT,
    semester_id INT NOT NULL REFERENCES semesters(semester_id) ON DELETE RESTRICT,
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'Тіркелген' CHECK (status IN ('Тіркелген', 'Аяқталған', 'Бас тартқан', 'Қарыз (F)')),
    UNIQUE (student_id, course_id, semester_id)
);

-- 13. Бағалар және GPA балдары
CREATE TABLE grades (
    grade_id SERIAL PRIMARY KEY,
    enrollment_id INT NOT NULL UNIQUE REFERENCES enrollments(enrollment_id) ON DELETE CASCADE,
    midterm_score NUMERIC(5, 2) NOT NULL CHECK (midterm_score BETWEEN 0 AND 100),
    final_score NUMERIC(5, 2) NOT NULL CHECK (final_score BETWEEN 0 AND 100),
    total_score NUMERIC(5, 2) GENERATED ALWAYS AS (ROUND(midterm_score * 0.4 + final_score * 0.6, 2)) STORED,
    letter_grade VARCHAR(2) NOT NULL CHECK (letter_grade IN ('A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D+', 'D', 'F')),
    gpa_point NUMERIC(3, 2) NOT NULL CHECK (gpa_point BETWEEN 0.00 AND 4.00),
    graded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 14. Сабаққа қатысу журналы
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    enrollment_id INT NOT NULL REFERENCES enrollments(enrollment_id) ON DELETE CASCADE,
    schedule_id INT NOT NULL REFERENCES schedules(schedule_id) ON DELETE CASCADE,
    lesson_date DATE NOT NULL,
    status VARCHAR(25) NOT NULL CHECK (status IN ('Қатысты', 'Қатыспады', 'Кешікті', 'Себепті')),
    remarks VARCHAR(200)
);

-- 15. Оқу ақысын есептеу
CREATE TABLE tuition_fees (
    fee_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    semester_id INT NOT NULL REFERENCES semesters(semester_id) ON DELETE RESTRICT,
    amount_due NUMERIC(10, 2) NOT NULL CHECK (amount_due >= 0),
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0),
    due_date DATE NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'Төленбеген' CHECK (payment_status IN ('Төленді', 'Ішінара төленді', 'Төленбеген', 'Мерзімі өткен', 'Мемлекеттік грант'))
);

-- 16. Төлемдер
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    fee_id INT NOT NULL REFERENCES tuition_fees(fee_id) ON DELETE RESTRICT,
    amount_paid NUMERIC(10, 2) NOT NULL CHECK (amount_paid > 0),
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(35) NOT NULL CHECK (payment_method IN ('Kaspi QR', 'Банк картасы', 'Банктік аударым', 'Қолма-қол ақша')),
    transaction_ref VARCHAR(50) NOT NULL UNIQUE
);

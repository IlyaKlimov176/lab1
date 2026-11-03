-- Лабораторная работа №1. Вариант 11
-- PostgreSQL: создание таблиц «Группы» и «Преподаватели».

CREATE TABLE study_groups (
    group_number VARCHAR(20) PRIMARY KEY,
    max_people INTEGER NOT NULL CHECK (max_people > 0),
    faculty_code INTEGER NOT NULL CHECK (faculty_code > 0),
    group_curator VARCHAR(120) NOT NULL
);

CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    last_name VARCHAR(60) NOT NULL,
    first_name VARCHAR(60) NOT NULL,
    middle_name VARCHAR(60),
    education VARCHAR(120) NOT NULL,
    experience_years INTEGER NOT NULL CHECK (experience_years >= 0),
    department_number INTEGER NOT NULL CHECK (department_number > 0),
    contact_phone VARCHAR(25) NOT NULL
);

-- В варианте 11 таблицы не имеют общего внешнего ключа.
-- faculty_code и department_number оставлены обычными полями,
-- так как справочные таблицы «Факультеты» и «Кафедры» в вариант не входят.

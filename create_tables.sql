-- Лабораторная работа №1. Вариант 11
-- База данных: variant11
-- Связь: groups.curator_teacher_id -> teachers.teacher_id
-- Выполнять в Query Tool выбранной базы данных variant11.

-- При повторном создании таблиц старые таблицы можно удалить вручную
-- (ПКМ по таблице -> Delete/Drop), либо раскомментировать строки ниже.
-- DROP TABLE IF EXISTS groups CASCADE;
-- DROP TABLE IF EXISTS teachers CASCADE;

CREATE TABLE teachers (
    teacher_id        SERIAL PRIMARY KEY,
    last_name         VARCHAR(50) NOT NULL,
    first_name        VARCHAR(50) NOT NULL,
    middle_name       VARCHAR(50),
    education         VARCHAR(100) NOT NULL,
    experience        INTEGER NOT NULL CHECK (experience >= 0),
    department_number INTEGER NOT NULL CHECK (department_number > 0),
    phone             VARCHAR(20)
);

CREATE TABLE groups (
    group_number       VARCHAR(20) PRIMARY KEY,
    max_people         INTEGER NOT NULL CHECK (max_people > 0),
    faculty_code       INTEGER NOT NULL CHECK (faculty_code > 0),
    curator_teacher_id INTEGER NOT NULL,
    CONSTRAINT fk_groups_curator
        FOREIGN KEY (curator_teacher_id)
        REFERENCES teachers (teacher_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

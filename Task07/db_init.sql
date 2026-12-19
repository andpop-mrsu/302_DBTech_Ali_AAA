PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

CREATE TABLE programs (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE disciplines (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE curriculum (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    program_id      INTEGER NOT NULL REFERENCES programs(id)    ON DELETE CASCADE,
    discipline_id   INTEGER NOT NULL REFERENCES disciplines(id) ON DELETE RESTRICT,
    total_hours     INTEGER NOT NULL CHECK (total_hours > 0),
    assessment_type TEXT    NOT NULL CHECK (assessment_type IN ('зачёт','экзамен')),
    UNIQUE (program_id, discipline_id)
);

CREATE TABLE groups (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    name       TEXT NOT NULL UNIQUE,
    program_id INTEGER NOT NULL REFERENCES programs(id) ON DELETE RESTRICT
);

CREATE TABLE students (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    last_name  TEXT NOT NULL,
    first_name TEXT NOT NULL,
    patronymic TEXT,
    birth_date TEXT NOT NULL CHECK (birth_date LIKE '____-__-__'),
    gender     TEXT NOT NULL CHECK (gender IN ('M','F'))
);

CREATE TABLE student_group_history (
    student_id    INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    group_id      INTEGER NOT NULL REFERENCES groups(id)   ON DELETE RESTRICT,
    academic_year TEXT    NOT NULL CHECK (academic_year GLOB '????/????'),
    PRIMARY KEY (student_id, academic_year)
);

CREATE TABLE grades (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id      INTEGER NOT NULL REFERENCES students(id)    ON DELETE CASCADE,
    discipline_id   INTEGER NOT NULL REFERENCES disciplines(id) ON DELETE RESTRICT,
    academic_year   TEXT    NOT NULL CHECK (academic_year GLOB '????/????'),
    grade           INTEGER NOT NULL CHECK (grade BETWEEN 2 AND 5),
    assessment_type TEXT    NOT NULL CHECK (assessment_type IN ('зачёт','экзамен')),
    grade_date      TEXT NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (student_id, discipline_id, academic_year)
);

INSERT INTO programs (code, name) VALUES
  ('01.03.02', 'Прикладная математика и информатика'),
  ('02.03.01', 'Математика и компьютерные науки');

INSERT INTO disciplines (name) VALUES
  ('Базы данных'),
  ('Математический анализ'),
  ('Программирование'),
  ('Физика');

INSERT INTO curriculum (program_id, discipline_id, total_hours, assessment_type) VALUES
  (1, 1, 108, 'экзамен'),
  (1, 2, 144, 'экзамен'),
  (1, 3, 108, 'зачёт'),
  (2, 4,  72, 'зачёт');

INSERT INTO groups (name, program_id) VALUES
  ('303', 1),
  ('403', 1),
  ('301', 2);

INSERT INTO students (last_name, first_name, patronymic, birth_date, gender) VALUES
  ('Иванов',  'Иван',   'Иванович',  '2002-05-15', 'M'),
  ('Петрова', 'Мария',  'Сергеевна', '2002-03-22', 'F'),
  ('Сидоров', 'Пётр',   'Алексеевич','2001-11-08', 'M'),
  ('Кузнецова','Анна',  'Дмитриевна','2002-07-30', 'F'),
  ('Смирнов', 'Алексей','Олегович',  '2001-02-14', 'M');

INSERT INTO student_group_history (student_id, group_id, academic_year) VALUES
  (1, 1, '2020/2021'),
  (1, 2, '2021/2022'),
  (2, 1, '2020/2021'),
  (2, 2, '2021/2022'),
  (3, 1, '2020/2021'),
  (4, 1, '2020/2021'),
  (4, 2, '2021/2022'),
  (5, 3, '2020/2021');

INSERT INTO grades (student_id, discipline_id, academic_year, grade, assessment_type) VALUES
  (1, 1, '2020/2021', 5, 'экзамен'),
  (1, 2, '2020/2021', 4, 'экзамен'),
  (1, 3, '2020/2021', 5, 'зачёт'),
  (2, 1, '2020/2021', 4, 'экзамен'),
  (2, 2, '2020/2021', 3, 'экзамен'),
  (2, 3, '2020/2021', 5, 'зачёт'),
  (3, 1, '2020/2021', 5, 'экзамен'),
  (3, 2, '2020/2021', 5, 'экзамен'),
  (4, 1, '2020/2021', 4, 'экзамен'),
  (4, 3, '2020/2021', 5, 'зачёт'),
  (5, 4, '2020/2021', 5, 'зачёт');

COMMIT;

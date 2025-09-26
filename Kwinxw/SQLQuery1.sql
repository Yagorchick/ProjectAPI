-- 1. Справочник отделений (в колледже вместо факультетов)
CREATE TABLE Отделения (
    ID_отделения INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL UNIQUE,
    Заведующий NVARCHAR(100),
    Дата_создания DATETIME DEFAULT GETDATE()
);

-- 2. Справочник специальностей
CREATE TABLE Специальности (
    ID_специальности INT IDENTITY(1,1) PRIMARY KEY,
    Код_специальности NVARCHAR(10) NOT NULL UNIQUE,
    Название NVARCHAR(150) NOT NULL,
    ID_отделения INT NOT NULL,
    FOREIGN KEY (ID_отделения) REFERENCES Отделения(ID_отделения)
);

-- 3. Справочник групп (в колледже группы привязаны к специальности)
CREATE TABLE Группы (
    ID_группы INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(20) NOT NULL UNIQUE,
    ID_специальности INT NOT NULL,
    Курс INT NOT NULL CHECK (Курс BETWEEN 1 AND 4),
    Год_поступления INT NOT NULL,
    FOREIGN KEY (ID_специальности) REFERENCES Специальности(ID_специальности)
);

-- 4. Таблица студентов
CREATE TABLE Студенты (
    ID_студента INT IDENTITY(1,1) PRIMARY KEY,
    Фамилия NVARCHAR(50) NOT NULL,
    Имя NVARCHAR(50) NOT NULL,
    Отчество NVARCHAR(50),
    ID_группы INT NOT NULL,
    Номер_зачетки NVARCHAR(20) NOT NULL UNIQUE,
    Телефон NVARCHAR(15),
    Email NVARCHAR(100),
    Дата_регистрации DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ID_группы) REFERENCES Группы(ID_группы)
);

-- 5. Справочник причин освобождения
CREATE TABLE ПричиныОсвобождения (
    ID_причины INT IDENTITY(1,1) PRIMARY KEY,
    Код_причины NVARCHAR(10) NOT NULL UNIQUE,
    Название NVARCHAR(100) NOT NULL,
    Макс_дней INT NOT NULL,
    Требует_справку BIT DEFAULT 0
);

-- 6. Таблица освобождений
CREATE TABLE Освобождения (
    ID_освобождения INT IDENTITY(1,1) PRIMARY KEY,
    ID_студента INT NOT NULL,
    ID_причины INT NOT NULL,
    Дата_начала DATE NOT NULL,
    Дата_окончания DATE NOT NULL,
    Номер_справки NVARCHAR(50) NULL,
    Кем_выдано NVARCHAR(100),
    Примечание NVARCHAR(500),
    Дата_создания DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ID_студента) REFERENCES Студенты(ID_студента),
    FOREIGN KEY (ID_причины) REFERENCES ПричиныОсвобождения(ID_причины),
    CHECK (Дата_окончания >= Дата_начала)
);

-- 7. Справочник типов заданий
CREATE TABLE ТипыЗаданий (
    ID_типа_задания INT IDENTITY(1,1) PRIMARY KEY,
    Код_задания NVARCHAR(10) NOT NULL UNIQUE,
    Название NVARCHAR(100) NOT NULL,
    Описание NVARCHAR(255),
    Макс_балл INT NOT NULL DEFAULT 5 CHECK (Макс_балл BETWEEN 1 AND 10)
);

-- 8. Таблица назначенных заданий
CREATE TABLE Задания (
    ID_задания INT IDENTITY(1,1) PRIMARY KEY,
    ID_освобождения INT NOT NULL,
    ID_типа_задания INT NOT NULL,
    Дата_назначения DATE NOT NULL,
    Срок_сдачи DATE NOT NULL,
    Тема NVARCHAR(200) NOT NULL,
    Описание NVARCHAR(500),
    FOREIGN KEY (ID_освобождения) REFERENCES Освобождения(ID_освобождения),
    FOREIGN KEY (ID_типа_задания) REFERENCES ТипыЗаданий(ID_типа_задания),
    CHECK (Срок_сдачи >= Дата_назначения)
);

-- 9. Таблица оценок
CREATE TABLE Оценки (
    ID_оценки INT IDENTITY(1,1) PRIMARY KEY,
    ID_задания INT NOT NULL UNIQUE, -- Одна оценка на одно задание
    Балл INT NOT NULL CHECK (Балл BETWEEN 1 AND 10),
    Дата_сдачи DATE NOT NULL,
    Комментарий NVARCHAR(500),
    Преподаватель NVARCHAR(100) NOT NULL,
    Дата_оценки DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ID_задания) REFERENCES Задания(ID_задания)
);

-- 10. Справочник преподавателей
CREATE TABLE Преподаватели (
    ID_преподавателя INT IDENTITY(1,1) PRIMARY KEY,
    Фамилия NVARCHAR(50) NOT NULL,
    Имя NVARCHAR(50) NOT NULL,
    Отчество NVARCHAR(50),
    Должность NVARCHAR(100),
    Ставка DECIMAL(4,2) DEFAULT 1.0
);

-- 11. Таблица распределения нагрузки (преподаватель-группа)
CREATE TABLE Нагрузка (
    ID_нагрузки INT IDENTITY(1,1) PRIMARY KEY,
    ID_преподавателя INT NOT NULL,
    ID_группы INT NOT NULL,
    Семестр INT NOT NULL CHECK (Семестр BETWEEN 1 AND 8),
    Учебный_год INT NOT NULL,
    FOREIGN KEY (ID_преподавателя) REFERENCES Преподаватели(ID_преподавателя),
    FOREIGN KEY (ID_группы) REFERENCES Группы(ID_группы),
    UNIQUE (ID_преподавателя, ID_группы, Семестр, Учебный_год)
);
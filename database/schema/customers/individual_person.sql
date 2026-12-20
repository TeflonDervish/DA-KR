-- Физические лица (розничные покупатели)
CREATE TABLE individual_person
(
    id          BIGSERIAL PRIMARY KEY,            -- уникальный идентификатор
    surname     VARCHAR(100),                     -- фамилия
    name        VARCHAR(100),                     -- имя
    middle_name VARCHAR(100),                     -- отчество
    phone       VARCHAR(20),                      -- телефон
    email       VARCHAR(100),                     -- email (логин)
    password    VARCHAR(255),                     -- хэш пароля
    city        VARCHAR(20),                      -- город проживания
    CONSTRAINT uq_individual_email UNIQUE (email) -- email должен быть уникальным
);

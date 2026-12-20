-- Юридические лица (оптовые покупатели)
CREATE TABLE legal_person
(
    id           BIGSERIAL PRIMARY KEY,      -- уникальный идентификатор
    name         VARCHAR(100),               -- название организации
    phone_number VARCHAR(20),                -- контактный телефон
    email        VARCHAR(100),               -- email (логин)
    password     VARCHAR(255),               -- хэш пароля
    CONSTRAINT uq_legal_email UNIQUE (email) -- email должен быть уникальным
);

-- Менеджеры фабрик
CREATE TABLE fabric_manager
(
    id           BIGSERIAL PRIMARY KEY,        -- уникальный идентификатор
    phone_number VARCHAR(20)  NOT NULL,        -- телефон
    email        VARCHAR(100) NOT NULL UNIQUE, -- email (логин, уникальный)
    surname      VARCHAR(100) NOT NULL,        -- фамилия
    name         VARCHAR(100) NOT NULL,        -- имя
    password     VARCHAR(255) NOT NULL,        -- хэш пароля
    role         VARCHAR(50)  NOT NULL,        -- роль (ADMIN/MANAGER/USER)
    fabric_id    BIGINT,                       -- ссылка на фабрику
    CONSTRAINT fk_fabric_manager_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE CASCADE,
    CONSTRAINT chk_fm_role CHECK (role IN ('ADMIN', 'MANAGER', 'USER'))
);

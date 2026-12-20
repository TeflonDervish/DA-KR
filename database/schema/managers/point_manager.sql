-- Менеджеры пунктов продаж
CREATE TABLE point_manager
(
    id           BIGSERIAL PRIMARY KEY,        -- уникальный идентификатор
    phone_number VARCHAR(20)  NOT NULL,        -- телефон
    email        VARCHAR(100) NOT NULL UNIQUE, -- email (логин, уникальный)
    surname      VARCHAR(100) NOT NULL,        -- фамилия
    name         VARCHAR(100) NOT NULL,        -- имя
    password     VARCHAR(255) NOT NULL,        -- хэш пароля
    role         VARCHAR(50)  NOT NULL,        -- роль (ADMIN/MANAGER/USER)
    point_id     BIGINT,                       -- ссылка на пункт продаж
    CONSTRAINT fk_point_manager_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT chk_pm_role CHECK (role IN ('ADMIN', 'MANAGER', 'USER'))
);

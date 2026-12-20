-- Пункты продаж (магазины)
CREATE TABLE point_of_sale
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    name             VARCHAR(100),          -- название пункта продаж
    address          VARCHAR(100),          -- адрес
    point_on_the_map VARCHAR(255) NOT NULL, -- координаты/ссылка на карту
    phone_number     VARCHAR(20),           -- контактный телефон
    email            VARCHAR(100),          -- электронная почта
    opening_hours    VARCHAR(100),          -- часы работы
    description      TEXT,                  -- описание точки
    url              VARCHAR(255)           -- ссылка на страницу
);

-- Отчёт по пункту продаж за период (месяц/год)
CREATE TABLE otchet_for_point
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_id         BIGINT,                -- пункт продаж
    month            INTEGER,               -- месяц (1..12)
    year             INTEGER,               -- год
    total_orders     INTEGER,               -- всего заказов
    completed_orders INTEGER,               -- завершённых заказов
    cancelled_orders INTEGER,               -- отменённых заказов
    total_revenue    BIGINT,                -- общая выручка
    avg_order_price  BIGINT,                -- средний чек
    CONSTRAINT fk_otchet_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE CASCADE,
    CONSTRAINT uq_otchet_point_period UNIQUE (point_id, month, year)
);

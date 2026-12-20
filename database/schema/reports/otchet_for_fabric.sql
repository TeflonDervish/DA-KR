-- Отчёт по фабрике за период (месяц/год)
CREATE TABLE otchet_for_fabric
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    fabric_id        BIGINT,                -- фабрика
    month            INTEGER,               -- месяц (1..12)
    year             INTEGER,               -- год
    total_orders     INTEGER,               -- всего заказов
    completed_orders INTEGER,               -- завершённых заказов
    cancelled_orders INTEGER,               -- отменённых заказов
    total_revenue    BIGINT,                -- общая выручка
    avg_order_price  BIGINT,                -- средний чек
    CONSTRAINT fk_otchet_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE CASCADE,
    CONSTRAINT uq_otchet_fabric_period UNIQUE (fabric_id, month, year)
);

-- Заказ от пункта продаж к фабрике (закупка)
CREATE TABLE order_for_fabric
(
    id                BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    total_price       INTEGER,               -- итоговая сумма
    point_id          BIGINT,                -- пункт продаж-заказчик
    fabric_id         BIGINT,                -- фабрика-исполнитель
    fabric_manager_id BIGINT,                -- менеджер, оформивший заказ
    status            VARCHAR(50),           -- статус заказа
    order_date        DATE,                  -- дата оформления
    CONSTRAINT fk_off_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT fk_off_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE SET NULL,
    CONSTRAINT fk_off_manager FOREIGN KEY (fabric_manager_id)
        REFERENCES fabric_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_off_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        ))
);

-- Заказ от юрлица
CREATE TABLE order_for_legal
(
    id                      BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    legal_id                BIGINT,                -- заказчик (юрлицо)
    fabric_id               BIGINT,                -- фабрика
    fabric_manager_order_id BIGINT,                -- менеджер фабрики
    order_date              DATE,                  -- дата заказа
    total_price             INTEGER,               -- сумма заказа
    status                  VARCHAR(50),           -- статус заказа
    delivery_type           VARCHAR(50),           -- способ доставки
    delivery_address        VARCHAR(100),          -- адрес доставки
    CONSTRAINT fk_ofl_legal FOREIGN KEY (legal_id)
        REFERENCES legal_person (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofl_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofl_manager FOREIGN KEY (fabric_manager_order_id)
        REFERENCES fabric_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_ofl_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        )),
    CONSTRAINT chk_ofl_delivery CHECK (delivery_type IN (
                                                         'PICKUP', 'COURIER', 'POST', 'TRANSPORT_COMPANY'
        ))
);

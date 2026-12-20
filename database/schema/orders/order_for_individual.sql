-- Заказ от физлица
CREATE TABLE order_for_individual
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    person_id        BIGINT,                -- заказчик (физлицо)
    point_id         BIGINT,                -- пункт продаж
    point_manager_id BIGINT,                -- обработавший менеджер
    order_date       DATE,                  -- дата заказа
    total_price      INTEGER,               -- сумма заказа
    status           VARCHAR(50),           -- статус заказа
    delivery_type    VARCHAR(50),           -- способ доставки
    delivery_address VARCHAR(100),          -- адрес доставки
    delivery_price   INTEGER,               -- стоимость доставки
    CONSTRAINT fk_ofi_person FOREIGN KEY (person_id)
        REFERENCES individual_person (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofi_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofi_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_ofi_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        )),
    CONSTRAINT chk_ofi_delivery CHECK (delivery_type IN (
                                                         'PICKUP', 'COURIER', 'POST', 'TRANSPORT_COMPANY'
        ))
);

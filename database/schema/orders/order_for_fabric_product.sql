-- Товары в заказе от пункта продаж к фабрике
CREATE TABLE order_for_fabric_product
(
    order_id   BIGINT NOT NULL, -- ссылка на заказ
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_offp_order FOREIGN KEY (order_id)
        REFERENCES order_for_fabric (id) ON DELETE CASCADE,
    CONSTRAINT fk_offp_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE
);

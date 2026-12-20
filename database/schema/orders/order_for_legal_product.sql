-- Товары в заказе юрлица
CREATE TABLE order_for_legal_product
(
    order_id   BIGINT NOT NULL, -- ссылка на заказ
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_oflp_order FOREIGN KEY (order_id)
        REFERENCES order_for_legal (id) ON DELETE CASCADE,
    CONSTRAINT fk_oflp_product FOREIGN KEY (product_id)
        REFERENCES product_for_legal (id) ON DELETE CASCADE
);

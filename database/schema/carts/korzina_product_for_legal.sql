-- Товары в корзине юрлица
CREATE TABLE korzina_product_for_legal
(
    korzina_id BIGINT NOT NULL, -- ссылка на корзину
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (korzina_id, product_id),
    CONSTRAINT fk_kpl_korzina FOREIGN KEY (korzina_id)
        REFERENCES korzina_for_legal (id) ON DELETE CASCADE,
    CONSTRAINT fk_kpl_product FOREIGN KEY (product_id)
        REFERENCES product_for_legal (id) ON DELETE CASCADE
);

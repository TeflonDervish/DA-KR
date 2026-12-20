-- Товары в корзине физлица
CREATE TABLE korzina_product_for_individual
(
    korzina_id BIGINT NOT NULL, -- ссылка на корзину
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (korzina_id, product_id),
    CONSTRAINT fk_kpi_korzina FOREIGN KEY (korzina_id)
        REFERENCES korzina_for_individual (id) ON DELETE CASCADE,
    CONSTRAINT fk_kpi_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE
);

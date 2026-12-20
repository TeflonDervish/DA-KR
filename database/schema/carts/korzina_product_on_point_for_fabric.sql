-- Товары в корзине закупки для фабрики
CREATE TABLE korzina_product_on_point_for_fabric
(
    korzina_id BIGINT NOT NULL, -- ссылка на корзину
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (korzina_id, product_id),
    CONSTRAINT fk_kppf_korzina FOREIGN KEY (korzina_id)
        REFERENCES korzina_on_point_for_fabric (id) ON DELETE CASCADE,
    CONSTRAINT fk_kppf_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE
);

-- Товары в корзине закупки для пункта продаж
CREATE TABLE korzina_product_on_point
(
    korzina_id BIGINT NOT NULL, -- ссылка на корзину
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (korzina_id, product_id),
    CONSTRAINT fk_kpp_korzina FOREIGN KEY (korzina_id)
        REFERENCES korzina_on_point_of_sale (id) ON DELETE CASCADE,
    CONSTRAINT fk_kpp_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE
);

-- Корзина закупки для пункта продаж
CREATE TABLE korzina_on_point_of_sale
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_manager_id BIGINT,                -- менеджер, владеющий корзиной
    CONSTRAINT fk_korzina_point_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL
);

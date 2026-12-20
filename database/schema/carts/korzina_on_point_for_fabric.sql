-- Корзина закупки для фабрики (управляется менеджером)
CREATE TABLE korzina_on_point_for_fabric
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_manager_id BIGINT,                -- менеджер, владеющий корзиной
    CONSTRAINT fk_korzina_fabric_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL
);

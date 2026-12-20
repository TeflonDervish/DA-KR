-- Товары для юридических лиц (опт)
CREATE TABLE product_for_legal
(
    id            BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    name          VARCHAR(255),          -- наименование товара
    type          VARCHAR(50),           -- тип товара (FABRIC/LEATHER/...)
    type_cloth    VARCHAR(100),          -- тип ткани
    durability    INTEGER,               -- износостойкость (циклы)
    color         VARCHAR(100),          -- цвет
    configuration VARCHAR(100),          -- комплектация
    gabarit       VARCHAR(100),          -- габариты
    type_fill     VARCHAR(100),          -- тип наполнителя
    density       VARCHAR(100),          -- плотность
    price         BIGINT,                -- цена в рублях
    description   TEXT,                  -- описание
    article       VARCHAR(255),          -- артикул
    CONSTRAINT chk_pfl_type CHECK (      -- допустимые типы товара
        type IN ('FABRIC', 'LEATHER', 'WOOD', 'METAL', 'OTHER')
        )
);

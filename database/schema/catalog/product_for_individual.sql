-- Товары для физических лиц (розница)
CREATE TABLE product_for_individual
(
    id                 BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    name               VARCHAR(100),          -- наименование товара
    price              INTEGER,               -- цена в рублях
    size               VARCHAR(100),          -- габариты (текстом)
    size_int           INTEGER,               -- габариты в мм (для фильтра)
    article            VARCHAR(100),          -- артикул
    basis              VARCHAR(100),          -- основа/каркас
    filling            VARCHAR(100),          -- наполнитель
    box                VARCHAR(100),          -- ящик для хранения
    mechanism          VARCHAR(100),          -- механизм трансформации
    armrests           VARCHAR(100),          -- подлокотники
    seat_depth         VARCHAR(100),          -- глубина сидения (текстом)
    seat_depth_int     INTEGER,               -- глубина сидения в мм
    planting           VARCHAR(100),          -- посадка (текстом)
    planting_int       INTEGER,               -- посадка в мм
    sleeping_space     VARCHAR(100),          -- спальное место (текстом)
    sleeping_space_int INTEGER,               -- спальное место в мм
    depth              VARCHAR(100),          -- глубина изделия (текстом)
    depth_int          INTEGER,               -- глубина изделия в мм
    configuration      VARCHAR(100),          -- комплектация
    description        TEXT                   -- полное описание товара
);

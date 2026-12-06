-- ============================================================
-- БЛОК 1. Независимые сущности (без FK)
-- ============================================================

-- Фабрики-изготовители мебели
CREATE TABLE fabric
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    name             VARCHAR(100),          -- название фабрики
    city             VARCHAR(20),           -- город расположения
    address          VARCHAR(100),          -- адрес
    point_on_the_map VARCHAR(255) NOT NULL, -- координаты/ссылка на карту
    phone_number     VARCHAR(20),           -- контактный телефон
    email            VARCHAR(100),          -- электронная почта
    opening_hours    VARCHAR(100),          -- часы работы
    description      TEXT,                  -- описание фабрики
    url              VARCHAR(255)           -- ссылка на сайт
);

-- Пункты продаж (магазины)
CREATE TABLE point_of_sale
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    name             VARCHAR(100),          -- название пункта продаж
    address          VARCHAR(100),          -- адрес
    point_on_the_map VARCHAR(255) NOT NULL, -- координаты/ссылка на карту
    phone_number     VARCHAR(20),           -- контактный телефон
    email            VARCHAR(100),          -- электронная почта
    opening_hours    VARCHAR(100),          -- часы работы
    description      TEXT,                  -- описание точки
    url              VARCHAR(255)           -- ссылка на страницу
);

-- Физические лица (розничные покупатели)
CREATE TABLE individual_person
(
    id          BIGSERIAL PRIMARY KEY,            -- уникальный идентификатор
    surname     VARCHAR(100),                     -- фамилия
    name        VARCHAR(100),                     -- имя
    middle_name VARCHAR(100),                     -- отчество
    phone       VARCHAR(20),                      -- телефон
    email       VARCHAR(100),                     -- email (логин)
    password    VARCHAR(255),                     -- хэш пароля
    city        VARCHAR(20),                      -- город проживания
    CONSTRAINT uq_individual_email UNIQUE (email) -- email должен быть уникальным
);

-- Юридические лица (оптовые покупатели)
CREATE TABLE legal_person
(
    id           BIGSERIAL PRIMARY KEY,      -- уникальный идентификатор
    name         VARCHAR(100),               -- название организации
    phone_number VARCHAR(20),                -- контактный телефон
    email        VARCHAR(100),               -- email (логин)
    password     VARCHAR(255),               -- хэш пароля
    CONSTRAINT uq_legal_email UNIQUE (email) -- email должен быть уникальным
);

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

-- ============================================================
-- БЛОК 2. Менеджеры
-- ============================================================

-- Менеджеры фабрик
CREATE TABLE fabric_manager
(
    id           BIGSERIAL PRIMARY KEY,        -- уникальный идентификатор
    phone_number VARCHAR(20)  NOT NULL,        -- телефон
    email        VARCHAR(100) NOT NULL UNIQUE, -- email (логин, уникальный)
    surname      VARCHAR(100) NOT NULL,        -- фамилия
    name         VARCHAR(100) NOT NULL,        -- имя
    password     VARCHAR(255) NOT NULL,        -- хэш пароля
    role         VARCHAR(50)  NOT NULL,        -- роль (ADMIN/MANAGER/USER)
    fabric_id    BIGINT,                       -- ссылка на фабрику
    CONSTRAINT fk_fabric_manager_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE CASCADE,
    CONSTRAINT chk_fm_role CHECK (role IN ('ADMIN', 'MANAGER', 'USER'))
);

-- Менеджеры пунктов продаж
CREATE TABLE point_manager
(
    id           BIGSERIAL PRIMARY KEY,        -- уникальный идентификатор
    phone_number VARCHAR(20)  NOT NULL,        -- телефон
    email        VARCHAR(100) NOT NULL UNIQUE, -- email (логин, уникальный)
    surname      VARCHAR(100) NOT NULL,        -- фамилия
    name         VARCHAR(100) NOT NULL,        -- имя
    password     VARCHAR(255) NOT NULL,        -- хэш пароля
    role         VARCHAR(50)  NOT NULL,        -- роль (ADMIN/MANAGER/USER)
    point_id     BIGINT,                       -- ссылка на пункт продаж
    CONSTRAINT fk_point_manager_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT chk_pm_role CHECK (role IN ('ADMIN', 'MANAGER', 'USER'))
);

-- ============================================================
-- БЛОК 3. Коллекции URL (ElementCollection)
-- ============================================================

-- URL-картинки товаров для физлиц
CREATE TABLE urls_for_product_for_individuals
(
    id   BIGINT NOT NULL, -- id товара (владельца коллекции)
    urls VARCHAR(255)     -- URL изображения
);

-- URL-картинки товаров для юрлиц
CREATE TABLE urls_for_product_for_legal
(
    id   BIGINT NOT NULL, -- id товара
    urls VARCHAR(255)     -- URL изображения
);

-- URL-картинки отзывов на товары для физлиц
CREATE TABLE urls_for_feedback_product_for_individuals
(
    id   BIGINT NOT NULL, -- id отзыва
    urls VARCHAR(255)     -- URL изображения
);

-- URL-картинки отзывов на товары для юрлиц
CREATE TABLE urls_feedback_for_product_for_legal
(
    id   BIGINT NOT NULL, -- id отзыва
    urls VARCHAR(255)     -- URL изображения
);

-- ============================================================
-- БЛОК 4. Корзины (шапки)
-- ============================================================

-- Корзина физического лица
CREATE TABLE korzina_for_individual
(
    id      BIGSERIAL PRIMARY KEY,  -- уникальный идентификатор
    user_id BIGINT NOT NULL UNIQUE, -- владелец корзины (1:1)
    CONSTRAINT fk_korzina_ind_user FOREIGN KEY (user_id)
        REFERENCES individual_person (id) ON DELETE CASCADE
);

-- Корзина юридического лица
CREATE TABLE korzina_for_legal
(
    id      BIGSERIAL PRIMARY KEY,  -- уникальный идентификатор
    user_id BIGINT NOT NULL UNIQUE, -- владелец корзины (1:1)
    CONSTRAINT fk_korzina_legal_user FOREIGN KEY (user_id)
        REFERENCES legal_person (id) ON DELETE CASCADE
);

-- Корзина закупки для фабрики (управляется менеджером)
CREATE TABLE korzina_on_point_for_fabric
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_manager_id BIGINT,                -- менеджер, владеющий корзиной
    CONSTRAINT fk_korzina_fabric_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL
);

-- Корзина закупки для пункта продаж
CREATE TABLE korzina_on_point_of_sale
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_manager_id BIGINT,                -- менеджер, владеющий корзиной
    CONSTRAINT fk_korzina_point_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL
);

-- ============================================================
-- БЛОК 5. Состав корзин (ManyToMany)
-- ============================================================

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

-- ============================================================
-- БЛОК 6. Отзывы
-- ============================================================

-- Отзывы о фабрике
CREATE TABLE feedback_on_fabric
(
    id        BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    fabric_id BIGINT,                -- ссылка на фабрику
    name      VARCHAR(255),          -- имя автора (может быть аноним)
    text      TEXT,                  -- текст отзыва
    grade     DOUBLE PRECISION,      -- оценка (например, 0..5)
    date      DATE,                  -- дата отзыва
    CONSTRAINT fk_fof_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE SET NULL
);

-- Отзывы о пункте продаж
CREATE TABLE feedback_on_point
(
    id       BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_id BIGINT,                -- ссылка на пункт продаж
    name     VARCHAR(255),          -- имя автора
    text     TEXT,                  -- текст отзыва
    grade    DOUBLE PRECISION,      -- оценка
    date     DATE,                  -- дата отзыва
    CONSTRAINT fk_fop_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL
);

-- Отзывы на товары для физлиц
CREATE TABLE feedback_on_product_for_individual
(
    id         BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    product_id BIGINT,                -- ссылка на товар
    person_id  BIGINT,                -- автор (физлицо)
    text       TEXT,                  -- текст отзыва
    grade      DOUBLE PRECISION,      -- оценка
    date       DATE,                  -- дата отзыва
    CONSTRAINT fk_fopi_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE SET NULL,
    CONSTRAINT fk_fopi_person FOREIGN KEY (person_id)
        REFERENCES individual_person (id) ON DELETE SET NULL
);

-- Отзывы на товары для юрлиц
CREATE TABLE feedback_on_product_for_legal
(
    id         BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    product_id BIGINT,                -- ссылка на товар
    person_id  BIGINT,                -- автор (юрлицо)
    text       TEXT,                  -- текст отзыва
    grade      DOUBLE PRECISION,      -- оценка
    date       DATE,                  -- дата отзыва
    CONSTRAINT fk_fopl_product FOREIGN KEY (product_id)
        REFERENCES product_for_legal (id) ON DELETE SET NULL,
    CONSTRAINT fk_fopl_person FOREIGN KEY (person_id)
        REFERENCES legal_person (id) ON DELETE SET NULL
);

-- ============================================================
-- БЛОК 7. Лайки
-- ============================================================

-- Лайки физлиц на товары
CREATE TABLE likes_for_individual
(
    id                        BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    individual_person_id      BIGINT NOT NULL,       -- кто лайкнул (физлицо)
    product_for_individual_id BIGINT NOT NULL,       -- какой товар
    CONSTRAINT fk_lfi_person FOREIGN KEY (individual_person_id)
        REFERENCES individual_person (id) ON DELETE CASCADE,
    CONSTRAINT fk_lfi_product FOREIGN KEY (product_for_individual_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE,
    CONSTRAINT uq_likes_individual UNIQUE (individual_person_id, product_for_individual_id)
);

-- Лайки юрлиц на товары
CREATE TABLE likes_for_legal
(
    id                   BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    legal_person_id      BIGINT NOT NULL,       -- кто лайкнул (юрлицо)
    product_for_legal_id BIGINT NOT NULL,       -- какой товар
    CONSTRAINT fk_lfl_person FOREIGN KEY (legal_person_id)
        REFERENCES legal_person (id) ON DELETE CASCADE,
    CONSTRAINT fk_lfl_product FOREIGN KEY (product_for_legal_id)
        REFERENCES product_for_legal (id) ON DELETE CASCADE,
    CONSTRAINT uq_likes_legal UNIQUE (legal_person_id, product_for_legal_id)
);

-- ============================================================
-- БЛОК 8. Заказы
-- ============================================================

-- Заказ от пункта продаж к фабрике (закупка)
CREATE TABLE order_for_fabric
(
    id                BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    total_price       INTEGER,               -- итоговая сумма
    point_id          BIGINT,                -- пункт продаж-заказчик
    fabric_id         BIGINT,                -- фабрика-исполнитель
    fabric_manager_id BIGINT,                -- менеджер, оформивший заказ
    status            VARCHAR(50),           -- статус заказа
    order_date        DATE,                  -- дата оформления
    CONSTRAINT fk_off_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT fk_off_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE SET NULL,
    CONSTRAINT fk_off_manager FOREIGN KEY (fabric_manager_id)
        REFERENCES fabric_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_off_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        ))
);

-- Заказ от физлица
CREATE TABLE order_for_individual
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    person_id        BIGINT,                -- заказчик (физлицо)
    point_id         BIGINT,                -- пункт продаж
    point_manager_id BIGINT,                -- обработавший менеджер
    order_date       DATE,                  -- дата заказа
    total_price      INTEGER,               -- сумма заказа
    status           VARCHAR(50),           -- статус заказа
    delivery_type    VARCHAR(50),           -- способ доставки
    delivery_address VARCHAR(100),          -- адрес доставки
    delivery_price   INTEGER,               -- стоимость доставки
    CONSTRAINT fk_ofi_person FOREIGN KEY (person_id)
        REFERENCES individual_person (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofi_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofi_manager FOREIGN KEY (point_manager_id)
        REFERENCES point_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_ofi_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        )),
    CONSTRAINT chk_ofi_delivery CHECK (delivery_type IN (
                                                         'PICKUP', 'COURIER', 'POST', 'TRANSPORT_COMPANY'
        ))
);

-- Заказ от юрлица
CREATE TABLE order_for_legal
(
    id                      BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    legal_id                BIGINT,                -- заказчик (юрлицо)
    fabric_id               BIGINT,                -- фабрика
    fabric_manager_order_id BIGINT,                -- менеджер фабрики
    order_date              DATE,                  -- дата заказа
    total_price             INTEGER,               -- сумма заказа
    status                  VARCHAR(50),           -- статус заказа
    delivery_type           VARCHAR(50),           -- способ доставки
    delivery_address        VARCHAR(100),          -- адрес доставки
    CONSTRAINT fk_ofl_legal FOREIGN KEY (legal_id)
        REFERENCES legal_person (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofl_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE SET NULL,
    CONSTRAINT fk_ofl_manager FOREIGN KEY (fabric_manager_order_id)
        REFERENCES fabric_manager (id) ON DELETE SET NULL,
    CONSTRAINT chk_ofl_status CHECK (status IN (
                                                'NEW', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'COMPLETED'
        )),
    CONSTRAINT chk_ofl_delivery CHECK (delivery_type IN (
                                                         'PICKUP', 'COURIER', 'POST', 'TRANSPORT_COMPANY'
        ))
);

-- ============================================================
-- БЛОК 9. Состав заказов (ManyToMany)
-- ============================================================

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

-- Товары в заказе физлица
CREATE TABLE order_for_individual_product
(
    order_id   BIGINT NOT NULL, -- ссылка на заказ
    product_id BIGINT NOT NULL, -- ссылка на товар
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_ofip_order FOREIGN KEY (order_id)
        REFERENCES order_for_individual (id) ON DELETE CASCADE,
    CONSTRAINT fk_ofip_product FOREIGN KEY (product_id)
        REFERENCES product_for_individual (id) ON DELETE CASCADE
);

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

-- ============================================================
-- БЛОК 10. Отчётность
-- ============================================================

-- Отчёт по фабрике за период (месяц/год)
CREATE TABLE otchet_for_fabric
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    fabric_id        BIGINT,                -- фабрика
    month            INTEGER,               -- месяц (1..12)
    year             INTEGER,               -- год
    total_orders     INTEGER,               -- всего заказов
    completed_orders INTEGER,               -- завершённых заказов
    cancelled_orders INTEGER,               -- отменённых заказов
    total_revenue    BIGINT,                -- общая выручка
    avg_order_price  BIGINT,                -- средний чек
    CONSTRAINT fk_otchet_fabric FOREIGN KEY (fabric_id)
        REFERENCES fabric (id) ON DELETE CASCADE,
    CONSTRAINT uq_otchet_fabric_period UNIQUE (fabric_id, month, year)
);

-- Отчёт по пункту продаж за период (месяц/год)
CREATE TABLE otchet_for_point
(
    id               BIGSERIAL PRIMARY KEY, -- уникальный идентификатор
    point_id         BIGINT,                -- пункт продаж
    month            INTEGER,               -- месяц (1..12)
    year             INTEGER,               -- год
    total_orders     INTEGER,               -- всего заказов
    completed_orders INTEGER,               -- завершённых заказов
    cancelled_orders INTEGER,               -- отменённых заказов
    total_revenue    BIGINT,                -- общая выручка
    avg_order_price  BIGINT,                -- средний чек
    CONSTRAINT fk_otchet_point FOREIGN KEY (point_id)
        REFERENCES point_of_sale (id) ON DELETE CASCADE,
    CONSTRAINT uq_otchet_point_period UNIQUE (point_id, month, year)
);

-- ============================================================
-- БЛОК 11. Индексы (внешние ключи и частые запросы)
-- ============================================================

CREATE INDEX idx_fabric_city ON fabric (city);
CREATE INDEX idx_point_of_sale_address ON point_of_sale (address);
CREATE INDEX idx_individual_last_name ON individual_person (surname);
CREATE INDEX idx_legal_name ON legal_person (name);

CREATE INDEX idx_fabric_manager_fabric ON fabric_manager (fabric_id);
CREATE INDEX idx_point_manager_point ON point_manager (point_id);

CREATE INDEX idx_order_for_fabric_point ON order_for_fabric (point_id);
CREATE INDEX idx_order_for_fabric_fabric ON order_for_fabric (fabric_id);
CREATE INDEX idx_order_for_fabric_manager ON order_for_fabric (fabric_manager_id);
CREATE INDEX idx_order_for_fabric_date ON order_for_fabric (order_date);
CREATE INDEX idx_order_for_fabric_status ON order_for_fabric (status);

CREATE INDEX idx_order_for_individual_person ON order_for_individual (person_id);
CREATE INDEX idx_order_for_individual_point ON order_for_individual (point_id);
CREATE INDEX idx_order_for_individual_manager ON order_for_individual (point_manager_id);
CREATE INDEX idx_order_for_individual_date ON order_for_individual (order_date);
CREATE INDEX idx_order_for_individual_status ON order_for_individual (status);

CREATE INDEX idx_order_for_legal_legal ON order_for_legal (legal_id);
CREATE INDEX idx_order_for_legal_fabric ON order_for_legal (fabric_id);
CREATE INDEX idx_order_for_legal_manager ON order_for_legal (fabric_manager_order_id);
CREATE INDEX idx_order_for_legal_date ON order_for_legal (order_date);
CREATE INDEX idx_order_for_legal_status ON order_for_legal (status);

CREATE INDEX idx_feedback_fabric ON feedback_on_fabric (fabric_id);
CREATE INDEX idx_feedback_point ON feedback_on_point (point_id);
CREATE INDEX idx_feedback_product_ind ON feedback_on_product_for_individual (product_id);
CREATE INDEX idx_feedback_product_legal ON feedback_on_product_for_legal (product_id);

CREATE INDEX idx_otchet_fabric_period ON otchet_for_fabric (fabric_id, year, month);
CREATE INDEX idx_otchet_point_period ON otchet_for_point (point_id, year, month);
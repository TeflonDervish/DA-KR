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

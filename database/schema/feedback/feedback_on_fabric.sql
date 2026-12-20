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

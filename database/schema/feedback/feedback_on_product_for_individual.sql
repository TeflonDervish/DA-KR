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

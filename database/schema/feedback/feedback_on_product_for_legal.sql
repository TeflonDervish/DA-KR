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

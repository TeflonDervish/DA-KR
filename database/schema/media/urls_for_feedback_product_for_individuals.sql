-- URL-картинки отзывов на товары для физлиц
CREATE TABLE urls_for_feedback_product_for_individuals
(
    id   BIGINT NOT NULL, -- id отзыва
    urls VARCHAR(255)     -- URL изображения
);

-- URL-картинки отзывов на товары для юрлиц
CREATE TABLE urls_feedback_for_product_for_legal
(
    id   BIGINT NOT NULL, -- id отзыва
    urls VARCHAR(255)     -- URL изображения
);

-- URL-картинки товаров для физлиц
CREATE TABLE urls_for_product_for_individuals
(
    id   BIGINT NOT NULL, -- id товара (владельца коллекции)
    urls VARCHAR(255)     -- URL изображения
);

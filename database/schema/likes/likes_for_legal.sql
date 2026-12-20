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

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

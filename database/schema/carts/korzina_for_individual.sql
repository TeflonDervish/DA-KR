-- Корзина физического лица
CREATE TABLE korzina_for_individual
(
    id      BIGSERIAL PRIMARY KEY,  -- уникальный идентификатор
    user_id BIGINT NOT NULL UNIQUE, -- владелец корзины (1:1)
    CONSTRAINT fk_korzina_ind_user FOREIGN KEY (user_id)
        REFERENCES individual_person (id) ON DELETE CASCADE
);

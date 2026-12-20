-- Корзина юридического лица
CREATE TABLE korzina_for_legal
(
    id      BIGSERIAL PRIMARY KEY,  -- уникальный идентификатор
    user_id BIGINT NOT NULL UNIQUE, -- владелец корзины (1:1)
    CONSTRAINT fk_korzina_legal_user FOREIGN KEY (user_id)
        REFERENCES legal_person (id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS tb_subcategory;

CREATE TABLE IF NOT EXISTS tb_subcategory (
    subctg_id BIGINT NOT NULL AUTO_INCREMENT,
    subctg_name VARCHAR(255) NOT NULL,
    ctg_id BIGINT NOT NULL,
    CONSTRAINT pk_subcategory PRIMARY KEY (subctg_id),
    CONSTRAINT fk_subcategory_type FOREIGN KEY (ctg_id) REFERENCES tb_category(ctg_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_subcategory_name_category UNIQUE (subctg_name, ctg_id),
    CONSTRAINT chk_subctg_name CHECK (LENGTH(subctg_name) >= 3),
    INDEX idx_subcategory_name (subctg_name),
    INDEX idx_subcategory_category (ctg_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de subcategorias';
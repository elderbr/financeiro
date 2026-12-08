DROP TABLE IF EXISTS tb_category;

CREATE TABLE IF NOT EXISTS tb_category (
    ctg_id BIGINT NOT NULL AUTO_INCREMENT,
    ctg_name VARCHAR(255) NOT NULL
        COMMENT 'Nome da categoria',
    CONSTRAINT pk_category_id PRIMARY KEY (ctg_id),
    CONSTRAINT uq_category_name UNIQUE (ctg_name)
        COMMENT 'Nome da categoria',
    CONSTRAINT chk_category_name CHECK (length(ctg_name) >= 3),
    INDEX idx_category_name (ctg_name)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de categorias';


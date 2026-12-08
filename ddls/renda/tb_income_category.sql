DROP TABLE IF EXISTS tb_income_category;

-- Tabela de categorias de renda
CREATE TABLE IF NOT EXISTS tb_income_category (
    icmctg_id BIGINT NOT NULL AUTO_INCREMENT,
    icmctg_name VARCHAR(255) NOT NULL COMMENT 'Nome da categoria de renda',
    CONSTRAINT pk_income_category PRIMARY KEY (icmctg_id),
    CONSTRAINT uq_income_category_name UNIQUE (icmctg_name),
    CONSTRAINT chk_income_category_name CHECK (LENGTH(icmctg_name) >= 3)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de categorias de renda';

SELECT * FROM tb_income_category;
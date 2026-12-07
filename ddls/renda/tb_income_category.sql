-- Removendo a tabela de categorias de renda, se existir
DROP TABLE IF EXISTS tb_income_category;

-- Tabela de categorias de renda
CREATE TABLE IF NOT EXISTS tb_income_category (
	icmctg_id BIGINT NOT NULL AUTO_INCREMENT,
    icmctg_name VARCHAR(255) NOT NULL COMMENT 'Nome do categoria de renda',
    -- Criação da chave primária
    CONSTRAINT pk_income_category PRIMARY KEY (icmctg_id),
    -- Nome da categoria deve ser único
    CONSTRAINT uq_income_category_name UNIQUE (icmctg_name),
    -- Validação do nome da categoria com 3 ou mais caracteres
    CONSTRAINT chk_income_category_name CHECK (LENGTH(icmctg_name) >= 3),
    INDEX idx_income_category_name (icmctg_name)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de categorias de renda';

SELECT * FROM tb_income_category;
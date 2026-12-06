DROP TABLE IF EXISTS tb_expense;

CREATE TABLE IF NOT EXISTS tb_expense (
    exp_id BIGINT NOT NULL AUTO_INCREMENT,    
    exp_description VARCHAR(255) COMMENT 'Descrição do gasto',
    exp_value DECIMAL(10, 2) NOT NULL COMMENT 'Valor do gasto',
    category_id BIGINT NOT NULL COMMENT 'Tipo de gasto',
    subcategory_id BIGINT NOT NULL DEFAULT 0 
        COMMENT 'Categoria de gasto se for igual a 0 significa que não possui categoria (qualquer)',
    exp_type ENUM('DESPESA', 'INVESTIMENTO') NOT NULL DEFAULT 'DESPESA'
        COMMENT 'Tipo de gasto',
    exp_created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Data de criação do registro',
    exp_updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Data de atualização do registro',
    wallet_id BIGINT NOT NULL COMMENT 'Carteira associada ao gasto',
    used_person_id BIGINT NOT NULL COMMENT 'Pessoa que utilizou o recurso',    
    CONSTRAINT pk_exp_id PRIMARY KEY (exp_id),
    CONSTRAINT fk_exp_category FOREIGN KEY (subcategory_id) 
        REFERENCES tb_subcategory (subctg_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_exp_type FOREIGN KEY (category_id) 
        REFERENCES tb_category (ctg_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_exp_wallet FOREIGN KEY (wallet_id) 
        REFERENCES tb_wallet (wallet_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_exp_person FOREIGN KEY (used_person_id) 
        REFERENCES tb_person (person_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_exp_description CHECK (length(exp_description) >= 3),    
    CONSTRAINT chk_exp_value CHECK (exp_value > 0),
    INDEX idx_expense_category (subcategory_id),
    INDEX idx_expense_type (category_id),
    INDEX idx_expense_subcategory (subcategory_id),
    INDEX idx_expense_created_type (exp_created_at),
    INDEX idx_expense_wallet (wallet_id)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de despesas';
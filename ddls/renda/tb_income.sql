DROP TABLE IF EXISTS tb_income;

-- Tabela de rendas (tb_income)
CREATE TABLE IF NOT EXISTS tb_income (
	icm_id BIGINT NOT NULL AUTO_INCREMENT,    
    icm_name VARCHAR(100) NOT NULL COMMENT 'Nome da renda',
    icm_value DECIMAL(10,2) NOT NULL,
    income_category_id BIGINT NOT NULL COMMENT 'ID da categoria de renda fixa',
    icm_create_at DATE DEFAULT (CURRENT_DATE) COMMENT 'Data de criação da renda',
    wallet_id BIGINT NOT NULL COMMENT 'ID da carteira associada à renda',
    person_id BIGINT NOT NULL COMMENT 'ID do usuário que adicionou a renda',
    -- Chave primaria
    CONSTRAINT pk_income PRIMARY KEY (icm_id),
    -- Chaves estrangeiras
    CONSTRAINT fk_income_category FOREIGN KEY (income_category_id) 
                         REFERENCES tb_income_category(icmctg_id),
    CONSTRAINT fk_income_wallet FOREIGN KEY (wallet_id) 
                         REFERENCES tb_wallet(wallet_id),
    CONSTRAINT fk_income_person FOREIGN KEY (person_id) 
                         REFERENCES tb_person(person_id),	
    -- Validações
    CONSTRAINT chk_income_value CHECK (icm_value > 0)    
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de rendas';

SELECT * FROM tb_income;
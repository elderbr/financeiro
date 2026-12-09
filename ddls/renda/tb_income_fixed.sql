-- Removendo a tabela de renda fixa, se existir
DROP TABLE IF EXISTS tb_income_fixed;

-- Tabela de renda fixa
CREATE TABLE IF NOT EXISTS tb_income_fixed (
	icmfx_id BIGINT NOT NULL AUTO_INCREMENT,    
    icmfx_value DECIMAL(10,2) NOT NULL COMMENT 'Valor da renda fixa',
    icmfx_day TINYINT UNSIGNED NOT NULL DEFAULT 5 COMMENT 'Dia do recebimento da renda fixa',
    income_category_id BIGINT NOT NULL COMMENT 'ID da categoria de renda fixa',
    wallet_id BIGINT NOT NULL COMMENT 'ID da carteira associada à renda fixa',
    person_id BIGINT NOT NULL COMMENT 'ID do usuário que adicionou a renda fixa',
    icmfx_create_at DATE DEFAULT (CURRENT_DATE) COMMENT 'Data de criação da renda fixa',
    icmfx_active BOOLEAN NOT NULL DEFAULT TRUE COMMENT 'Indica se a renda fixa está ativa',
    icmfx_type ENUM('Diário', 'Semanal', 'Mensal', 'Bimestral', 'Anual') NOT NULL COMMENT 'Tipo de renda fixa',
    -- Criação da chave primária
    CONSTRAINT pk_income_fixed PRIMARY KEY (icmfx_id),
    -- Chave estrangeira para a categoria de renda fixa
    CONSTRAINT fk_income_fixed_category FOREIGN KEY (income_category_id) 
        REFERENCES tb_income_category(icmctg_id),        
    -- Verificar se valor da renda fixa é maior que zero
    CONSTRAINT chk_income_fixed_value CHECK (icmfx_value > 0),
    -- Verificar se o dia do recebimento da renda fixa está entre 1 e 31
    CONSTRAINT chk_income_fixed_day CHECK (icmfx_day BETWEEN 1 AND 31),
    -- Buscar renda fixa mais facilmente
    INDEX idx_income_fixed (icmfx_day)

)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de renda fixa';

SELECT * FROM tb_income_fixed;
DROP TABLE IF EXISTS tb_income_fixed_history;

-- Tabela de histórico de rendas fixas
CREATE TABLE IF NOT EXISTS tb_income_fixed_history (
    icmfxh_id BIGINT NOT NULL AUTO_INCREMENT,
    icmfxh_date DATE DEFAULT (CURRENT_DATE) COMMENT 'Data do histórico',
    income_id BIGINT NOT NULL COMMENT 'ID da renda',
    income_fixed_id BIGINT NOT NULL COMMENT 'ID da renda fixa',
    -- Chave primária
    CONSTRAINT pk_income_fixed_history PRIMARY KEY (icmfxh_id),
    -- Chave estrangeira para a renda fixa
    CONSTRAINT fk_income_fixed_history_income FOREIGN KEY (income_id) 
        REFERENCES tb_income(icm_id),
    CONSTRAINT fk_income_fixed_history_income_fixed FOREIGN KEY (income_fixed_id)
        REFERENCES tb_income_fixed(icmfx_id)    
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela de histórico de rendas fixas';

SELECT * FROM tb_income_fixed_history;
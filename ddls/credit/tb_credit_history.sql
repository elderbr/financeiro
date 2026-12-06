-- Histórico da movimentação das contas do tipo cartão de crédito
DROP TABLE tb_credit_card_history;

CREATE TABLE IF NOT EXISTS tb_credit_card_history(
	cch_id BIGINT NOT NULL  AUTO_INCREMENT,
    cch_currency DECIMAL(10,2) NOT NULL DEFAULT 0.0 COMMENT 'Valor do débito atual',
    cch_used DECIMAL(10,2) NOT NULL DEFAULT 0.0 COMMENT 'Valor usado no débito',
    cch_used_limit DECIMAL(10,2) NOT NULL DEFAULT 0.0 COMMENT 'Valor usado do limite',    
    cch_used_third DECIMAL(10,2) NOT NULL DEFAULT 0.0 COMMENT 'Valor usado do limite de crédito por terceiros',    
    cch_create_at DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Data e hora da corrência',
    wallet_id BIGINT NOT NULL COMMENT 'Código da carteira',
    CONSTRAINT pk_credit_card_history PRIMARY KEY (cch_id),
    CONSTRAINT fk_credit_card_history FOREIGN KEY (wallet_id) 
        REFERENCES tb_wallet(wallet_id) ON DELETE CASCADE ON UPDATE CASCADE,
	CONSTRAINT chk_credit_card_limit CHECK (cch_used_limit >= 0),
    CONSTRAINT chk_cch_used_third CHECK (cch_used_third >= 0),
    INDEX idx_credit_card_history (cch_create_at)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela carteira com os históricos do tipo cartão de crédito';

SELECT * FROM tb_credit_card_history;
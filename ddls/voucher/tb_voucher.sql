DROP TABLE tb_voucher;
CREATE TABLE IF NOT EXISTS tb_voucher (
    vch_id BIGINT NOT NULL AUTO_INCREMENT,
    vch_day_first TINYINT UNSIGNED NOT NULL DEFAULT 1 
        COMMENT 'Primeiro dia do mês em que o crédito é recebido (1 a 31)',
    vch_day_second TINYINT UNSIGNED NOT NULL DEFAULT 0 
        COMMENT 'Segundo dia do mês. 0 = não há segundo dia (pagamento único)',
    vch_value DECIMAL(10,2) NOT NULL 
        COMMENT 'Valor da recarga mensal (deve ser > 0)',
    vch_created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        COMMENT 'Data da criação do vaucher',
    wallet_id BIGINT NOT NULL 
        COMMENT 'Código da conta (carteira)',
    -- Chave primaria
    CONSTRAINT pk_vch_id PRIMARY KEY (vch_id),    
    -- Foreign Key
    CONSTRAINT fk_vch_wallet FOREIGN KEY (wallet_id) 
        REFERENCES tb_wallet(wallet_id) ON DELETE CASCADE,    
    -- Índice composto (já atende buscas por wallet_id sozinho)
    INDEX idx_vch_vigencia(wallet_id, vch_created_at),
    
    -- Validações de domínio (intervalos válidos)
    CONSTRAINT chk_vch_day_range CHECK (vch_day_first BETWEEN 1 AND 31),
    CONSTRAINT chk_vch_day_second_range CHECK (vch_day_second BETWEEN 0 AND 31),
    
    -- Validação de valor positivo
    CONSTRAINT chk_vch_value CHECK (vch_value >= 0),
    
    -- Ordem cronológica condicional
    CONSTRAINT chk_ordem_cronologica CHECK (
        vch_day_second = 0 OR vch_day_second > vch_day_first
    )
) ENGINE=InnoDB;

INSERT INTO tb_voucher (vch_day_first, vch_day_second, vch_value, vch_created_at, vch_date_end, wallet_id) VALUES (
	1,
    0,
    800.00,
    '202601',
    '202603',
    2
);

UPDATE tb_voucher SET vch_date_end = '202603' WHERE vch_id = 1;
UPDATE tb_voucher SET vch_value = 900, vch_date_end = '202603' WHERE vch_id = 1;

SELECT * FROM tb_voucher
WHERE vch_created_at >= '202511'
AND vch_date_end IS NULL
;

SELECT * FROM tb_voucher v
INNER JOIN tb_wallet cc ON cc.wallet_id = v.wallet_id
;
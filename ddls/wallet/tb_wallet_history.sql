-- Histórico da movimentação das contas
DROP TABLE tb_wallet_history;
CREATE TABLE IF NOT EXISTS tb_wallet_history(
	wh_id BIGINT NOT NULL AUTO_INCREMENT,
    wh_currency DECIMAL(10,2) NOT NULL COMMENT 'Valor da entrada ou saída do debito ou crédito',    
    wh_create_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Data e hora da corrência da movimentação',
    wh_update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Data e hora da corrência da movimentação',
    wallet_id BIGINT NOT NULL COMMENT 'Código da carteira',
    CONSTRAINT pk_wallet_history PRIMARY KEY(wh_id),
    CONSTRAINT fk_wallet_history FOREIGN KEY (wallet_id) 
        REFERENCES tb_wallet(wallet_id) ON DELETE CASCADE ON UPDATE CASCADE,
	INDEX idx_wallet_history (wh_create_at)	
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Criando tabela para movimentações de valores na carteira';


INSERT INTO tb_wallet_history (wh_currency, wh_create_at, wallet_id) VALUES 
(322.15, '2026-08-08', 4),
(233.21, '2026-09-08', 4),
(110.93, '2026-10-08', 5),
(350.52, '2026-11-08', 4),
(181.31, '2026-08-05', 5)
;

INSERT INTO tb_wallet_history (wh_currency, wallet_id) VALUES 
(210.03, 1);

INSERT INTO tb_wallet_history (wh_currency, wallet_id) VALUES 
(648.34, 4);
INSERT INTO tb_wallet_history (wh_currency, wallet_id) VALUES 
(52.10, 4);

SELECT * FROM tb_wallet_history;
SELECT * FROM tb_wallet;
DROP TABLE tb_wallet_transaction;

CREATE TABLE IF NOT EXISTS tb_wallet_transaction (
    wt_id BIGINT NOT NULL AUTO_INCREMENT,
    wt_description VARCHAR(100) NOT NULL,
    wt_value DECIMAL(10 , 2 ) NOT NULL COMMENT 'Valor ',
    wt_created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    wallet_id BIGINT NOT NULL,
    CONSTRAINT pk_wallet_moviment PRIMARY KEY (wt_id),
    CONSTRAINT fk_wallet_moviment FOREIGN KEY (wallet_id)
        REFERENCES tb_wallet (wallet_id),
    INDEX idx_wallet_moviment (wallet_id, wt_created_at),
    CONSTRAINT chk_wallet_moviment CHECK (wt_value > 0.0)
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4 COLLATE = UTF8MB4_0900_AI_CI 
COMMENT='Criando tabela para movimentação feita nas carteiras';

SELECT * FROM tb_wallet;

-- ✅ 1) Insert completo, valor positivo
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wallet_id)
VALUES ('Recarga via Pix', 100.00, 4);

-- ✅ 2) Sem informar wt_value: usa o DEFAULT 0.0
INSERT INTO tb_wallet_transaction (wt_description, wallet_id)
VALUES ('Movimentação sem valor definido', 5);

-- ✅ 3) Informando a data manualmente (sobrescreve o DEFAULT)
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wt_created_at, wallet_id)
VALUES ('Compra no pedido 4412', 30.50, '2026-11-15 14:30:00', 4);

-- ✅ 4) Informando a data manualmente (sobrescreve o DEFAULT)
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wallet_id)
VALUES ('13º Salário', 2779.77, 4);

-- ✅ 5) Informando a data manualmente (sobrescreve o DEFAULT)
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wt_created_at,  wallet_id)
VALUES ('Adiantamento de Salário', 2779.77, '2026-11-24 12:21:10', 4);

-- ❌ 6) Carteira que não existe → viola a FOREIGN KEY
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wallet_id)
VALUES ('Carteira inexistente', 50.00, 99999);

-- ❌ 7) Descrição NULL → viola o NOT NULL
INSERT INTO tb_wallet_transaction (wt_description, wt_value, wallet_id)
VALUES (NULL, 50.00, 1);

-- ❌ 8) Sem wallet_id → campo NOT NULL sem DEFAULT
INSERT INTO tb_wallet_transaction (wt_description, wt_value)
VALUES ('Sem carteira', 50.00);

SELECT * FROM tb_wallet_transaction;
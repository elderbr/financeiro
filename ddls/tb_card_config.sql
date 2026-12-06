-- Configuração do cartão
DROP TABLE tb_card_config;

CREATE TABLE IF NOT EXISTS tb_card_config (
    card_config_id BIGINT NOT NULL AUTO_INCREMENT,
    card_due_date DATE NOT NULL COMMENT 'Data de vencimento do cartão físico',
    card_pix VARCHAR(100) UNIQUE COMMENT 'Dados do Pix',
    card_pix_type ENUM('CPF', 'E-mail', 'Celular', 'Código') NULL,
    wallet_id BIGINT NOT NULL,
    CONSTRAINT pk_card_config PRIMARY KEY (card_config_id),
    CONSTRAINT fk_wallet_card FOREIGN KEY (wallet_id)
        REFERENCES tb_wallet (wallet_id)
        ON DELETE CASCADE 
		ON UPDATE CASCADE,
    CONSTRAINT chk_pix_type CHECK ((card_pix IS NULL
        AND card_pix_type IS NULL)
        OR (card_pix IS NOT NULL
        AND card_pix_type IS NOT NULL))
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
COMMENT='Configurações do cartão vinculado a uma carteira';

-- PERMITE INSERIR
INSERT INTO tb_card_config (card_due_date, card_pix, card_pix_type, wallet_id) VALUES (
	'2030-12-01', '#664%1234567890', 'Código', 1
);
INSERT INTO tb_card_config (card_due_date, card_pix, card_pix_type, wallet_id) VALUES (
	'2030-10-01', '32266188811', 'Celular', 2
);
INSERT INTO tb_card_config (card_due_date, card_pix, card_pix_type, wallet_id) VALUES (
	'2030-10-01', '32266188810', 'Celular', 2
);

-- Não permite
INSERT INTO tb_card_config (card_due_date, card_pix, card_pix_type, wallet_id) VALUES (
	'2030-12-01', '32266188811', 'Nome', 3
);


SELECT * FROM tb_card_config;
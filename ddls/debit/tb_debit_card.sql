DROP TABLE IF EXISTS tb_debit_card;

CREATE TABLE IF NOT EXISTS tb_debit_card (
	dc_id BIGINT NOT NULL AUTO_INCREMENT,
    dc_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    dc_update_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    dc_value DECIMAL(10,2) NOT NULL DEFAULT 0.0,
    dc_value_used DECIMAL(10,2) NOT NULL DEFAULT 0.0,
    card_config_id BIGINT NOT NULL,
    CONSTRAINT pk_debit_card PRIMARY KEY (dc_id),
    CONSTRAINT fk_card_debit_config FOREIGN KEY (card_config_id) 
        REFERENCES tb_card_config(card_config_id),
    CONSTRAINT chk_debit_card CHECK (dc_value >= 0),
    CONSTRAINT chk_debit_user CHECK (dc_value_used >= 0)
)ENGINE=InnoDB;

INSERT INTO tb_debit_card (card_config_id, dc_value) VALUES (1, 101.21);
INSERT INTO tb_debit_card (card_config_id, dc_value) VALUES (1, 320.03);

UPDATE tb_debit_card SET dc_value = 2780.53 WHERE dc_id = 1;

SELECT * FROM tb_debit_card;
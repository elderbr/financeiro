DROP TABLE IF EXISTS tb_voucher_history;

CREATE TABLE IF NOT EXISTS tb_voucher_history (
	vchh_id BIGINT NOT NULL AUTO_INCREMENT,
    vchh_created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
        COMMENT 'Data de criação do registro',
    vchh_value DECIMAL(10,2) NOT NULL DEFAULT 0.0,   
    vchh_used DECIMAL(10,2) NOT NULL DEFAULT 0.0, 
    vch_id BIGINT NOT NULL,
    CONSTRAINT pk_vchh_id PRIMARY KEY (vchh_id),
    CONSTRAINT fk_vchh_voucher FOREIGN KEY (vch_id) 
        REFERENCES tb_voucher(vch_id) ON DELETE CASCADE
);

SELECT * FROM tb_voucher_history vchh
INNER JOIN tb_voucher vch ON vch.vch_id = vchh.vch_id
INNER JOIN tb_wallet w ON w.wallet_id = vch.wallet_id
INNER JOIN tb_person p ON p.person_id = w.person_id
;
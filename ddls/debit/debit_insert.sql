-- p_person_id BIGINT,
-- p_wallet_name VARCHAR(100),
-- p_wallet_type: ('CPF', 'E-mail', 'Celular', 'Código')    
-- p_card_due_date DATETIME,
-- p_card_pix VARCHAR(100),
-- p_card_pix_type VARCHAR(100),
-- p_debit_currency DECIMAL(10,2)
CALL sp_debit_card_insert(1, 'Caixa - Poupança', 2, '2031-10-02', '11962678834', 3, 1754.35);
CALL sp_debit_card_insert(1, 'PicPay', 2, '2031-11-15', 'elder@gmail.com', 2, 13263.12);
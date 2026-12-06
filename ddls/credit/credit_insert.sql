INSERT INTO tb_credit_card (card_config_id, credit_limit, credit_percentage) VALUES (1, 10000.00, 15.52);
INSERT INTO tb_credit_card (card_config_id, credit_limit, credit_percentage) VALUES (2, -10, 10.00);
INSERT INTO tb_credit_card (card_config_id, credit_limit, credit_percentage) VALUES (1, 10000, -10.00);
INSERT INTO tb_credit_card (card_config_id, credit_limit, credit_percentage) VALUES (2, 8000.00, 20.00);

SELECT * FROM vw_find_wallet w;
SELECT * FROM vw_find_wallet w
LEFT JOIN (
	tb_member m
    INNER JOIN tb_family f ON f.family_id = m.family_id
) ON m.person_id = w.person_id
WHERE w.person_id = 1 AND member_departure_at IS NULL
;

-- person_id = número do código da pessoa
-- p_wallet_name: Nome da carteira (wallet)
-- wallet_type: O tipo do uso da carteira  ('Pessoal', 'Familiar')
-- card_due_date = Data do vencimento do cartão físico
-- card_pix: Código do Pix
-- card_pix_type: tipo deo Pix ('CPF', 'E-mail', 'Celular', 'Código')
-- p_debit_currency: Valor inicial para a carteira
CALL sp_credit_card_insert(1, 'Caixa - Crédito', 'Familiar', '2033-03-02', '32266188810', 1, 10000.00);


-- p_person_id BIGINT: Código da pessoa
-- p_wallet_name VARCHAR(100): Nome da carteira
-- p_wallet_type VARCHAR(100): O tipo do uso da carteira  ('Pessoal', 'Familiar')    
-- p_card_due_date DATETIME: Data do vencimento do cartão físico
-- p_card_pix VARCHAR(100): Código do Pix
-- p_card_pix_type VARCHAR(100): tipo deo Pix ('CPF', 'E-mail', 'Celular', 'Código')
-- p_credit_limit  DECIMAL(10,2): Crédito limite do cartão não pode ser zero ou nulo
-- p_credit_percentage DECIMAL(15,2): Limite para terceiros em porcentagem EX: 10.50    
CALL sp_credit_card_insert(1, 'Caixa - Crédito', 2, '2032-03-02', '32266188810', 1, 10000.00, 15.0);
CALL sp_credit_card_insert(2, 'Itaú', 2, '2032-05-11', '11962636615', 3, 3000.00, 50.0);
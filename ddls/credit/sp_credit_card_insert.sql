-- DROP PROCEDURE sp_credit_card_insert;

DELIMITER $$

CREATE PROCEDURE sp_credit_card_insert(
	IN p_person_id BIGINT,
    IN p_wallet_name VARCHAR(100),
    IN p_wallet_type VARCHAR(100),    
    -- Configuração para cartão
    IN p_card_due_date DATETIME,
	IN p_card_pix VARCHAR(100),
    IN p_card_pix_type VARCHAR(100),
    -- Cartão de Crétido
    IN p_credit_limit  DECIMAL(10,2),
    IN p_credit_percentage DECIMAL(15,2)
)
BEGIN
	-- Criando váriavel
    DECLARE v_wallet_id BIGINT;
    DECLARE v_config_id BIGINT;
    
  		-- Tratamento de erros com rollback automático
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			RESIGNAL;  -- Re-lança o erro para quem chamou
		END;
        
        -- Validações básicas
		IF p_person_id IS NULL OR p_person_id <= 0 THEN
			SIGNAL SQLSTATE '45000' 
			SET MESSAGE_TEXT = 'Código da pesso é obrigatório';
		END IF;

    
    START TRANSACTION;    
        
        -- Criando uma nova carteira (wallet)
        INSERT INTO tb_wallet (person_id, wallet_name, wallet_type) VALUES (p_person_id, p_wallet_name, p_wallet_type);
        
        -- Obtendo o ultimo ID adicionado na tabela (tb_wallet)
        SET v_wallet_id = LAST_INSERT_ID();        
        
		-- Adicionando a configuração do cartão
		INSERT INTO tb_card_config (card_due_date, card_pix, card_pix_type, wallet_id)   VALUES 
			(p_card_due_date, p_card_pix, p_card_pix_type, v_wallet_id);
			
		-- Pegando o ultimo ID adicionado
		SET v_config_id = LAST_INSERT_ID();
			
		-- Criando o cartão de crédito
		INSERT INTO tb_credit_card (card_config_id, credit_limit, credit_percentage) VALUES (v_config_id, p_credit_limit, p_credit_percentage);
        
        SELECT * FROM vw_find_wallet WHERE wallet_id = v_wallet_id;
    
    -- Confirma as operações
    COMMIT;

END$$

DELIMITER ;
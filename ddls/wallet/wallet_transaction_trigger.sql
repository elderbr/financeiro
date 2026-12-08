-- Trigger para desativar membros quando família ficar inativa
-- DROP TRIGGER trg_wallet_transaction_after_insert;

DELIMITER $$
CREATE TRIGGER trg_wallet_transaction_after_insert
AFTER INSERT ON tb_wallet_transaction
FOR EACH ROW
BEGIN
	DECLARE v_exists INT DEFAULT 0;
    DECLARE v_value DECIMAL(10,2);
    
    IF NEW.wt_value > 0 THEN        
    
		SELECT COUNT(1) INTO v_exists
        FROM tb_wallet_history WHERE  wallet_id = NEW.wallet_id AND DATE_FORMAT(wh_create_at, '%Y-%m') = DATE_FORMAT(CURRENT_DATE, '%Y-%m');
        
        IF v_exists = 0 THEN
            -- 2. Se não existe, cria o registro do mês com o valor da transação
            INSERT INTO tb_wallet_history (wh_currency, wallet_id) 
            VALUES (NEW.wt_value, NEW.wallet_id);
		ELSE
            -- 3. Se existe, busca o saldo atual (usando COALESCE para evitar NULL)
            SELECT COALESCE(wh_currency, 0) INTO v_value
            FROM tb_wallet_history
            WHERE wallet_id = NEW.wallet_id
              AND DATE_FORMAT(wh_create_at, '%Y-%m') = DATE_FORMAT(CURRENT_DATE, '%Y-%m')
            LIMIT 1;

            -- 4. Atualiza o saldo somando o novo valor
            UPDATE tb_wallet_history 
            SET wh_currency = v_value + NEW.wt_value 
            WHERE wallet_id = NEW.wallet_id
              AND DATE_FORMAT(wh_create_at, '%Y-%m') = DATE_FORMAT(CURRENT_DATE, '%Y-%m');
        END IF;        
        
    END IF;
END $$
DELIMITER ;
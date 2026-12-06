DELIMITER $$
CREATE PROCEDURE sp_create_family_and_member (
	IN p_family_id BIGINT,
    IN p_family_name VARCHAR(50),
    IN p_person_id BIGINT
)
	BEGIN
		DECLARE v_family_id BIGINT;
        
        -- Tratamento de erros com rollback automático
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			RESIGNAL;  -- Re-lança o erro para quem chamou
		END;

		-- Verifica se foi passado o ID da família
        IF p_family_id IS NULL OR p_family_id = 0 THEN
			-- Buscando o nome da família
			SET v_family_id = COALESCE( (SELECT family_id FROM tb_family WHERE LOWER(family_name) = LOWER(p_family_name)), 0 );        
        END IF;
        
        -- Verifica se existe valor no parâmetro ID da família
        IF p_family_id IS NOT NULL THEN
			SET v_family_id = p_family_id;
        END IF;
        
        IF p_family_id IS NULL OR p_family_id <= 0 THEN
			SIGNAL SQLSTATE '50000' 
			SET MESSAGE_TEXT = 'Código da família é obrigatório';
		END IF;
        
        START TRANSACTION;
        
			-- Verificando se a família existe
			IF v_family_id = 0 THEN
				-- Criando nova família
				INSERT INTO tb_family (family_name) VALUES (p_family_name);
                -- Obtendo o ultimo ID inserido
                SET v_family_id =  LAST_INSERT_ID();
            END IF;
            
            -- Adicionando novo membro na família
			INSERT INTO tb_member (person_id, family_id) VALUES (p_person_id, v_family_id);
        COMMIT;
    END $$
DELIMITER ;
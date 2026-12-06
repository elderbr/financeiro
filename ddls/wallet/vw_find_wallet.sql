
CREATE OR REPLACE VIEW vw_find_wallet AS
	SELECT 
    w.wallet_id, w.wallet_name, w.wallet_type, w.wallet_create_at, w.wallet_active, 
    p.person_id, p.person_name 
    FROM tb_wallet w
    INNER JOIN tb_person p ON p.person_id = w.person_id
    ORDER BY w.wallet_name
;

SELECT * FROM vw_find_wallet;

-- Buscando carteira do tipo Familiar
CREATE OR REPLACE VIEW vw_find_wallet_type_family AS
	SELECT 
	w.*,
	f.family_id, f.family_name, f.family_status
	FROM vw_find_wallet w
	INNER JOIN tb_person p ON p.person_id = w.person_id
	INNER JOIN tb_member m ON m.person_id = p.person_id
	INNER JOIN tb_family f ON f.family_id = m.family_id
    WHERE w.wallet_type = 'Familiar'
;

SELECT * FROM vw_find_wallet_type_family;

-- Buscando carteira do tipo pessoal
CREATE OR REPLACE VIEW vw_find_wallet_type_personal AS
	SELECT 
    *
    FROM vw_find_wallet w
    WHERE w.wallet_type = 'Pessoal'
;
SELECT * FROM vw_find_wallet_type_personal;

SELECT * FROM tb_wallet;

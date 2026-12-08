CREATE OR REPLACE VIEW vw_find_member AS
    SELECT 
     -- Pessoa
    p.person_id, p.person_name, 
    -- Família
    f.family_id, f.family_name, f.family_status,
    -- Membros
    m.member_id, m.member_entry_at, m.member_departure_at 
    FROM
        tb_member m
	INNER JOIN tb_person p ON p.person_id = m.person_id
    INNER JOIN tb_family f ON f.family_id = m.family_id
	ORDER BY f.family_name, m.member_entry_at DESC
;
SELECT * FROM vw_find_member;

-- Buscando membros desativados pegando a ultima data cadastrada 
CREATE OR REPLACE VIEW vw_find_member_inactive AS 
	WITH members AS (
		SELECT 
        m.member_id,
		m.person_id,
		ROW_NUMBER() OVER (
			PARTITION BY person_id
			ORDER BY member_departure_at DESC
		) AS rn FROM tb_member m
		WHERE member_departure_at IS NOT NULL
	)
	SELECT 
     vw.member_id, vw.member_entry_at, vw.member_departure_at,
     vw.person_id, vw.person_name, vw.family_id, vw.family_name, vw.family_status
    FROM members m
	INNER JOIN vw_find_member vw ON vw.person_id = m.person_id
	WHERE m.rn = 1
;
SELECT * FROM vw_find_member_inactive;



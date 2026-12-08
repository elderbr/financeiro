CREATE OR REPLACE VIEW vw_find_family AS 
	SELECT 
    f.family_id, f.family_name, f.family_status,
    p.person_id, p.person_name
    FROM tb_family f
    INNER JOIN tb_member m ON  m.family_id = f.family_id
    INNER JOIN tb_person p ON p.person_id = m.person_id    
    -- WHERE m.member_departure_at IS NOT NULL
    ORDER BY f.family_name, p.person_name, f.family_status
;
SELECT * FROM vw_find_family;
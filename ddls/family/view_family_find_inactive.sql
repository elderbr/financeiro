-- View para buscar membros inativos
-- Famílias inativas
CREATE OR REPLACE VIEW vw_find_family_inactive AS 
	SELECT p.person_id, p.person_name, f.family_id, f.family_name, f.family_status FROM tb_family f
    INNER JOIN tb_member m ON  m.family_id = f.family_id
    INNER JOIN tb_person p ON p.person_id = m.person_id
    WHERE f.family_status = 'Inativo'
    GROUP BY
    p.person_id,
    p.person_name,
    f.family_id,
    f.family_name,
    f.family_status
    ORDER BY f.family_name, p.person_name
;
SELECT * FROM vw_find_family_inactive;


INSERT INTO tb_member (person_id, family_id) VALUES 
-- Família Barbosa
(1,1), (2,1),(3,1), (4,1),
-- Família Dias
(5,2), (6,2),(7,2), (8,2),
-- Família Costa
(9,3), (10,3),(11,3), 
-- Família Oliveira
(12,4), (13,4), (14,4)
;

-- Falhar
INSERT INTO tb_member (person_id, family_id) VALUES 
(1,3);
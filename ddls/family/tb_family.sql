DROP TABLE tb_family;

CREATE TABLE IF NOT EXISTS tb_family (
    family_id BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    family_name VARCHAR(50) NOT NULL UNIQUE COMMENT 'Nome único da família',
    family_status ENUM('Ativo', 'Inativo') DEFAULT 'Ativo' COMMENT 'Status da família',
    family_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    family_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4 COLLATE = UTF8MB4_0900_AI_CI 
COMMENT='Criando a tabela de cadastro de família';

INSERT INTO tb_family (family_name) VALUES ('Barbosa'), ('Paz'), ('Dias'), ('Costa'),('Oliveira');

-- Atualizando o status da família
UPDATE tb_family SET family_status = 'INATIVO' WHERE family_id = 2;

SELECT * FROM tb_family;

SELECT * FROM tb_family f
INNER JOIN tb_member m ON m.family_id = f.family_id;
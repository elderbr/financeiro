DROP TABLE tb_person;

CREATE TABLE IF NOT EXISTS tb_person (
    person_id BIGINT NOT NULL AUTO_INCREMENT,
    person_name VARCHAR(150) NOT NULL COMMENT 'Nome completo da pessoa',
    person_cpf VARCHAR(11) NOT NULL UNIQUE COMMENT 'CPF sem formatação',
    person_email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Email da pessoa',
    person_phone VARCHAR(15) NOT NULL COMMENT 'Telefone com DDD (10 ou 11 dígitos)',
    person_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    person_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    person_status ENUM('Pendente','Ativo','Bloqueado','Excluido') DEFAULT 'Ativo' COMMENT 'Se o usuário está ativo',
    INDEX idx_person_name (person_name),
    CONSTRAINT pk_person PRIMARY KEY (person_id),
    CONSTRAINT chk_person_cpf CHECK ( person_cpf REGEXP '^[0-9]{11}$'),
    CONSTRAINT chk_person_phone CHECK ( person_phone REGEXP '^[0-9]{10,11}$'),
    CONSTRAINT chk_person_email CHECK (person_email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$')
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4 COLLATE = UTF8MB4_0900_AI_CI 
COMMENT='Criando a tabela de cadastro de pessoas';

INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES
    ('Elder Barbosa Romão', '32266188810', 'elder@gmail.com', '11962678834'),
    ('Luanna Paz Barbosa', '35618217807', 'luanna@gmail.com', '11962636615'),
    ('Welder Paz Barbosa', '35618217808', 'welder@gmail.com', '11962636616'),
    ('Laura Barbosa Paz', '32266188812', 'laura@gmail.com', '11962678836');

INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES
('Joaozinho', '32266188820', 'joaozinho@gmail.com', '1196267880a');

SELECT *
FROM
    tb_person;
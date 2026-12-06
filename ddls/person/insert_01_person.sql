START TRANSACTION;

-- Deve FUNCIONAR
INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES ('Teste Valido', '52998224725', 'teste1@exemplo.com', '11999990000');

-- Devem FALHAR (erro 3819: Check constraint 'chk_person_cpf' is violated)
INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES ('Teste Letras', 'abcdefghijk', 'teste2@exemplo.com', '11999990000');

INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES ('Teste Repetido', '11111111111', 'teste3@exemplo.com', '11999990000');

INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES ('Teste Curto', '5299822472', 'teste4@exemplo.com', '11999990000');

-- Deve FUNCIONAR (o banco não calcula dígito verificador, é o esperado)
INSERT INTO tb_person (person_name, person_cpf, person_email, person_phone)
VALUES ('Teste Digito Errado', '12345678900', 'teste5@exemplo.com', '11999990000');

ROLLBACK;  -- desfaz tudo
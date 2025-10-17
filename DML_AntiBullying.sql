-- USAR O BANCO
USE sistema_antibullying;

-- ========================
-- INSERÇÕES (DML)
-- ========================
INSERT INTO Escola (nome_escola, rua, numero, bairro, cidade, estado, cep, telefone, diretor_responsavel)
VALUES ('Escola Modelo', 'Rua das Flores', '123', 'Centro', 'São Paulo', 'SP', '01000-000', '(11) 99999-0000', 'Maria Silva');

INSERT INTO TipoUsuario (descricao)
VALUES ('Administrador'), ('Coordenador'), ('Aluno');

INSERT INTO Sexo (id_sexo, descricao)
VALUES ('M', 'Masculino'), ('F', 'Feminino'), ('O', 'Outro');

INSERT INTO Usuario (nome_completo, email, senha, telefone, data_nascimento, id_sexo, matricula, id_escola, id_tipo_usuario)
VALUES ('João Pereira', 'joao@email.com', 'senha_hash', '(11) 91234-5678', '2005-03-20', 'M', '202301', 1, 3);

INSERT INTO TipoDenuncia (descricao)
VALUES ('Agressão Física'), ('Cyberbullying'), ('Discriminação');

INSERT INTO Denuncia (id_usuario, id_escola, id_tipo_denuncia, descricao, anonima)
VALUES (1, 1, 2, 'Ataques por redes sociais.', TRUE);

INSERT INTO TipoEncaminhamento (descricao)
VALUES ('Encaminhado à psicóloga'), ('Encaminhado à direção');

INSERT INTO ProfissionalExterno (nome_completo, especialidade, contato, instituicao)
VALUES ('Dra. Paula Menezes', 'Psicóloga Escolar', 'paula@instituicao.org', 'Instituto Apoio');

INSERT INTO Atendimento (id_denuncia, id_responsavel, id_profissional_externo, descricao_atendimento, data_inicio, id_tipo_encaminhamento, status)
VALUES (1, 1, 1, 'Atendimento inicial com psicóloga.', '2025-05-26 09:00:00', 1, 'Em andamento');

INSERT INTO HistoricoAtendimento (id_atendimento, status, descricao)
VALUES (1, 'Iniciado', 'Sessão inicial realizada com o aluno.');

INSERT INTO Comentario (id_denuncia, id_usuario, texto)
VALUES (1, 1, 'Comentário de acompanhamento sobre a denúncia.');

INSERT INTO Relatorio (id_escola, periodo_inicial, periodo_final, quantidade_denuncias, observacoes)
VALUES (1, '2025-01-01', '2025-03-31', 5, 'Número elevado de casos em janeiro.');

INSERT INTO Notificacao (id_usuario, id_denuncia, mensagem, tipo)
VALUES (1, 1, 'Sua denúncia foi atualizada.', 'Atualização');

INSERT INTO TipoReferencia (nome)
VALUES ('Denuncia'), ('Atendimento');

INSERT INTO Anexo (id_tipo_referencia, id_referencia, nome_arquivo, caminho_arquivo)
VALUES (1, 1, 'foto_agressao.jpg', '/uploads/foto_agressao.jpg');

INSERT INTO Auditoria (id_usuario, acao, entidade_afetada, id_registro_afetado, ip_origem)
VALUES (1, 'Criou denúncia', 'Denuncia', 1, '192.168.0.1');

INSERT INTO EstatisticaEscolar (id_escola, ano_mes, total_denuncias, denuncias_anonimas, id_tipo_mais_comum)
VALUES (1, '2025-05', 10, 3, 2);

-- ========================
-- ALTERAÇÕES E EXCLUSÕES
-- ========================
UPDATE Atendimento
SET status = 'Encerrado', data_fim = '2025-05-30 11:00:00'
WHERE id_atendimento = 1;

UPDATE Usuario
SET telefone = '(11) 98888-7777'
WHERE id_usuario = 1;

DELETE FROM Comentario
WHERE id_comentario = 1;

DELETE FROM Notificacao
WHERE id_usuario = 1;

-- ========================
-- CONSULTAS COM FILTROS
-- ========================

-- 1. Denúncias anônimas
SELECT * FROM Denuncia
WHERE anonima = TRUE;

-- 2. Usuários do tipo aluno da Escola 1
SELECT nome_completo, email FROM Usuario
WHERE id_tipo_usuario = 3 AND id_escola = 1;

-- 3. Atendimentos com status "Encerrado"
SELECT * FROM Atendimento
WHERE status = 'Encerrado';

-- 4. Denúncias do tipo Cyberbullying
SELECT d.*, t.descricao AS tipo
FROM Denuncia d
JOIN TipoDenuncia t ON d.id_tipo_denuncia = t.id_tipo_denuncia
WHERE t.descricao = 'Cyberbullying';

-- 5. Relatórios com mais de 3 denúncias
SELECT * FROM Relatorio
WHERE quantidade_denuncias > 3;

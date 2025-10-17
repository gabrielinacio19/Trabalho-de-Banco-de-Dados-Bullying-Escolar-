-- Cria o banco de dados
CREATE DATABASE IF NOT EXISTS sistema_antibullying CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE sistema_antibullying;

-- Tabela de Escolas
CREATE TABLE Escola (
    id_escola INT PRIMARY KEY AUTO_INCREMENT,
    nome_escola VARCHAR(100) NOT NULL,
    rua VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado CHAR(2),
    cep VARCHAR(10),
    telefone VARCHAR(15),
    diretor_responsavel VARCHAR(100)
) ENGINE=InnoDB;

-- Tabela de tipos de usuário
CREATE TABLE TipoUsuario (
    id_tipo_usuario INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- Tabela de sexos
CREATE TABLE Sexo (
    id_sexo CHAR(1) PRIMARY KEY, -- M, F, O
    descricao VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

-- Usuários
CREATE TABLE Usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL, -- armazena hash da senha
    telefone VARCHAR(15),
    data_nascimento DATE,
    id_sexo CHAR(1),
    matricula VARCHAR(20),
    id_escola INT,
    id_tipo_usuario INT,
    FOREIGN KEY (id_escola) REFERENCES Escola(id_escola),
    FOREIGN KEY (id_tipo_usuario) REFERENCES TipoUsuario(id_tipo_usuario),
    FOREIGN KEY (id_sexo) REFERENCES Sexo(id_sexo)
) ENGINE=InnoDB;

-- Tipos de denúncia
CREATE TABLE TipoDenuncia (
    id_tipo_denuncia INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Denúncias
CREATE TABLE Denuncia (
    id_denuncia INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT,
    id_escola INT NOT NULL,
    id_tipo_denuncia INT NOT NULL,
    descricao TEXT,
    data_denuncia DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    anonima BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_escola) REFERENCES Escola(id_escola),
    FOREIGN KEY (id_tipo_denuncia) REFERENCES TipoDenuncia(id_tipo_denuncia)
) ENGINE=InnoDB;

-- Tipos de encaminhamento
CREATE TABLE TipoEncaminhamento (
    id_tipo_encaminhamento INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Profissionais externos
CREATE TABLE ProfissionalExterno (
    id_profissional INT PRIMARY KEY AUTO_INCREMENT,
    nome_completo VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    contato VARCHAR(100),
    instituicao VARCHAR(100)
) ENGINE=InnoDB;

-- Atendimentos
CREATE TABLE Atendimento (
    id_atendimento INT PRIMARY KEY AUTO_INCREMENT,
    id_denuncia INT NOT NULL,
    id_responsavel INT NOT NULL,
    id_profissional_externo INT,
    descricao_atendimento TEXT,
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME,
    id_tipo_encaminhamento INT,
    status VARCHAR(50),
    FOREIGN KEY (id_denuncia) REFERENCES Denuncia(id_denuncia),
    FOREIGN KEY (id_responsavel) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_profissional_externo) REFERENCES ProfissionalExterno(id_profissional),
    FOREIGN KEY (id_tipo_encaminhamento) REFERENCES TipoEncaminhamento(id_tipo_encaminhamento)
) ENGINE=InnoDB;

-- Histórico dos atendimentos
CREATE TABLE HistoricoAtendimento (
    id_historico INT PRIMARY KEY AUTO_INCREMENT,
    id_atendimento INT NOT NULL,
    data DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    descricao TEXT,
    FOREIGN KEY (id_atendimento) REFERENCES Atendimento(id_atendimento)
) ENGINE=InnoDB;

-- Comentários nas denúncias
CREATE TABLE Comentario (
    id_comentario INT PRIMARY KEY AUTO_INCREMENT,
    id_denuncia INT NOT NULL,
    id_usuario INT NOT NULL,
    data_comentario DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    texto TEXT NOT NULL,
    FOREIGN KEY (id_denuncia) REFERENCES Denuncia(id_denuncia),
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
) ENGINE=InnoDB;

-- Relatórios por escola
CREATE TABLE Relatorio (
    id_relatorio INT PRIMARY KEY AUTO_INCREMENT,
    id_escola INT NOT NULL,
    periodo_inicial DATE NOT NULL,
    periodo_final DATE NOT NULL,
    quantidade_denuncias INT NOT NULL DEFAULT 0,
    observacoes TEXT,
    FOREIGN KEY (id_escola) REFERENCES Escola(id_escola)
) ENGINE=InnoDB;

-- Notificações
CREATE TABLE Notificacao (
    id_notificacao INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    id_denuncia INT,
    mensagem TEXT NOT NULL,
    tipo VARCHAR(50),
    data_envio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    visualizado BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_denuncia) REFERENCES Denuncia(id_denuncia)
) ENGINE=InnoDB;

-- Tabela para substituir ENUM tipo_referencia
CREATE TABLE TipoReferencia (
    id_tipo_referencia INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- Anexos (vinculados à denúncia ou atendimento)
CREATE TABLE Anexo (
    id_anexo INT PRIMARY KEY AUTO_INCREMENT,
    id_tipo_referencia INT NOT NULL,
    id_referencia INT NOT NULL,
    nome_arquivo VARCHAR(255) NOT NULL,
    caminho_arquivo VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_tipo_referencia) REFERENCES TipoReferencia(id_tipo_referencia)
) ENGINE=InnoDB;

-- Auditoria de ações
CREATE TABLE Auditoria (
    id_auditoria INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    acao VARCHAR(255),
    entidade_afetada VARCHAR(100),
    id_registro_afetado INT,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_origem VARCHAR(45),
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
) ENGINE=InnoDB;

-- Estatísticas por escola e mês
CREATE TABLE EstatisticaEscolar (
    id_estatistica INT PRIMARY KEY AUTO_INCREMENT,
    id_escola INT NOT NULL,
    ano_mes CHAR(7), -- formato YYYY-MM
    total_denuncias INT DEFAULT 0,
    denuncias_anonimas INT DEFAULT 0,
    id_tipo_mais_comum INT,
    FOREIGN KEY (id_escola) REFERENCES Escola(id_escola),
    FOREIGN KEY (id_tipo_mais_comum) REFERENCES TipoDenuncia(id_tipo_denuncia)
) ENGINE=InnoDB;

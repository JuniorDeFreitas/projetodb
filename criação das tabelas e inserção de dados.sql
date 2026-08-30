USE db_streaming

-- 1. CRIAÇÃO DAS TABELAS
CREATE TABLE Usuario 
( 
    id_usuario INT IDENTITY(1,1) PRIMARY KEY,  
    nome VARCHAR(100) NOT NULL,  
    email VARCHAR(100) UNIQUE NOT NULL,  
    senha VARCHAR(255) NOT NULL,  
    data_cadastro DATETIME DEFAULT GETDATE()
); 

CREATE TABLE Plano 
( 
    id_plano INT IDENTITY(1,1) PRIMARY KEY,  
    id_usuario INT,  
    nome_plano VARCHAR(50) NOT NULL,  
    limite_telas INT NOT NULL,  
    preco DECIMAL(10, 2) NOT NULL
); 

CREATE TABLE Filme 
( 
    id_filme INT IDENTITY(1,1) PRIMARY KEY,  
    titulo VARCHAR(150) NOT NULL,  
    sinopse VARCHAR(MAX),  
    ano_lancamento INT,  
    duracao_minutos INT
); 

CREATE TABLE Categoria 
( 
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,  
    nome_categoria VARCHAR(50) NOT NULL
); 

CREATE TABLE Pertence 
(
    id_filme INT,
    id_categoria INT,
    PRIMARY KEY (id_filme, id_categoria)
);

-- Relacionamentos (Chaves Estrangeiras)
ALTER TABLE Plano 
ADD CONSTRAINT FK_Plano_Usuario
FOREIGN KEY (id_usuario) 
REFERENCES Usuario (id_usuario)
ON DELETE CASCADE;

ALTER TABLE Pertence 
ADD CONSTRAINT FK_Pertence_Filme
FOREIGN KEY (id_filme) 
REFERENCES Filme (id_filme)
ON DELETE CASCADE;

ALTER TABLE Pertence 
ADD CONSTRAINT FK_Pertence_Categoria
FOREIGN KEY (id_categoria) 
REFERENCES Categoria (id_categoria)
ON DELETE CASCADE;

-- 2. INSERÇÃO DE DADOS DE TESTE
INSERT INTO Usuario (nome, email, senha) VALUES 
('Carlos Silva', 'carlos.silva@email.com', 'hash_senha_123'),
('Mariana Souza', 'mariana.souza@email.com', 'hash_senha_456'),
('Roberto Alves', 'roberto.alves@email.com', 'hash_senha_789'),
('Fernanda Lima', 'fernanda.lima@email.com', 'hash_senha_abc');

INSERT INTO Plano (id_usuario, nome_plano, limite_telas, preco) VALUES 
(1, 'Premium 4K', 4, 55.90),
(2, 'Padrão HD', 2, 39.90),
(3, 'Básico', 1, 25.90),
(4, 'Premium 4K', 4, 55.90);

INSERT INTO Categoria (nome_categoria) VALUES 
('Ação'),
('Ficção Científica'),
('Drama'),
('Comédia'),
('Aventura');

INSERT INTO Filme (titulo, sinopse, ano_lancamento, duracao_minutos) VALUES 
('Inception', 'Um ladrão que rouba segredos corporativos através do uso de tecnologia de compartilhamento de sonhos.', 2010, 148),
('Interstellar', 'Uma equipe de exploradores viaja através de um buraco de minhoca no espaço na tentativa de garantir a sobrevivência da humanidade.', 2014, 169),
('The Dark Knight', 'Quando a ameaça conhecida como Coringa surge de seu passado misterioso, causa estragos e caos no povo de Gotham.', 2008, 152),
('Matrix', 'Um hacker descobre que a realidade em que vive é uma simulação computadorizada.', 1999, 136),
('Pulp Fiction', 'As vidas de dois assassinos da máfia, um boxeador e um gangster se entrelaçam em quatro histórias de violência e redenção.', 1994, 154);

INSERT INTO Pertence (id_filme, id_categoria) VALUES 
(1, 1), (1, 2),
(2, 2), (2, 5),
(3, 1), (3, 3),
(4, 1), (4, 2),
(5, 3);
GO


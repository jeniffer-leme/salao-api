DROP DATABASE salao_db;

CREATE DATABASE IF NOT EXISTS salao_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE salao_db;


CREATE TABLE usuario (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  senha VARCHAR(255) NOT NULL,
  telefone VARCHAR(20),
  perfil ENUM('CLIENTE', 'PROFISSIONAL', 'ADMIN') NOT NULL DEFAULT 'CLIENTE',
  criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE servico (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  categoria VARCHAR(50) NOT NULL,
  duracao_minutos INT NOT NULL CHECK (duracao_minutos > 0),
  preco DECIMAL(10,2) NOT NULL CHECK (preco >= 0),
  ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE profissional (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  usuario_id BIGINT UNIQUE,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  FOREIGN KEY (usuario_id) REFERENCES usuario(id)
);

CREATE TABLE profissional_servico (
  profissional_id BIGINT NOT NULL,
  servico_id BIGINT NOT NULL,
  PRIMARY KEY (profissional_id, servico_id),
  FOREIGN KEY (profissional_id) REFERENCES profissional(id),
  FOREIGN KEY (servico_id) REFERENCES servico(id)
);

CREATE TABLE agendamento (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  cliente_id BIGINT NOT NULL,
  profissional_id BIGINT NOT NULL,
  servico_id BIGINT NOT NULL,
  data_hora_inicio DATETIME NOT NULL,
  data_hora_fim DATETIME NOT NULL,
  status ENUM('AGENDADO', 'CONCLUIDO', 'CANCELADO', 'FALTOU') NOT NULL DEFAULT 'AGENDADO',
  preco_cobrado DECIMAL(10,2) NOT NULL,
  criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  cancelado_em DATETIME,
  FOREIGN KEY (cliente_id) REFERENCES usuario(id),
  FOREIGN KEY (profissional_id) REFERENCES profissional(id),
  FOREIGN KEY (servico_id) REFERENCES servico(id),
  INDEX idx_agenda_profissional (profissional_id, data_hora_inicio, data_hora_fim)
);



INSERT INTO servico (nome, categoria, duracao_minutos, preco) VALUES
  ('Design de sobrancelha', 'Sobrancelha', 30, 40.00),
  ('Manicure', 'Unha', 60, 35.00),
  ('Corte feminino', 'Cabelo', 60, 80.00),
  ('Coloração', 'Cabelo', 150, 180.00),
  ('Depilação de perna', 'Depilação', 45, 55.00);

INSERT INTO profissional (nome) VALUES
  ('Ana'), ('Beatriz'), ('Carla');

INSERT INTO profissional_servico VALUES
  (1, 1), (1, 5),
  (2, 2),
  (3, 3), (3, 4);
  
  
  SELECT * FROM usuario;
  SELECT * FROM servico;
  SELECT * FROM profissional;
  SELECT * FROM profissional_servico;
  SELECT * FROM agendamento;
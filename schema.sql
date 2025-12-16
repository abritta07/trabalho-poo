-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS futebol_db;
USE futebol_db;

-- Tabela de Times
CREATE TABLE IF NOT EXISTS times (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    cidade VARCHAR(100) NOT NULL,
    ano_fundacao INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Jogadores
CREATE TABLE IF NOT EXISTS jogadores (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    posicao VARCHAR(50) NOT NULL,
    idade INT NOT NULL,
    time_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (time_id) REFERENCES times(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Partidas
CREATE TABLE IF NOT EXISTS partidas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    data DATETIME NOT NULL,
    local VARCHAR(150) NOT NULL,
    time_casa_id BIGINT NOT NULL,
    time_visitante_id BIGINT NOT NULL,
    placar_casa INT DEFAULT 0,
    placar_visitante INT DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'agendada',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (time_casa_id) REFERENCES times(id) ON DELETE CASCADE,
    FOREIGN KEY (time_visitante_id) REFERENCES times(id) ON DELETE CASCADE,
    CHECK (status IN ('agendada', 'em andamento', 'finalizada'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Estatísticas de Jogadores em Partidas
CREATE TABLE IF NOT EXISTS estatisticas_partida (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    partida_id BIGINT NOT NULL,
    jogador_id BIGINT NOT NULL,
    gols INT DEFAULT 0,
    assistencias INT DEFAULT 0,
    cartoes_amarelos INT DEFAULT 0,
    cartoes_vermelhos INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (partida_id) REFERENCES partidas(id) ON DELETE CASCADE,
    FOREIGN KEY (jogador_id) REFERENCES jogadores(id) ON DELETE CASCADE,
    UNIQUE KEY unique_jogador_partida (partida_id, jogador_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Índices para melhor performance
CREATE INDEX idx_jogadores_time_id ON jogadores(time_id);
CREATE INDEX idx_partidas_time_casa ON partidas(time_casa_id);
CREATE INDEX idx_partidas_time_visitante ON partidas(time_visitante_id);
CREATE INDEX idx_partidas_data ON partidas(data);
CREATE INDEX idx_estatisticas_partida ON estatisticas_partida(partida_id);
CREATE INDEX idx_estatisticas_jogador ON estatisticas_partida(jogador_id);

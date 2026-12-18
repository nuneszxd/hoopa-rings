PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS servicos (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    url TEXT NOT NULL UNIQUE,
    intervalo_sec INTEGER NOT NULL DEFAULT 60,
    ativo INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS checagens (
    id INTEGER PRIMARY KEY,
    servico_id INTEGER NOT NULL,
    verificado_em INTEGER NOT NULL,
    http_code INTEGER,
    response_time_ms INTEGER,
    status TEXT NOT NULL
        CHECK (status IN ('up', 'slow', 'down')),
    erro_message TEXT,

    FOREIGN KEY (servico_id) REFERENCES servicos(id)
        ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_checagens_servico_verificado_em
ON checagens (servico_id, verificado_em DESC);
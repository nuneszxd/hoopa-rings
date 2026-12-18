CREATE TABLE IF NOT EXISTS servicos (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    url TEXT NOT NULL UNIQUE,
    intervalo_sec INTEGER NOT NULL DEFAULT 60,
    ativo INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS checagens (
    id INTEGER PRIMARY KEY,
    verificado_em INTEGER NOT NULL,
    http_code INTEGER,
    response_time_ms INTEGER,
    status TEXT NOT NULL
        CHECK (status IN ('up', 'slow', 'down')),
    erro_message TEXT
);
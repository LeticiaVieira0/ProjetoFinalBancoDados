PRAGMA foreign_keys = ON;

CREATE TABLE categoria (
    id_categoria  INTEGER PRIMARY KEY AUTOINCREMENT,
    nome          TEXT    NOT NULL UNIQUE
);

CREATE TABLE produto (
    id_produto          INTEGER PRIMARY KEY AUTOINCREMENT,
    nome                TEXT    NOT NULL,
    preco               REAL    NOT NULL CHECK (preco > 0),
    quantidade_estoque  INTEGER NOT NULL DEFAULT 0 CHECK (quantidade_estoque >= 0),
    id_categoria        INTEGER NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria)
);

CREATE TABLE cliente (
    cpf    TEXT PRIMARY KEY,
    nome   TEXT NOT NULL,
    email  TEXT NOT NULL UNIQUE CHECK (email LIKE '%_@_%._%')
);

-- Atributo multivalorado "telefone" do cliente vira tabela própria
CREATE TABLE cliente_telefone (
    cpf       TEXT NOT NULL,
    telefone  TEXT NOT NULL,
    PRIMARY KEY (cpf, telefone),
    FOREIGN KEY (cpf) REFERENCES cliente (cpf) ON DELETE CASCADE
);

CREATE TABLE funcionario (
    id_funcionario  INTEGER PRIMARY KEY AUTOINCREMENT,
    nome            TEXT NOT NULL,
    cargo           TEXT NOT NULL
);

CREATE TABLE pedido (
    id_pedido           INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_retirada     TEXT NOT NULL UNIQUE,                      
    data_pedido         TEXT NOT NULL DEFAULT (datetime('now','localtime')),
    data_pagamento      TEXT,
    forma_pagamento     TEXT NOT NULL
                        CHECK (forma_pagamento IN ('pix','cartao_credito','cartao_debito','boleto')),
    status              TEXT NOT NULL DEFAULT 'pendente'
                        CHECK (status IN ('pendente','pronto','retirado','cancelado')),
    motivo_cancelamento TEXT,
    cpf_cliente         TEXT NOT NULL,
    CHECK (data_pagamento IS NULL OR data_pagamento >= data_pedido),
    CHECK (status <> 'cancelado' OR motivo_cancelamento IS NOT NULL),
    FOREIGN KEY (cpf_cliente) REFERENCES cliente (cpf)
);

-- Relacionamento N:N "contém" entre Pedido e Produto
CREATE TABLE item_pedido (
    id_pedido       INTEGER NOT NULL,
    id_produto      INTEGER NOT NULL,
    quantidade      INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unitario  REAL    NOT NULL CHECK (preco_unitario > 0),
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido)  REFERENCES pedido  (id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produto (id_produto)
);

-- Entidade fraca: depende do cliente que autoriza
CREATE TABLE pessoa_autorizada (
    cpf_cliente          TEXT NOT NULL,
    cpf                  TEXT NOT NULL,
    nome                 TEXT NOT NULL,
    validade_autorizacao TEXT NOT NULL,
    PRIMARY KEY (cpf_cliente, cpf),
    FOREIGN KEY (cpf_cliente) REFERENCES cliente (cpf) ON DELETE CASCADE
);

CREATE TABLE retirada (
    id_retirada             INTEGER PRIMARY KEY AUTOINCREMENT,
    id_pedido               INTEGER NOT NULL UNIQUE,
    data_hora               TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    tipo_retirante          TEXT    NOT NULL CHECK (tipo_retirante IN ('cliente','autorizado')),
    cpf_cliente_autorizante TEXT,
    cpf_autorizado          TEXT,
    id_funcionario          INTEGER NOT NULL,
    CHECK (
        (tipo_retirante = 'cliente'    AND cpf_cliente_autorizante IS NULL AND cpf_autorizado IS NULL)
     OR (tipo_retirante = 'autorizado' AND cpf_cliente_autorizante IS NOT NULL AND cpf_autorizado IS NOT NULL)
    ),
    FOREIGN KEY (id_pedido)      REFERENCES pedido (id_pedido),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario),
    FOREIGN KEY (cpf_cliente_autorizante, cpf_autorizado)
        REFERENCES pessoa_autorizada (cpf_cliente, cpf)
);

-- Entidade fraca: identificada por (pedido, sequência)
CREATE TABLE historico_pedido (
    id_pedido       INTEGER NOT NULL,
    seq             INTEGER NOT NULL CHECK (seq > 0),
    data_hora       TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    status_anterior TEXT CHECK (status_anterior IN ('pendente','pronto','retirado','cancelado')),
    status_novo     TEXT NOT NULL CHECK (status_novo IN ('pendente','pronto','retirado','cancelado')),
    id_funcionario  INTEGER NOT NULL,
    PRIMARY KEY (id_pedido, seq),
    FOREIGN KEY (id_pedido)      REFERENCES pedido (id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario)
);

ALTER TABLE funcionario
    ADD COLUMN ativo INTEGER NOT NULL DEFAULT 1 CHECK (ativo IN (0,1));

CREATE INDEX idx_pedido_cliente ON pedido (cpf_cliente);
CREATE INDEX idx_pedido_status  ON pedido (status, data_pagamento);
CREATE INDEX idx_item_produto   ON item_pedido (id_produto);

-- Trigger 1 (RN10): ao cancelar um pedido, os itens voltam ao estoque.
CREATE TRIGGER trg_cancelamento_devolve_estoque
AFTER UPDATE OF status ON pedido
WHEN NEW.status = 'cancelado' AND OLD.status <> 'cancelado'
BEGIN
    UPDATE produto
       SET quantidade_estoque = quantidade_estoque + (
               SELECT i.quantidade
                 FROM item_pedido i
                WHERE i.id_pedido  = NEW.id_pedido
                  AND i.id_produto = produto.id_produto)
     WHERE id_produto IN (SELECT id_produto FROM item_pedido WHERE id_pedido = NEW.id_pedido);
END;

-- Trigger 2 (RN5): pedido cancelado não pode ser retirado.
CREATE TRIGGER trg_bloqueia_retirada_cancelado
BEFORE INSERT ON retirada
WHEN (SELECT status FROM pedido WHERE id_pedido = NEW.id_pedido) = 'cancelado'
BEGIN
    SELECT RAISE(ABORT, 'Pedido cancelado não pode ser retirado');
END;

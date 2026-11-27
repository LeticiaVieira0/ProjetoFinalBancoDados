-- =====================================================================
-- Projeto Final de Banco de Dados - Retirada de Pedidos Online (Translaser)
-- Arquivo: 02_dml.sql  |  Povoamento (INSERT), UPDATE e DELETE
-- Execute depois do 01_ddl.sql
-- =====================================================================

PRAGMA foreign_keys = ON;

-- ---------------------------------------------------------------------
-- CATEGORIAS (5)
-- ---------------------------------------------------------------------
INSERT INTO categoria (id_categoria, nome) VALUES
(1, 'Impressoras 3D'),
(2, 'Filamentos e Resinas'),
(3, 'Peças e Reposição'),
(4, 'Ferramentas'),
(5, 'Acessórios');

-- ---------------------------------------------------------------------
-- PRODUTOS (20)
-- ---------------------------------------------------------------------
INSERT INTO produto (id_produto, nome, preco, quantidade_estoque, id_categoria) VALUES
(1,  'Impressora 3D Ender Pro',       2500.00,  8, 1),
(2,  'Impressora 3D Resina Mini',     1800.00,  5, 1),
(3,  'Filamento PLA Preto 1kg',         89.90, 60, 2),
(4,  'Filamento PLA Branco 1kg',        89.90, 45, 2),
(5,  'Filamento PETG Azul 1kg',        119.90, 30, 2),
(6,  'Filamento ABS Cinza 1kg',         99.90, 25, 2),
(7,  'Bico Nozzle 0.4mm',               19.90,100, 3),
(8,  'Mesa Aquecida 235mm',            149.90, 12, 3),
(9,  'Correia GT2 2m',                  24.90, 40, 3),
(10, 'Ventoinha 4010',                  29.90, 35, 3),
(11, 'Espátula de Remoção',             34.90, 50, 4),
(12, 'Alicate de Corte',                39.90, 22, 4),
(13, 'Paquímetro Digital',              79.90, 15, 4),
(14, 'Fita Kapton',                     17.90, 70, 5),
(15, 'Cola Bastão para Mesa',           14.90, 80, 5),
(16, 'Carretel Suporte',                44.90, 18, 5),
(17, 'Resina UV Cinza 500ml',          129.90, 20, 2),
(18, 'Placa Controladora',             289.90,  7, 3),
(19, 'Kit Hotend Completo',            199.90, 10, 3),
(20, 'Kit de Lixas Finas',              22.90, 40, 4);

-- ---------------------------------------------------------------------
-- CLIENTES (20) e TELEFONES (atributo multivalorado)
-- ---------------------------------------------------------------------
INSERT INTO cliente (cpf, nome, email) VALUES
('111.111.111-01', 'Ana Souza',        'ana.souza@gmail.com'),
('111.111.111-02', 'Bruno Lima',       'bruno.lima@outlook.com'),
('111.111.111-03', 'Carla Mendes',     'carla.mendes@gmail.com'),
('111.111.111-04', 'Diego Alves',      'diego.alves@uol.com.br'),
('111.111.111-05', 'Elisa Rocha',      'elisa.rocha@gmail.com'),
('111.111.111-06', 'Felipe Costa',     'felipe.costa@hotmail.com'),
('111.111.111-07', 'Gabriela Nunes',   'gabriela.nunes@gmail.com'),
('111.111.111-08', 'Henrique Dias',    'henrique.dias@outlook.com'),
('111.111.111-09', 'Isabela Martins',  'isabela.martins@gmail.com'),
('111.111.111-10', 'João Pereira',     'joao.pereira@uol.com.br'),
('111.111.111-11', 'Karina Duarte',    'karina.duarte@gmail.com'),
('111.111.111-12', 'Lucas Ferreira',   'lucas.ferreira@hotmail.com'),
('111.111.111-13', 'Mariana Teixeira', 'mariana.teixeira@gmail.com'),
('111.111.111-14', 'Nicolas Barros',   'nicolas.barros@outlook.com'),
('111.111.111-15', 'Olívia Campos',    'olivia.campos@gmail.com'),
('111.111.111-16', 'Paulo Ribeiro',    'paulo.ribeiro@uol.com.br'),
('111.111.111-17', 'Quésia Moraes',    'quesia.moraes@gmail.com'),
('111.111.111-18', 'Rafael Gomes',     'rafael.gomes@hotmail.com'),
('111.111.111-19', 'Sofia Araújo',     'sofia.araujo@gmail.com'),
('111.111.111-20', 'Thiago Cardoso',   'thiago.cardoso@outlook.com');

INSERT INTO cliente_telefone (cpf, telefone) VALUES
('111.111.111-01', '(11) 91111-0001'),
('111.111.111-01', '(11) 3333-0001'),
('111.111.111-02', '(11) 91111-0002'),
('111.111.111-03', '(21) 92222-0003'),
('111.111.111-04', '(31) 93333-0004'),
('111.111.111-05', '(11) 91111-0005'),
('111.111.111-06', '(41) 94444-0006'),
('111.111.111-06', '(41) 3333-0006'),
('111.111.111-07', '(11) 91111-0007'),
('111.111.111-08', '(51) 95555-0008'),
('111.111.111-09', '(11) 91111-0009'),
('111.111.111-10', '(21) 92222-0010'),
('111.111.111-11', '(31) 93333-0011'),
('111.111.111-12', '(11) 91111-0012'),
('111.111.111-13', '(41) 94444-0013'),
('111.111.111-14', '(11) 91111-0014'),
('111.111.111-14', '(11) 3333-0014'),
('111.111.111-15', '(51) 95555-0015'),
('111.111.111-16', '(21) 92222-0016'),
('111.111.111-17', '(11) 91111-0017'),
('111.111.111-18', '(31) 93333-0018'),
('111.111.111-19', '(41) 94444-0019'),
('111.111.111-20', '(11) 91111-0020');

-- ---------------------------------------------------------------------
-- FUNCIONÁRIOS (6)
-- ---------------------------------------------------------------------
INSERT INTO funcionario (id_funcionario, nome, cargo) VALUES
(1, 'Marcos Silva',   'Atendente'),
(2, 'Patrícia Lopes', 'Atendente'),
(3, 'Renato Cruz',    'Estoquista'),
(4, 'Juliana Prado',  'Gerente'),
(5, 'Fábio Santos',   'Atendente'),
(6, 'Luciana Reis',   'Estoquista');

-- ---------------------------------------------------------------------
-- PESSOAS AUTORIZADAS (6) - entidade fraca
-- ---------------------------------------------------------------------
INSERT INTO pessoa_autorizada (cpf_cliente, cpf, nome, validade_autorizacao) VALUES
('111.111.111-01', '900.111.222-00', 'Beatriz Souza',   '2026-09-30'),
('111.111.111-03', '900.111.222-01', 'Marta Oliveira',  '2026-12-31'),
('111.111.111-06', '900.111.222-02', 'Pedro Tavares',   '2026-11-30'),
('111.111.111-09', '900.111.222-03', 'Renata Pinto',    '2026-12-15'),
('111.111.111-12', '900.111.222-04', 'Sérgio Brandão',  '2027-01-31'),
('111.111.111-18', '900.111.222-05', 'Tânia Faria',     '2026-12-20');

-- ---------------------------------------------------------------------
-- PEDIDOS (20)
-- ---------------------------------------------------------------------
INSERT INTO pedido (id_pedido, codigo_retirada, data_pedido, data_pagamento, forma_pagamento, status, motivo_cancelamento, cpf_cliente) VALUES
(1,  'TR-0001', '2026-10-02 10:15:00', '2026-10-02 10:20:00', 'pix',            'retirado',  NULL, '111.111.111-01'),
(2,  'TR-0002', '2026-10-03 14:00:00', '2026-10-03 14:05:00', 'cartao_credito', 'retirado',  NULL, '111.111.111-02'),
(3,  'TR-0003', '2026-10-05 09:30:00', '2026-10-05 09:32:00', 'pix',            'retirado',  NULL, '111.111.111-03'),
(4,  'TR-0004', '2026-10-08 16:45:00', '2026-10-09 08:00:00', 'boleto',         'retirado',  NULL, '111.111.111-04'),
(5,  'TR-0005', '2026-10-10 11:00:00', '2026-10-10 11:02:00', 'cartao_debito',  'retirado',  NULL, '111.111.111-05'),
(6,  'TR-0006', '2026-10-14 13:20:00', '2026-10-14 13:25:00', 'pix',            'retirado',  NULL, '111.111.111-06'),
(7,  'TR-0007', '2026-10-18 18:10:00', '2026-10-18 18:12:00', 'cartao_credito', 'retirado',  NULL, '111.111.111-01'),
(8,  'TR-0008', '2026-10-22 08:50:00', '2026-10-22 08:55:00', 'pix',            'retirado',  NULL, '111.111.111-07'),
(9,  'TR-0009', '2026-10-25 15:30:00', '2026-10-25 15:33:00', 'pix',            'retirado',  NULL, '111.111.111-08'),
(10, 'TR-0010', '2026-11-02 12:00:00', '2026-11-02 12:04:00', 'cartao_credito', 'retirado',  NULL, '111.111.111-02'),
(11, 'TR-0011', '2026-11-12 10:00:00', '2026-11-12 10:03:00', 'pix',            'pronto',    NULL, '111.111.111-09'),
(12, 'TR-0012', '2026-11-14 17:20:00', '2026-11-14 17:25:00', 'cartao_credito', 'pronto',    NULL, '111.111.111-10'),
(13, 'TR-0013', '2026-11-18 09:10:00', '2026-11-18 09:12:00', 'pix',            'pronto',    NULL, '111.111.111-11'),
(14, 'TR-0014', '2026-11-19 14:30:00', '2026-11-19 14:32:00', 'pix',            'pendente',  NULL, '111.111.111-12'),
(15, 'TR-0015', '2026-11-20 11:45:00', '2026-11-20 11:50:00', 'cartao_debito',  'pendente',  NULL, '111.111.111-13'),
(16, 'TR-0016', '2026-11-21 08:20:00', '2026-11-21 08:22:00', 'pix',            'pendente',  NULL, '111.111.111-14'),
(17, 'TR-0017', '2026-09-20 10:00:00', '2026-09-20 10:05:00', 'pix',            'cancelado', 'Prazo de retirada expirado (20 dias)', '111.111.111-15'),
(18, 'TR-0018', '2026-10-01 15:00:00', '2026-10-01 15:02:00', 'cartao_credito', 'cancelado', 'Prazo de retirada expirado (20 dias)', '111.111.111-16'),
(19, 'TR-0019', '2026-11-05 13:00:00', NULL,                  'boleto',         'cancelado', 'Cliente desistiu da compra',          '111.111.111-17'),
(20, 'TR-0020', '2026-11-10 09:00:00', '2026-11-10 09:03:00', 'pix',            'pronto',    NULL, '111.111.111-18');

-- ---------------------------------------------------------------------
-- ITENS DOS PEDIDOS (relacionamento N:N)
-- ---------------------------------------------------------------------
INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1,  1,  1, 2500.00), (1,  3,  2,   89.90),
(2,  3,  1,   89.90), (2,  4,  1,   89.90), (2,  7,  2,  19.90),
(3,  2,  1, 1800.00), (3, 17,  2,  129.90),
(4,  8,  1,  149.90), (4,  7,  1,   19.90),
(5,  5,  2,  119.90), (5, 14,  1,   17.90),
(6,  1,  1, 2500.00), (6,  6,  1,   99.90), (6,  3,  1,  89.90),
(7, 11,  1,   34.90), (7, 12,  1,   39.90), (7, 13,  1,  79.90),
(8, 18,  1,  289.90), (8, 10,  2,   29.90),
(9,  3,  3,   89.90), (9, 15,  2,   14.90),
(10,19,  1,  199.90), (10, 7,  1,   19.90), (10, 9,  2,  24.90),
(11, 4,  2,   89.90), (11,16,  1,   44.90),
(12, 1,  1, 2500.00), (12, 5,  1,  119.90),
(13,20,  2,   22.90), (13,14,  2,   17.90),
(14, 3,  1,   89.90), (14, 7,  3,   19.90),
(15,12,  1,   39.90),
(16, 2,  1, 1800.00), (16,17,  1,  129.90),
(17, 6,  2,   99.90),
(18, 9,  1,   24.90), (18,10,  1,   29.90),
(19,13,  1,   79.90),
(20, 1,  1, 2500.00), (20, 3,  2,   89.90), (20, 4,  1,  89.90);

-- ---------------------------------------------------------------------
-- RETIRADAS (pedidos 1 a 10)
-- ---------------------------------------------------------------------
INSERT INTO retirada (id_retirada, id_pedido, data_hora, tipo_retirante, cpf_cliente_autorizante, cpf_autorizado, id_funcionario) VALUES
(1,  1,  '2026-10-03 11:00:00', 'cliente',    NULL,             NULL,             1),
(2,  2,  '2026-10-05 15:30:00', 'cliente',    NULL,             NULL,             2),
(3,  3,  '2026-10-06 10:10:00', 'autorizado', '111.111.111-03', '900.111.222-01', 1),
(4,  4,  '2026-10-12 09:40:00', 'cliente',    NULL,             NULL,             5),
(5,  5,  '2026-10-11 16:00:00', 'cliente',    NULL,             NULL,             2),
(6,  6,  '2026-10-16 14:15:00', 'autorizado', '111.111.111-06', '900.111.222-02', 1),
(7,  7,  '2026-10-20 17:50:00', 'cliente',    NULL,             NULL,             5),
(8,  8,  '2026-10-23 10:00:00', 'cliente',    NULL,             NULL,             2),
(9,  9,  '2026-10-28 11:25:00', 'cliente',    NULL,             NULL,             1),
(10, 10, '2026-11-04 13:00:00', 'cliente',    NULL,             NULL,             5);

-- ---------------------------------------------------------------------
-- HISTÓRICO DE STATUS DOS PEDIDOS (entidade fraca)
-- ---------------------------------------------------------------------
INSERT INTO historico_pedido (id_pedido, seq, data_hora, status_anterior, status_novo, id_funcionario) VALUES
(1,  1, '2026-10-02 16:00:00', 'pendente', 'pronto',    3),
(1,  2, '2026-10-03 11:00:00', 'pronto',   'retirado',  1),
(2,  1, '2026-10-04 09:00:00', 'pendente', 'pronto',    3),
(2,  2, '2026-10-05 15:30:00', 'pronto',   'retirado',  2),
(3,  1, '2026-10-05 15:00:00', 'pendente', 'pronto',    6),
(3,  2, '2026-10-06 10:10:00', 'pronto',   'retirado',  1),
(4,  1, '2026-10-09 10:00:00', 'pendente', 'pronto',    3),
(4,  2, '2026-10-12 09:40:00', 'pronto',   'retirado',  5),
(5,  1, '2026-10-10 17:00:00', 'pendente', 'pronto',    6),
(5,  2, '2026-10-11 16:00:00', 'pronto',   'retirado',  2),
(6,  1, '2026-10-15 09:30:00', 'pendente', 'pronto',    3),
(6,  2, '2026-10-16 14:15:00', 'pronto',   'retirado',  1),
(7,  1, '2026-10-19 10:00:00', 'pendente', 'pronto',    6),
(7,  2, '2026-10-20 17:50:00', 'pronto',   'retirado',  5),
(8,  1, '2026-10-22 14:00:00', 'pendente', 'pronto',    3),
(8,  2, '2026-10-23 10:00:00', 'pronto',   'retirado',  2),
(9,  1, '2026-10-26 09:00:00', 'pendente', 'pronto',    6),
(9,  2, '2026-10-28 11:25:00', 'pronto',   'retirado',  1),
(10, 1, '2026-11-03 10:30:00', 'pendente', 'pronto',    3),
(10, 2, '2026-11-04 13:00:00', 'pronto',   'retirado',  5),
(11, 1, '2026-11-13 09:00:00', 'pendente', 'pronto',    3),
(12, 1, '2026-11-15 10:00:00', 'pendente', 'pronto',    6),
(13, 1, '2026-11-19 09:30:00', 'pendente', 'pronto',    3),
(20, 1, '2026-11-11 10:00:00', 'pendente', 'pronto',    6),
(17, 1, '2026-09-21 10:00:00', 'pendente', 'pronto',    3),
(17, 2, '2026-10-11 08:00:00', 'pronto',   'cancelado', 4),
(18, 1, '2026-10-02 11:00:00', 'pendente', 'pronto',    6),
(18, 2, '2026-10-22 08:00:00', 'pronto',   'cancelado', 4),
(19, 1, '2026-11-06 09:00:00', 'pendente', 'cancelado', 4);

-- ---------------------------------------------------------------------
-- UPDATE (com WHERE)
-- 1) O estoquista separou o pedido 14: pendente -> pronto (e registra no histórico)
-- 2) Reajuste de preço de um produto
-- ---------------------------------------------------------------------
UPDATE pedido
   SET status = 'pronto'
 WHERE id_pedido = 14;

INSERT INTO historico_pedido (id_pedido, seq, data_hora, status_anterior, status_novo, id_funcionario)
VALUES (14, 1, '2026-11-20 10:00:00', 'pendente', 'pronto', 3);

UPDATE produto
   SET preco = 94.90
 WHERE id_produto = 3;

-- ---------------------------------------------------------------------
-- DELETE (com WHERE)
-- Remove autorizações vencidas que nunca foram usadas em uma retirada
-- ---------------------------------------------------------------------
DELETE FROM pessoa_autorizada
 WHERE validade_autorizacao < '2026-10-01'
   AND NOT EXISTS (SELECT 1
                     FROM retirada r
                    WHERE r.cpf_cliente_autorizante = pessoa_autorizada.cpf_cliente
                      AND r.cpf_autorizado          = pessoa_autorizada.cpf);

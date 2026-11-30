PRAGMA foreign_keys = ON;

-- V1: valor total de cada pedido (atributo derivado "valor_total" do MER)
CREATE VIEW vw_valor_pedido AS
SELECT p.id_pedido,
       p.codigo_retirada,
       p.status,
       SUM(i.quantidade * i.preco_unitario) AS valor_total
  FROM pedido p
  JOIN item_pedido i ON i.id_pedido = p.id_pedido
 GROUP BY p.id_pedido, p.codigo_retirada, p.status;

-- V2: fila de retirada da loja (pedidos pendentes ou prontos, com contato do cliente)
CREATE VIEW vw_pedidos_aguardando_retirada AS
SELECT p.id_pedido,
       p.codigo_retirada,
       p.status,
       p.data_pagamento,
       c.nome AS cliente,
       c.email
  FROM pedido p
  JOIN cliente c ON c.cpf = p.cpf_cliente
 WHERE p.status IN ('pendente', 'pronto');

-- V3: retiradas realizadas, com cliente, funcionário e tempo de espera em dias
--     (atributo derivado "tempo_ate_retirada" do MER)
CREATE VIEW vw_retiradas_detalhadas AS
SELECT r.id_retirada,
       p.codigo_retirada,
       c.nome AS cliente,
       f.nome AS funcionario,
       r.tipo_retirante,
       r.data_hora AS data_retirada,
       ROUND(julianday(r.data_hora) - julianday(p.data_pedido), 1) AS dias_ate_retirada
  FROM retirada r
  JOIN pedido      p ON p.id_pedido = r.id_pedido
  JOIN cliente     c ON c.cpf = p.cpf_cliente
  JOIN funcionario f ON f.id_funcionario = r.id_funcionario;

-- Q1. Produtos com preço entre R$ 20 e R$ 150, do mais barato ao mais caro  [BETWEEN]
SELECT id_produto, nome, preco, quantidade_estoque
  FROM produto
 WHERE preco BETWEEN 20 AND 150
 ORDER BY preco;

-- Q2. Clientes que usam e-mail do Gmail, em ordem alfabética  [LIKE]
SELECT nome, email
  FROM cliente
 WHERE email LIKE '%@gmail.com'
 ORDER BY nome;

-- Q3. Pedidos pendentes ou prontos (ainda não retirados), do mais antigo ao mais novo  [IN]
SELECT id_pedido, codigo_retirada, status, data_pedido
  FROM pedido
 WHERE status IN ('pendente', 'pronto')
 ORDER BY data_pedido;

-- Q4. Valor total de cada pedido (soma de quantidade x preço unitário)
SELECT p.id_pedido,
       p.codigo_retirada,
       SUM(i.quantidade * i.preco_unitario) AS valor_total
  FROM pedido p
  JOIN item_pedido i ON i.id_pedido = p.id_pedido
 GROUP BY p.id_pedido, p.codigo_retirada
 ORDER BY valor_total DESC;

-- Q5. Faturamento por forma de pagamento (somente pedidos pagos e não cancelados)
SELECT p.forma_pagamento,
       COUNT(DISTINCT p.id_pedido)               AS qtd_pedidos,
       SUM(i.quantidade * i.preco_unitario)      AS faturamento
  FROM pedido p
  JOIN item_pedido i ON i.id_pedido = p.id_pedido
 WHERE p.data_pagamento IS NOT NULL
   AND p.status <> 'cancelado'
 GROUP BY p.forma_pagamento
 ORDER BY faturamento DESC;

-- Q6. Os 5 produtos mais vendidos (em unidades), excluindo pedidos cancelados
SELECT pr.nome,
       SUM(i.quantidade) AS unidades_vendidas
  FROM item_pedido i
  JOIN produto pr ON pr.id_produto = i.id_produto
  JOIN pedido  p  ON p.id_pedido   = i.id_pedido
 WHERE p.status <> 'cancelado'
 GROUP BY pr.id_produto, pr.nome
 ORDER BY unidades_vendidas DESC
 LIMIT 5;

-- Q7. Funcionários responsáveis por mais de 2 retiradas  [HAVING]
SELECT f.nome,
       COUNT(*) AS total_retiradas
  FROM retirada r
  JOIN funcionario f ON f.id_funcionario = r.id_funcionario
 GROUP BY f.id_funcionario, f.nome
HAVING COUNT(*) > 2
 ORDER BY total_retiradas DESC;

-- Q8. Tempo médio (em dias) entre o pedido e a retirada
SELECT ROUND(AVG(julianday(r.data_hora) - julianday(p.data_pedido)), 2) AS media_dias_ate_retirada
  FROM retirada r
  JOIN pedido p ON p.id_pedido = r.id_pedido;

-- Q9. Pedidos retirados, com cliente e funcionário responsável  [INNER JOIN, 4 tabelas]
SELECT p.codigo_retirada,
       c.nome AS cliente,
       f.nome AS funcionario,
       r.data_hora AS data_retirada
  FROM retirada r
  JOIN pedido      p ON p.id_pedido = r.id_pedido
  JOIN cliente     c ON c.cpf = p.cpf_cliente
  JOIN funcionario f ON f.id_funcionario = r.id_funcionario
 ORDER BY r.data_hora;

-- Q10. Quantidade de pedidos por cliente, incluindo quem nunca comprou  [LEFT JOIN]
SELECT c.nome,
       COUNT(p.id_pedido) AS qtd_pedidos
  FROM cliente c
  LEFT JOIN pedido p ON p.cpf_cliente = c.cpf
 GROUP BY c.cpf, c.nome
 ORDER BY qtd_pedidos DESC, c.nome;

-- Q11. Pedidos que ainda não têm retirada registrada (com nome do cliente)  [LEFT JOIN + IS NULL]
SELECT p.codigo_retirada, p.status, c.nome AS cliente
  FROM pedido p
  JOIN cliente c ON c.cpf = p.cpf_cliente
  LEFT JOIN retirada r ON r.id_pedido = p.id_pedido
 WHERE r.id_retirada IS NULL
 ORDER BY p.id_pedido;

-- Q12. Itens de cada pedido com cliente, produto e categoria  [5 tabelas]
SELECT p.codigo_retirada,
       c.nome   AS cliente,
       pr.nome  AS produto,
       cat.nome AS categoria,
       i.quantidade,
       i.quantidade * i.preco_unitario AS valor_item
  FROM item_pedido i
  JOIN pedido    p   ON p.id_pedido = i.id_pedido
  JOIN cliente   c   ON c.cpf = p.cpf_cliente
  JOIN produto   pr  ON pr.id_produto = i.id_produto
  JOIN categoria cat ON cat.id_categoria = pr.id_categoria
 ORDER BY p.id_pedido, pr.nome;

-- Q13. Retiradas feitas por pessoas autorizadas (quem retirou x dono do pedido)
SELECT p.codigo_retirada,
       c.nome  AS cliente,
       pa.nome AS pessoa_autorizada,
       r.data_hora
  FROM retirada r
  JOIN pedido            p  ON p.id_pedido = r.id_pedido
  JOIN cliente           c  ON c.cpf = p.cpf_cliente
  JOIN pessoa_autorizada pa ON pa.cpf_cliente = r.cpf_cliente_autorizante
                           AND pa.cpf         = r.cpf_autorizado
 WHERE r.tipo_retirante = 'autorizado';

-- Q14. Histórico de mudanças de status do pedido TR-0001, com o funcionário de cada mudança
SELECT p.codigo_retirada,
       h.seq,
       h.data_hora,
       h.status_anterior,
       h.status_novo,
       f.nome AS funcionario
  FROM historico_pedido h
  JOIN pedido      p ON p.id_pedido = h.id_pedido
  JOIN funcionario f ON f.id_funcionario = h.id_funcionario
 WHERE p.codigo_retirada = 'TR-0001'
 ORDER BY h.seq;

-- Q15. Clientes que nunca fizeram pedido  [NOT EXISTS]
SELECT c.nome, c.email
  FROM cliente c
 WHERE NOT EXISTS (SELECT 1 FROM pedido p WHERE p.cpf_cliente = c.cpf);

-- Q16. Produtos com preço acima da média  [subconsulta escalar]
SELECT nome, preco
  FROM produto
 WHERE preco > (SELECT AVG(preco) FROM produto)
 ORDER BY preco DESC;

-- Q17. Pedidos que contêm alguma impressora 3D  [IN]
SELECT DISTINCT p.codigo_retirada, p.status
  FROM pedido p
 WHERE p.id_pedido IN (SELECT i.id_pedido
                         FROM item_pedido i
                         JOIN produto   pr  ON pr.id_produto = i.id_produto
                         JOIN categoria cat ON cat.id_categoria = pr.id_categoria
                        WHERE cat.nome = 'Impressoras 3D')
 ORDER BY p.codigo_retirada;

-- Q18. Pedidos pagos há mais de 5 dias e ainda não retirados  [funções de data]
SELECT p.codigo_retirada,
       c.nome AS cliente,
       p.status,
       CAST(julianday('now') - julianday(p.data_pagamento) AS INTEGER) AS dias_desde_pagamento
  FROM pedido p
  JOIN cliente c ON c.cpf = p.cpf_cliente
 WHERE p.status IN ('pendente', 'pronto')
   AND p.data_pagamento IS NOT NULL
   AND julianday('now') - julianday(p.data_pagamento) > 5
 ORDER BY dias_desde_pagamento DESC;

-- Q19. Classificação do estoque de cada produto  [CASE WHEN + função de texto UPPER]
SELECT UPPER(nome) AS produto,
       quantidade_estoque,
       CASE
           WHEN quantidade_estoque < 10 THEN 'Estoque baixo'
           WHEN quantidade_estoque < 30 THEN 'Estoque médio'
           ELSE 'Estoque alto'
       END AS situacao_estoque
  FROM produto
 ORDER BY quantidade_estoque;

-- Q20. Todas as pessoas habilitadas a retirar pedidos (clientes e autorizados)  [UNION]
SELECT nome, 'Cliente' AS tipo FROM cliente
UNION
SELECT nome, 'Pessoa autorizada' AS tipo FROM pessoa_autorizada
 ORDER BY nome;

-- Q21. Produtos mais vendidos em conjunto (pares no mesmo pedido)  [auto-junção]
SELECT p1.nome AS produto_a,
       p2.nome AS produto_b,
       COUNT(*) AS vezes_juntos
  FROM item_pedido a
  JOIN item_pedido b  ON b.id_pedido = a.id_pedido AND a.id_produto < b.id_produto
  JOIN produto p1     ON p1.id_produto = a.id_produto
  JOIN produto p2     ON p2.id_produto = b.id_produto
 GROUP BY a.id_produto, b.id_produto, p1.nome, p2.nome
HAVING COUNT(*) >= 2
 ORDER BY vezes_juntos DESC, produto_a;

-- Q22. Pedidos cancelados, com motivo e cliente
SELECT p.codigo_retirada, c.nome AS cliente, p.motivo_cancelamento
  FROM pedido p
  JOIN cliente c ON c.cpf = p.cpf_cliente
 WHERE p.status = 'cancelado'
 ORDER BY p.id_pedido;

-- Q23. Contato dos clientes com pedido pronto e data limite de retirada (pagamento + 20 dias)
--      [GROUP_CONCAT e função de data]
SELECT c.nome,
       GROUP_CONCAT(t.telefone, ' / ') AS telefones,
       p.codigo_retirada,
       date(p.data_pagamento, '+20 days') AS prazo_final_retirada
  FROM pedido p
  JOIN cliente c ON c.cpf = p.cpf_cliente
  JOIN cliente_telefone t ON t.cpf = c.cpf
 WHERE p.status = 'pronto'
 GROUP BY p.id_pedido, c.nome, p.codigo_retirada, p.data_pagamento
 ORDER BY prazo_final_retirada;

-- Q24. Uso das views
SELECT * FROM vw_valor_pedido ORDER BY valor_total DESC;
SELECT * FROM vw_pedidos_aguardando_retirada ORDER BY data_pagamento;
SELECT * FROM vw_retiradas_detalhadas ORDER BY data_retirada;

-- AR1. Pedidos prontos para retirada
--      σ status = 'pronto' (pedido)
SELECT * FROM pedido WHERE status = 'pronto';

-- AR2. Nome e e-mail de todos os clientes
--      π nome, email (cliente)
SELECT nome, email FROM cliente;

-- AR3. Nome do cliente e código de retirada dos pedidos pendentes
--      π cliente.nome, pedido.codigo_retirada ( σ status = 'pendente' ( cliente ⨝ cliente.cpf = pedido.cpf_cliente pedido ) )
SELECT c.nome, p.codigo_retirada
  FROM cliente c
  JOIN pedido p ON c.cpf = p.cpf_cliente
 WHERE p.status = 'pendente';

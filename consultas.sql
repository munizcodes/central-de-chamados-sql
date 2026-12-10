-- =============================================================
-- Consultas e relatórios da Central de Chamados
-- =============================================================

-- 1) Fila de atendimento: chamados não fechados, do mais urgente ao menos urgente
SELECT * FROM vw_chamados_abertos;

-- 2) Chamados sem técnico (precisam ser atribuídos)
SELECT id, titulo, prioridade, aberto_em
FROM chamados
WHERE tecnico_id IS NULL
  AND status <> 'Fechado'
ORDER BY aberto_em;

-- 3) Quantidade de chamados por status
SELECT status, COUNT(*) AS total
FROM chamados
GROUP BY status;

-- 4) Quais setores mais abrem chamados
SELECT s.nome AS setor, COUNT(c.id) AS total_chamados
FROM setores s
LEFT JOIN usuarios u ON u.setor_id = s.id
LEFT JOIN chamados c ON c.usuario_id = u.id
GROUP BY s.nome
ORDER BY total_chamados DESC;

-- 5) Produtividade dos técnicos: chamados fechados e tempo médio de solução (horas)
SELECT t.nome,
       t.nivel,
       COUNT(c.id) AS fechados,
       ROUND(AVG((julianday(c.fechado_em) - julianday(c.aberto_em)) * 24), 1) AS horas_em_media
FROM tecnicos t
LEFT JOIN chamados c ON c.tecnico_id = t.id AND c.status = 'Fechado'
GROUP BY t.id
ORDER BY fechados DESC;

-- 6) Tempo médio de solução por categoria
SELECT * FROM vw_tempo_medio_por_categoria;

-- 7) Chamados resolvidos em até 1 hora (atendimento rápido)
SELECT id, titulo,
       ROUND((julianday(fechado_em) - julianday(aberto_em)) * 24 * 60) AS minutos
FROM chamados
WHERE status = 'Fechado'
  AND (julianday(fechado_em) - julianday(aberto_em)) * 24 <= 1
ORDER BY minutos;

-- 8) Usuários que abriram mais chamados do que a média (subconsulta)
SELECT u.nome, COUNT(c.id) AS total
FROM usuarios u
JOIN chamados c ON c.usuario_id = u.id
GROUP BY u.id
HAVING COUNT(c.id) > (
    SELECT AVG(qtd) FROM (
        SELECT COUNT(*) AS qtd FROM chamados GROUP BY usuario_id
    )
)
ORDER BY total DESC;

-- 9) Chamados abertos há mais de 24 horas (atrasados), comparando com a data de referência
--    Troque '2026-12-10 12:00' por datetime('now', 'localtime') para usar a hora atual
SELECT id, titulo, prioridade, aberto_em,
       ROUND((julianday('2026-12-10 12:00') - julianday(aberto_em)) * 24) AS horas_aberto
FROM chamados
WHERE status <> 'Fechado'
  AND (julianday('2026-12-10 12:00') - julianday(aberto_em)) * 24 > 24
ORDER BY horas_aberto DESC;

-- 10) Chamados por mês e categoria (base para um gráfico no Power BI)
SELECT strftime('%Y-%m', aberto_em) AS mes,
       cat.nome AS categoria,
       COUNT(*) AS total
FROM chamados c
JOIN categorias cat ON cat.id = c.categoria_id
GROUP BY mes, cat.nome
ORDER BY mes, total DESC;

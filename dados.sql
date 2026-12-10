-- =============================================================
-- Dados de exemplo (fictícios) para testar as consultas
-- =============================================================

INSERT INTO setores (nome) VALUES
    ('Administração'),
    ('Educação'),
    ('Saúde'),
    ('Financeiro'),
    ('Obras');

INSERT INTO usuarios (nome, email, setor_id) VALUES
    ('Ana Souza',       'ana.souza@exemplo.com',       1),
    ('Bruno Lima',      'bruno.lima@exemplo.com',      1),
    ('Carla Mendes',    'carla.mendes@exemplo.com',    2),
    ('Diego Rocha',     'diego.rocha@exemplo.com',     2),
    ('Elisa Martins',   'elisa.martins@exemplo.com',   3),
    ('Fábio Teixeira',  'fabio.teixeira@exemplo.com',  3),
    ('Gabriela Alves',  'gabriela.alves@exemplo.com',  4),
    ('Henrique Dias',   'henrique.dias@exemplo.com',   4),
    ('Isabela Castro',  'isabela.castro@exemplo.com',  5),
    ('João Pereira',    'joao.pereira@exemplo.com',    5);

INSERT INTO tecnicos (nome, nivel) VALUES
    ('Marcos Silva',  'N1'),
    ('Paula Ribeiro', 'N1'),
    ('Rafael Costa',  'N2');

INSERT INTO categorias (nome) VALUES
    ('Hardware'),
    ('Rede'),
    ('Software'),
    ('Impressora'),
    ('Conta e acesso'),
    ('E-mail');

-- Chamados já fechados
INSERT INTO chamados (usuario_id, tecnico_id, categoria_id, titulo, prioridade, status, aberto_em, fechado_em, solucao) VALUES
    (1, 1, 5, 'Esqueci a senha do computador',          'Alta',    'Fechado', '2026-11-03 08:10', '2026-11-03 08:35', 'Senha redefinida no Active Directory'),
    (3, 2, 4, 'Impressora não imprime',                 'Média',   'Fechado', '2026-11-03 09:00', '2026-11-03 11:20', 'Fila de impressão travada, serviço reiniciado'),
    (5, 3, 2, 'Sem internet no posto de saúde',         'Crítica', 'Fechado', '2026-11-04 07:45', '2026-11-04 10:15', 'Cabo do switch rompido, substituído'),
    (7, 1, 3, 'Excel fechando sozinho',                 'Média',   'Fechado', '2026-11-05 13:30', '2026-11-06 09:00', 'Office reparado'),
    (2, 2, 6, 'Não recebo e-mails externos',            'Alta',    'Fechado', '2026-11-06 10:00', '2026-11-06 15:40', 'Regra de spam ajustada'),
    (9, 3, 1, 'Computador não liga',                    'Alta',    'Fechado', '2026-11-07 08:20', '2026-11-08 16:00', 'Fonte substituída'),
    (4, 1, 5, 'Acesso à pasta compartilhada da escola', 'Baixa',   'Fechado', '2026-11-10 14:00', '2026-11-11 08:30', 'Usuário incluído no grupo correto'),
    (6, 2, 4, 'Toner acabou',                           'Baixa',   'Fechado', '2026-11-11 09:15', '2026-11-11 10:00', 'Toner trocado'),
    (8, 3, 2, 'Wi-Fi caindo no financeiro',             'Alta',    'Fechado', '2026-11-12 11:00', '2026-11-13 17:30', 'Canal do access point alterado'),
    (10, 1, 3, 'Instalar leitor de PDF',                'Baixa',   'Fechado', '2026-11-13 15:00', '2026-11-13 15:30', 'Programa instalado'),
    (1, 2, 1, 'Mouse com defeito',                      'Baixa',   'Fechado', '2026-11-17 08:00', '2026-11-17 08:40', 'Mouse trocado'),
    (5, 1, 5, 'Novo funcionário precisa de acesso',     'Média',   'Fechado', '2026-11-18 10:30', '2026-11-18 16:10', 'Conta criada e e-mail configurado'),
    (3, 3, 2, 'Rede lenta no laboratório',              'Média',   'Fechado', '2026-11-19 13:00', '2026-11-21 11:00', 'Loop de rede removido'),
    (7, 2, 6, 'Caixa de e-mail cheia',                  'Média',   'Fechado', '2026-11-24 09:40', '2026-11-24 10:30', 'Arquivamento configurado'),
    (9, 1, 4, 'Scanner não aparece no computador',      'Média',   'Fechado', '2026-11-25 14:20', '2026-11-26 09:10', 'Driver reinstalado');

-- Chamados ainda em aberto ou em andamento
INSERT INTO chamados (usuario_id, tecnico_id, categoria_id, titulo, prioridade, status, aberto_em) VALUES
    (2,  NULL, 1, 'Monitor piscando',                     'Média',   'Aberto',       '2026-12-08 08:30'),
    (4,  1,    3, 'Sistema da escola não abre',           'Alta',    'Em andamento', '2026-12-08 10:00'),
    (6,  NULL, 2, 'Ponto de rede sem sinal na recepção',  'Alta',    'Aberto',       '2026-12-09 07:50'),
    (8,  3,    5, 'Bloqueio de conta após troca de senha','Crítica', 'Em andamento', '2026-12-09 09:15'),
    (10, NULL, 4, 'Impressora imprimindo manchada',       'Baixa',   'Aberto',       '2026-12-09 13:40'),
    (1,  2,    6, 'Assinatura de e-mail desconfigurada',  'Baixa',   'Em andamento', '2026-12-10 08:05'),
    (5,  NULL, 1, 'Teclado com teclas falhando',          'Baixa',   'Aberto',       '2026-12-10 09:20');

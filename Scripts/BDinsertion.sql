-- BD HopeLink - Inserçao de dados de exemplo.

-- Inserçao de categorias
INSERT INTO categorias (nome, descricao) VALUES
('Reflorestamento', 'Projetos de plantio de árvores e recuperação ambiental'),
('Arrecadação de Roupas', 'Campanhas de coleta de vestuário'),
('Distribuição de Alimentos', 'Entrega de cestas básicas e alimentos'),
('Limpeza Pública', 'Mutirões de limpeza em áreas comuns'),
('Educação Comunitária', 'Projetos educativos para a comunidade');

-- Inserçao de status dos projetos 
INSERT INTO status_projeto (nome, descricao) VALUES
('Planejamento', 'Projeto em fase de planejamento'),
('Ativo', 'Projeto ativo e recebendo participações'),
('Concluído', 'Projeto finalizado com sucesso'),
('Pausado', 'Projeto temporariamente pausado'),
('Cancelado', 'Projeto cancelado');

-- Inserçao de usuarios
INSERT INTO usuarios (tipo, nome, email, senha, telefone, cidade) VALUES
('gestor', 'Ana Silva', 'ana.silva@hopelink.org', 'hash123', '(11) 9999-8888', 'São Paulo'),
('gestor', 'Carlos Santos', 'carlos.santos@hopelink.org', 'hash456', '(11) 9777-6666', 'Rio de Janeiro'),
('voluntario', 'Mariana Oliveira', 'mariana.oliveira@email.com', 'hash789', '(11) 9555-4444', 'São Paulo'),
('voluntario', 'João Pereira', 'joao.pereira@email.com', 'hash012', '(11) 9333-2222', 'Belo Horizonte'),
('voluntario', 'Fernanda Costa', 'fernanda.costa@email.com', 'hash345', '(11) 9111-0000', 'Rio de Janeiro'),
('doador', 'Empresa Verde Ltda', 'contato@empresaverde.com', 'hash678', '(11) 9888-7777', 'São Paulo'),
('doador', 'Supermercado Bom Preço', 'sac@bompreco.com', 'hash901', '(11) 9666-5555', 'Belo Horizonte'),
('doador', 'Maria dos Santos', 'maria.santos@email.com', 'hash234', '(11) 9444-3333', 'Rio de Janeiro');

-- Inserçao de projetos
INSERT INTO projetos (id_criador, id_categoria, id_status, titulo, descricao, meta_quantidade, meta_unidade, localizacao, data_inicio, data_fim) VALUES
(1, 1, 2, 'Reflorestamento Parque Ibirapuera', 'Plantio de 1000 árvores nativas para recuperação de área degradada', 1000, 'árvores', 'Parque Ibirapuera - São Paulo', '2024-03-01', '2024-06-30'),
(1, 2, 2, 'Inverno Solidário 2024', 'Campanha de arrecadação de agasalhos para comunidades carentes', 5000, 'peças', 'Vários pontos de coleta - São Paulo', '2024-04-01', '2024-05-31'),
(2, 3, 2, 'Alimentando Esperança', 'Distribuição mensal de cestas básicas para famílias em situação de vulnerabilidade', 800, 'cestas', 'Comunidade Vila Esperança - Rio de Janeiro', '2024-03-15', '2024-12-15'),
(2, 4, 2, 'Limpeza da Praia de Copacabana', 'Mutirão de limpeza para remoção de resíduos da praia', 200, 'sacos de lixo', 'Praia de Copacabana - Rio de Janeiro', '2024-04-10', '2024-04-10'),
(1, 5, 1, 'Educação Digital para Idosos', 'Oficinas de inclusão digital para a terceira idade', 100, 'participantes', 'Centro Comunitário Centro - São Paulo', '2024-05-01', '2024-08-31');

-- Inserçao de atividades
INSERT INTO atividades (id_projeto, titulo, descricao, data_atividade, local, vagas) VALUES
(1, 'Plantio das Primeiras Mudas', 'Primeira etapa do plantio com 300 mudas de espécies nativas', '2024-03-15', 'Setor A - Parque Ibirapuera', 50),
(1, 'Preparação do Solo', 'Preparação da área e abertura de covas para o plantio', '2024-03-08', 'Setor A - Parque Ibirapuera', 30),
(2, 'Triagem e Organização', 'Classificação e organização das roupas arrecadadas', '2024-04-20', 'Centro de Distribuição Central', 25),
(3, 'Montagem das Cestas', 'Preparação e montagem das cestas básicas para distribuição', '2024-03-25', 'Galpão Comunitário', 20),
(4, 'Mutirão de Limpeza', 'Coleta de resíduos na orla da praia', '2024-04-10', 'Posto 5 - Praia de Copacabana', 100);

-- Inserçao de voluntarios nos projetos
INSERT INTO voluntarios_projetos (id_voluntario, id_projeto, horas_trabalhadas, status) VALUES
(3, 1, 12, 'concluiu'),
(4, 1, 8, 'participando'),
(5, 1, 6, 'concluiu'),
(3, 2, 0, 'inscrito'),
(4, 3, 10, 'concluiu'),
(5, 4, 5, 'participando'),
(3, 4, 4, 'inscrito');

-- Inserçao de doaçoes
INSERT INTO doacoes (id_doador, id_projeto, tipo_doacao, quantidade, unidade, descricao, anonima) VALUES
(6, 1, 'dinheiro', 5000, 'R$', 'Doação para compra de mudas e ferramentas', FALSE),
(7, 2, 'roupas', 200, 'peças', 'Roupas novas da coleção inverno', FALSE),
(8, 1, 'dinheiro', 1000, 'R$', 'Apoio ao reflorestamento', FALSE),
(6, 3, 'alimentos', 50, 'kg', 'Arroz e feijão para cestas básicas', FALSE),
(7, 4, 'outros', 100, 'unidades', 'Luvas e sacos de lixo para mutirão', FALSE),
(8, 2, 'roupas', 150, 'peças', 'Roupas em bom estado', TRUE);
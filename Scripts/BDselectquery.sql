-- BD HopeLink - Consultas com JOIN, WHERE, ORDER BY, GROUP BY, etc.

-- CONSULTA 1: Projetos com numero de voluntarios e total de doaçoes
SELECT 
    p.titulo AS 'Projeto',
    c.nome AS 'Categoria',
    s.nome AS 'Status',
    u.nome AS 'Gestor',
    COUNT(DISTINCT vp.id_voluntario) AS 'Voluntários',
    COUNT(DISTINCT d.id) AS 'Total Doações',
    SUM(d.quantidade) AS 'Quantidade Doada'
FROM projetos p
JOIN categorias c ON p.id_categoria = c.id
JOIN status_projeto s ON p.id_status = s.id
JOIN usuarios u ON p.id_criador = u.id
LEFT JOIN voluntarios_projetos vp ON p.id = vp.id_projeto
LEFT JOIN doacoes d ON p.id = d.id_projeto
WHERE p.id_status = 2  -- projetos ativos
GROUP BY p.id
ORDER BY COUNT(DISTINCT vp.id_voluntario) DESC;

-- CONSULTA 2: Voluntarios ativos (mais horas trabalhadas)
SELECT 
    u.nome AS 'Voluntário',
    u.cidade AS 'Cidade',
    COUNT(DISTINCT vp.id_projeto) AS 'Projetos Participados',
    SUM(vp.horas_trabalhadas) AS 'Total Horas',
    AVG(vp.horas_trabalhadas) AS 'Média Horas/Projeto'
FROM usuarios u
JOIN voluntarios_projetos vp ON u.id = vp.id_voluntario
WHERE u.tipo = 'voluntario'
GROUP BY u.id
HAVING SUM(vp.horas_trabalhadas) > 0
ORDER BY SUM(vp.horas_trabalhadas) DESC
LIMIT 10;

-- CONSULTA 3: Total de doaçoes por tipo e projeto
SELECT 
    p.titulo AS 'Projeto',
    d.tipo_doacao AS 'Tipo Doação',
    SUM(d.quantidade) AS 'Quantidade Total',
    d.unidade AS 'Unidade',
    COUNT(d.id) AS 'Número de Doações'
FROM projetos p
JOIN doacoes d ON p.id = d.id_projeto
GROUP BY p.id, d.tipo_doacao
ORDER BY p.titulo, SUM(d.quantidade) DESC;

-- CONSULTA 4: Relatorio de atividades agendadas
SELECT 
    p.titulo AS 'Projeto',
    a.titulo AS 'Atividade',
    a.data_atividade AS 'Data',
    a.local AS 'Local',
    a.vagas AS 'Vagas Totais',
    (a.vagas - COUNT(vp.id)) AS 'Vagas Restantes',
    COUNT(vp.id) AS 'Voluntários Inscritos'
FROM atividades a
JOIN projetos p ON a.id_projeto = p.id
LEFT JOIN voluntarios_projetos vp ON a.id_projeto = vp.id_projeto AND vp.status != 'concluiu'
WHERE a.data_atividade >= CURDATE()
GROUP BY a.id
ORDER BY a.data_atividade ASC;

-- CONSULTA 5: Analise de desempenho
SELECT 
    c.nome AS 'Categoria',
    COUNT(p.id) AS 'Total Projetos',
    SUM(CASE WHEN p.id_status = 3 THEN 1 ELSE 0 END) AS 'Projetos Concluídos',
    ROUND((SUM(CASE WHEN p.id_status = 3 THEN 1 ELSE 0 END) / COUNT(p.id)) * 100, 2) AS 'Taxa Sucesso (%)',
    AVG(TIMESTAMPDIFF(DAY, p.data_inicio, p.data_fim)) AS 'Duração Média (dias)'
FROM categorias c
LEFT JOIN projetos p ON c.id = p.id_categoria
GROUP BY c.id
HAVING COUNT(p.id) > 0
ORDER BY 'Taxa Sucesso (%)' DESC;
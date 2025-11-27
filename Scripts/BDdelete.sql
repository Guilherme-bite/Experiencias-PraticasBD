-- BD HopeLink - Comandos para excluir de dados com condiçoes de segurança.

-- DELETE 1: Remoçao de voluntarios inativos
DELETE FROM voluntarios_projetos 
WHERE id_voluntario IN (
    SELECT user_id FROM (
        SELECT u.id as user_id
        FROM usuarios u
        LEFT JOIN voluntarios_projetos vp ON u.id = vp.id_voluntario
        WHERE u.tipo = 'voluntario'
        AND u.ativo = TRUE
        GROUP BY u.id
        HAVING MAX(COALESCE(vp.data_inscricao, u.data_cadastro)) < DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    ) as voluntarios_inativos
);

-- DELETE 2: Excluir projetos cancelados
DELETE FROM projetos 
WHERE id_status = 5
AND data_criacao < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
AND id NOT IN (
    SELECT DISTINCT id_projeto FROM doacoes
    UNION
    SELECT DISTINCT id_projeto FROM voluntarios_projetos
    WHERE horas_trabalhadas > 0
);

-- DELETE 3: Limpar atividades de projetos cancelados
DELETE a FROM atividades a
JOIN projetos p ON a.id_projeto = p.id
WHERE p.id_status = 5
AND a.data_atividade < CURDATE();

SET SQL_SAFE_UPDATES = 1;
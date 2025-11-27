-- BD HopeLink - Comandos para atualizaçao de dados com condiçoes.

-- UPDATE 1: Atualizar status de projetos concluídos
UPDATE projetos 
SET id_status = 3 
WHERE data_fim < CURDATE() 
AND id_status = 2;

-- UPDATE 2: Meta de projetos bem-sucedidos
UPDATE projetos p
SET p.meta_quantidade = ROUND(p.meta_quantidade * 1.2, 2)
WHERE p.id IN (
    SELECT projeto_id FROM (
        SELECT 
            p.id as projeto_id,
            (COALESCE(SUM(d.quantidade), 0) / p.meta_quantidade) as percentual_atingido
        FROM projetos p
        LEFT JOIN doacoes d ON p.id = d.id_projeto
        WHERE p.id_status = 2
        GROUP BY p.id
        HAVING percentual_atingido >= 0.8
    ) as projetos_bem_sucedidos
);

-- UPDATE 3: Correçao das cidades de usuarios
UPDATE usuarios 
SET cidade = 'São Paulo' 
WHERE telefone LIKE '(11)%' 
AND cidade NOT LIKE '%São Paulo%';

-- UPDATE 4: Atualizaçao de horas trabalhadas
UPDATE voluntarios_projetos vp
JOIN (
    SELECT 
        vp.id_voluntario,
        vp.id_projeto,
        COUNT(a.id) * 4 as horas_estimadas
    FROM voluntarios_projetos vp
    JOIN atividades a ON vp.id_projeto = a.id_projeto
    WHERE vp.status = 'concluiu'
    GROUP BY vp.id_voluntario, vp.id_projeto
) as calculo ON vp.id_voluntario = calculo.id_voluntario AND vp.id_projeto = calculo.id_projeto
SET vp.horas_trabalhadas = calculo.horas_estimadas
WHERE vp.horas_trabalhadas = 0;

SET SQL_SAFE_UPDATES = 1;
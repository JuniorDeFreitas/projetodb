
USE db_streaming;
GO

-- 1. CONSULTA BÁSICA E FILTRAGEM
-- Listar todos os filmes lançados a partir do ano 2000, ordenados do mais recente para o mais antigo.
SELECT 
    id_filme, 
    titulo, 
    ano_lancamento, 
    duracao_minutos 
FROM Filme
WHERE ano_lancamento >= 2000
ORDER BY ano_lancamento DESC;
GO

-- 2. JUNÇÃO DE TABELAS (INNER JOIN) - USUÁRIOS E PLANOS
-- Exibir o nome do usuário, seu e-mail, o nome do plano contratado e o valor pago.
SELECT 
    U.nome AS Nome_Usuario,
    U.email AS Email,
    P.nome_plano AS Plano,
    P.limite_telas AS Limite_Telas,
    P.preco AS Valor_Mensalidade
FROM Usuario U
INNER JOIN Plano P ON U.id_usuario = P.id_usuario;
GO

-- 3. JUNÇÃO MÚLTIPLA (MANY-TO-MANY) - FILMES E SUAS CATEGORIAS
-- Listar todos os filmes juntamente com o nome das categorias às quais pertencem.
SELECT 
    F.titulo AS Filme,
    F.ano_lancamento AS Ano,
    C.nome_categoria AS Categoria
FROM Filme F
INNER JOIN Pertence PE ON F.id_filme = PE.id_filme
INNER JOIN Categoria C ON PE.id_categoria = C.id_categoria
ORDER BY F.titulo, C.nome_categoria;
GO

-- 4. AGRUPAMENTO E AGREGAÇÃO (GROUP BY + COUNT)
-- Contar a quantidade total de filmes cadastrados em cada categoria.
SELECT 
    C.nome_categoria AS Categoria,
    COUNT(PE.id_filme) AS Total_Filmes
FROM Categoria C
LEFT JOIN Pertence PE ON C.id_categoria = PE.id_categoria
GROUP BY C.nome_categoria
ORDER BY Total_Filmes DESC;
GO

-- 5. AGRUPAMENTO COM MÉTRICAS FINANCEIRAS
-- Calcular a receita total esperada por tipo de plano e o número de assinantes.
SELECT 
    nome_plano AS Tipo_Plano,
    COUNT(id_usuario) AS Total_Assinantes,
    SUM(preco) AS Receita_Total,
    AVG(preco) AS Preco_Medio
FROM Plano
GROUP BY nome_plano;
GO

-- 6. CONSULTA COM SUBCONSULTA (SUBQUERY)
-- Buscar filmes cuja duração seja maior do que a média de duração de todos os filmes.
SELECT 
    titulo, 
    duracao_minutos
FROM Filme
WHERE duracao_minutos > (SELECT AVG(duracao_minutos) FROM Filme);
GO

-- 7. CONCATENAÇÃO DE CATEGORIAS POR FILME (STRING_AGG)
-- Exibir cada filme em uma única linha com todas as suas categorias agrupadas por vírgula.
SELECT 
    F.titulo AS Filme,
    F.ano_lancamento AS Ano,
    STRING_AGG(C.nome_categoria, ', ') WITHIN GROUP (ORDER BY C.nome_categoria) AS Categorias
FROM Filme F
INNER JOIN Pertence PE ON F.id_filme = PE.id_filme
INNER JOIN Categoria C ON PE.id_categoria = C.id_categoria
GROUP BY F.id_filme, F.titulo, F.ano_lancamento;
GO
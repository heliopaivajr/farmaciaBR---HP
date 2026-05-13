{{ config(
    materialized='view'
) }}

WITH agg_farmaciasbr AS (
    SELECT *
    FROM {{ ref('agg_farmaciasbr') }}
),

categorizado AS (
    SELECT
        CASE 
            WHEN SUBSTRING(cidade, 1, 1) IN ('A', 'B', 'C', 'D', 'E', 'F') THEN 'Região A-F'
            WHEN SUBSTRING(cidade, 1, 1) IN ('G', 'H', 'I', 'J', 'K', 'L', 'M') THEN 'Região G-M'
            ELSE 'Região N-Z'
        END AS regiao,
        cidade,
        quantidade,
        preco_produto,
        id_venda
    FROM agg_farmaciasbr
)

SELECT
    regiao,
    COUNT(DISTINCT cidade) AS numero_cidades,
    SUM(quantidade) AS quantidade_total_vendida,
    ROUND(SUM(quantidade * preco_produto)::numeric, 2) AS receita_total,
    COUNT(DISTINCT id_venda) AS numero_transacoes,
    ROUND((SUM(quantidade * preco_produto) / COUNT(DISTINCT id_venda))::numeric, 2) AS ticket_medio,
    ROUND(AVG(preco_produto)::numeric, 2) AS preco_medio
FROM categorizado
GROUP BY regiao
ORDER BY receita_total DESC

{{ config(
    materialized='view'
) }}

WITH agg_farmaciasbr AS (
    SELECT *
    FROM {{ ref('agg_farmaciasbr') }}
)

SELECT
    nome_produto,
    SUM(quantidade) AS quantidade_total_vendida,
    ROUND(SUM(quantidade * preco_produto)::numeric, 2) AS receita_total,
    COUNT(DISTINCT id_venda) AS numero_transacoes,
    ROUND(AVG(preco_produto)::numeric, 2) AS preco_medio
FROM agg_farmaciasbr
GROUP BY nome_produto
ORDER BY receita_total DESC
LIMIT 15

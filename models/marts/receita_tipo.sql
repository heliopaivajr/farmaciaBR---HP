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
            WHEN cidade IN ('São Paulo', 'Rio de Janeiro', 'Brasília', 'Salvador', 'Fortaleza') THEN 'Capital/Grande Centro'
            WHEN LENGTH(cidade) > 15 THEN 'Município Médio'
            ELSE 'Município Pequeno'
        END AS tipo_unidade,
        cidade,
        quantidade,
        preco_produto,
        id_venda
    FROM agg_farmaciasbr
)

SELECT
    tipo_unidade,
    COUNT(DISTINCT cidade) AS numero_cidades,
    SUM(quantidade) AS quantidade_total_vendida,
    ROUND(SUM(quantidade * preco_produto)::numeric, 2) AS receita_total,
    COUNT(DISTINCT id_venda) AS numero_transacoes,
    ROUND((SUM(quantidade * preco_produto) / COUNT(DISTINCT id_venda))::numeric, 2) AS ticket_medio
FROM categorizado
GROUP BY tipo_unidade
ORDER BY receita_total DESC

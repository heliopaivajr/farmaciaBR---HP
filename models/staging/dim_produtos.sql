WITH source AS (
    SELECT *
    FROM {{ source('raw', 'produtos') }}
),
renamed AS (
    SELECT
        CAST(product_id AS INT) AS id_produto,
        name AS nome_produto,
        ROUND(CAST(price AS NUMERIC), 2) AS preco_produto,
        current_timestamp AS dt_processamento
    FROM source
)

SELECT *
FROM renamed
  
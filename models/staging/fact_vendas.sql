WITH source AS (
    SELECT *
    FROM {{ source('raw', 'vendas') }}
),
renamed AS (
    SELECT
        CAST(purchase_id AS INT) AS id_venda,
        CAST(customer_id AS INT) AS id_cliente,
        CAST(vendor_id AS INT) AS id_vendedor,
        CAST(unit_id AS INT) AS id_unidade,
        CAST(product_id AS INT) AS id_produto,
        CAST(date AS DATE) AS data_venda,
        CAST(quantity AS INT) AS quantidade,
        CAST(discount AS FLOAT) AS desconto,
        CAST(store_type AS VARCHAR) AS tipo_loja,
        current_timestamp AS dt_processamento,
        'CRM' AS fonte
    FROM source
)

SELECT *
FROM renamed

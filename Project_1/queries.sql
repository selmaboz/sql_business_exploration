USE magist;
SHOW Tables;

#1_total orders
SELECT COUNT(*) AS orders_count
FROM orders;

#2_orders delivered?
SELECT order_status, COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

#3_Is Magist growing?
SELECT 
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    COUNT(customer_id)
FROM orders
GROUP BY year, month
ORDER BY year, month;

#4_How many products exist?
SELECT 
    COUNT(DISTINCT product_id) AS products_count
FROM
    products;

#checking dublicates
SELECT product_id, COUNT(*) AS count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;     #no dublicates

#5_Categories with most products
SELECT 
    product_category_name,
    COUNT(*) AS total_products
FROM products
GROUP BY product_category_name
ORDER BY total_products DESC;

#6_How many products were actually sold?
SELECT COUNT(DISTINCT product_id) AS products_sold
FROM order_items;

#7_Price of cheapest and most expensive products
SELECT 
    MIN(price) AS cheapest_product,
    MAX(price) AS most_expensive_product
FROM order_items;

#8_Highest and lowest order payment values
SELECT 
    MIN(payment_value) AS lowest_payment,
    MAX(payment_value) AS highest_payment
FROM order_payments;


#2.1. In relation to the products

#What categories of tech products does Magist have?

SELECT
    product_category_name,
    COUNT(*) AS number_of_products
FROM products
WHERE product_category_name IN (
    'informatica_acessorios',
    'pc_gamer',
    'pcs',
    'telefonia',
    'telefonia_fixa',
    'consoles_games',
    'eletronicos',
    'eletrodomesticos',
    'eletrodomesticos_2',
    'eletroportateis',
    'portateis_casa_forno_e_cafe',
    'portateis_cozinha_e_preparadores_de_alimentos',
    'audio',
    'cine_foto',
    'dvds_blu_ray',
    'cds_dvds_musicais',
    'tablets_impressao_imagem',
    'sinalizacao_e_seguranca'
)
GROUP BY product_category_name
ORDER BY number_of_products DESC;

#2

SELECT COUNT(DISTINCT oi.product_id) AS tech_products_sold
FROM order_items oi
 LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE product_category_name IN (
    'informatica_acessorios',
    'pcs',
    'pc_gamer',
    'telefonia',
    'telefonia_fixa',
    'consoles_games',
    'eletronicos',
    'eletrodomesticos',
    'eletroportateis',
    'audio',
    'cine_foto',
    'dvds_blu_ray',
    'cds_dvds_musicais',
    'tablets_impressao_imagem',
    'sinalizacao_e_seguranca'
);

#3
SELECT
    ROUND(
        COUNT(DISTINCT CASE
            WHEN p.product_category_name IN (
	'informatica_acessorios',
    'pcs',
    'pc_gamer',
    'telefonia',
    'telefonia_fixa',
    'consoles_games',
    'eletronicos',
    'eletrodomesticos',
    'eletroportateis',
    'audio',
    'cine_foto',
    'dvds_blu_ray',
    'cds_dvds_musicais',
    'tablets_impressao_imagem',
    'sinalizacao_e_seguranca'
)
            THEN oi.product_id
        END
        ) * 100.0
        / COUNT(DISTINCT oi.product_id),
        2
    ) AS tech_product_percentage
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id;
    
    #average total
SELECT ROUND(AVG(price), 2) AS average_price
FROM order_items;

#5 expensive?

SELECT
    CASE
        WHEN oi.price < 100 THEN 'Cheap'
        WHEN oi.price BETWEEN 100 AND 500 THEN 'Mid-range'
        ELSE 'Expensive'
    END AS price_category,
    COUNT(*) AS products_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_category_name IN (
    'informatica_acessorios',
    'pcs',
    'pc_gamer',
    'telefonia',
    'telefonia_fixa',
    'consoles_games',
    'eletronicos',
    'eletrodomesticos',
    'eletroportateis',
    'audio',
    'cine_foto',
    'dvds_blu_ray',
    'cds_dvds_musicais',
    'tablets_impressao_imagem',
    'sinalizacao_e_seguranca'
)
GROUP BY price_category
ORDER BY products_sold DESC;
    
    
#START again

SELECT
    COUNT(*) AS total_tech_products_sold
FROM
    order_items AS oi
        INNER JOIN
    products AS p ON oi.product_id = p.product_id
        INNER JOIN
    product_category_name_translation AS pr ON p.product_category_name = pr.product_category_name
WHERE
p.product_category_name IN(
	'audio',
    'cine_foto',
    'pcs',
    'informatica_acessorios',
    'consoles_games',
    'eletronicos',
    'telefonia_fixa',
    'pc_gamer',
    'sinalizacao_e_seguranca',
    'tablets_impressao_imagem',
    'telefonia',
    'relogios_presentes'
);


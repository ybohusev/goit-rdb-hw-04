SELECT
    od.id AS order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,

    o.id AS order_id_from_orders,
    o.date,
    o.customer_id,
    o.employee_id,
    o.shipper_id,

    c.id AS customer_id_from_customers,
    c.name AS customer_name,
    c.contact AS customer_contact,
    c.city AS customer_city,
    c.country AS customer_country,

    p.id AS product_id_from_products,
    p.name AS product_name,
    p.unit,
    p.price,
    p.category_id,
    p.supplier_id,

    cat.id AS category_id_from_categories,
    cat.name AS category_name,

    e.employee_id AS employee_id_from_employees,
    e.first_name,
    e.last_name,

    sh.id AS shipper_id_from_shippers,
    sh.name AS shipper_name,

    sup.id AS supplier_id_from_suppliers,
    sup.name AS supplier_name,
    sup.city AS supplier_city,
    sup.country AS supplier_country

FROM order_details od
INNER JOIN orders o
    ON od.order_id = o.id
INNER JOIN customers c
    ON o.customer_id = c.id
INNER JOIN products p
    ON od.product_id = p.id
INNER JOIN categories cat
    ON p.category_id = cat.id
INNER JOIN employees e
    ON o.employee_id = e.employee_id
INNER JOIN shippers sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers sup
    ON p.supplier_id = sup.id;

--- 1. Seleccionar los clientes que viven en Estados Unidos
SELECT * from customers WHERE country = 'USA';

--- 2. Seleccionar los proveedores que viven en la ciudad de Berlin
SELECT * from suppliers where city = 'Berlin'

--- 3. Seleccionar los empleados con codigos 3, 5, y 8
SELECT * from employees where employee_id in (3,5,8);

--- 4. Seleccionar los productos que tengan stock (inventario) y cuyos proveedores sean 1, 3 y 5
SELECT * from products where units_in_stock > 0 and supplier_id in (1,3,5);

--- 5. Seleccionar productos con precio mayor o igual que 20 y menor o igual que 90
select * from products where unit_price >= 20 and unit_price <= 90;
select * from products where unit_price between 20 and 90;

--- 6. mostrar las ordenes de compra entre las fechas 01/01/1997 - 15/07/1997
set datestyle to european;
select * from orders where order_date between '01/01/1997' and '15/07/1997';

--- 7. Mostrar las órdenes de compra realizadas en el año 19997 que pertenecen a los empleados con códigos 1, 3, 4 y 8
set datestyle to european;
select * from orders where (order_date between '01/01/1997' and '31/12/1997') and (employee_id in (1,3,4,8));
select * from orders where (extract(year from order_date) = 1997) and (employee_id in (1,3,4,8));

--- 8. Mostrar todos los clientes que no tienen fax
select * from customers where fax isnull;

--- 9. Mostrar el nombre de producto, el precio, el inventario y el nombre de las categorías a las que pertenece un producto
select product_name, unit_price, units_in_stock, category_name from products INNER join categories on categories.category_id = products.category_id
select product_name, unit_price, units_in_stock, category_name from products Left join categories on categories.category_id = products.category_id

--- 10. Mostrar el nombre del producto, el precio unitario, el nombre del proveedor con su id particular
SELECT product_name, unit_price, company_name, s.supplier_id from products as p inner join suppliers as s on p.supplier_id = s.supplier_id

--- 11. Mostrar para un id de producto, en una orden especifica, cuánto fue el precio del producto, cuánto producto se compró y cuál fue el valor total de pago
select p.product_id,p.product_name,od.unit_price,od.quantity,((od.unit_price*od.quantity)*(1-discount)) as total_price from order_details as od inner join products as p on od.product_id = p.product_id

--- 12. Mostrar los 10 productos con mayor inventario
select * from products order by units_in_stock desc limit(10);

--- 13. Mostrar la cantidad de productos que existen por categoría
select c.category_name, count(*) as total_products from products as p inner join categories as c on p.category_id = c.category_id group by c.category_name

--- 14. Mostrar los 5 productos que más se han vendido
select product_name, sum(quantity) as total_product_sale from order_details as od inner join products as p on od.product_id = p.product_id 
group by product_name
order by total_product_sale desc
limit 5;
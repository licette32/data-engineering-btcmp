ALTER TABLE northwind_olap.dim_customer ADD PRIMARY KEY (customer_id);
ALTER TABLE northwind_olap.dim_product  ADD PRIMARY KEY (product_id);
ALTER TABLE northwind_olap.dim_employee ADD PRIMARY KEY (employee_id);
ALTER TABLE northwind_olap.dim_shipper  ADD PRIMARY KEY (shipper_id);
ALTER TABLE northwind_olap.dim_date     ADD PRIMARY KEY (date_key);

ALTER TABLE northwind_olap.fact_sales
    ADD FOREIGN KEY (customer_id) REFERENCES northwind_olap.dim_customer (customer_id),
    ADD FOREIGN KEY (product_id)  REFERENCES northwind_olap.dim_product (product_id),
    ADD FOREIGN KEY (employee_id) REFERENCES northwind_olap.dim_employee (employee_id),
    ADD FOREIGN KEY (shipper_id)  REFERENCES northwind_olap.dim_shipper (shipper_id),
    ADD FOREIGN KEY (order_date)  REFERENCES northwind_olap.dim_date (date_key);
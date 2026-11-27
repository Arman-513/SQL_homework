
Table customers {
  customer_id number(8) [pk, increment]
  full_name varchar2(100) [not null]
  email varchar2(120) [not null, unique]
  birth_date date [not null]
  registered_at date [not null, default: `TRUNC(SYSDATE)`]

  checks {
    `birth_date >= DATE '1920-01-01'` [name: 'chk_customer_birth']
  }
}

Table categories {
  category_id number(4) [pk, increment]
  category_name varchar2(80) [not null, unique]
}

Table products {
  product_id number(8) [pk, increment]
  category_id number(4) [not null]
  product_name varchar2(150) [not null]
  price number(10,2) [not null]
  stock_qty number(6) [not null, default: 0]
  release_date date [not null]

  checks {
    `price > 0` [name: 'chk_products_price']
    `stock_qty >= 0` [name: 'chk_products_stock']
  }
}

Table orders {
  order_id number(10) [pk, increment]
  customer_id number(8) [not null]
  order_ts timestamp(0) [not null, default: `SYSTIMESTAMP`]
  delivery_date date [not null]
  status varchar2(20) [not null, default: 'NEW']

  checks {
    `status IN ('NEW', 'PAID', 'SHIPPED', 'DELIVERED', 'CANCELLED')` [name: 'chk_order_status']
    `delivery_date >= TRUNC(CAST(order_ts AS DATE))` [name: 'chk_delivery_after_order']
  }
}

Table order_items {
  order_id number(10) [not null]
  product_id number(8) [not null]
  quantity number(4) [not null]
  unit_price number(10,2) [not null]

  indexes {
    (order_id, product_id) [pk, name: 'pk_order_items']
  }

  checks {
    `quantity > 0` [name: 'chk_items_quantity']
    `unit_price > 0` [name: 'chk_items_unit_price']
  }
}

Table payments {
  payment_id number(10) [pk, increment]
  order_id number(10) [not null]
  amount number(10,2) [not null]
  payment_method varchar2(20) [not null]
  paid_at timestamp(2) [not null, default: `SYSTIMESTAMP`]

  checks {
    `amount > 0` [name: 'chk_payments_amount']
    `payment_method IN ('CARD', 'SBP', 'CASH')` [name: 'chk_payments_method']
  }
}

Ref fk_products_category: products.category_id > categories.category_id

Ref fk_orders_customer: orders.customer_id > customers.customer_id

Ref fk_items_order: order_items.order_id > orders.order_id [delete: cascade]

Ref fk_items_product: order_items.product_id > products.product_id

Ref fk_payments_order: payments.order_id > orders.order_id

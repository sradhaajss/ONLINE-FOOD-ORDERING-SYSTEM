-- =====================================================================
--  Online Food Ordering System - MySQL schema
--  Matches the JPA entities in com.foodordering.model.
--
--  The Spring Boot app can create these tables itself
--  (spring.jpa.hibernate.ddl-auto=update). Run this script when you want
--  the schema created explicitly, for example before a viva or when you
--  need the DDL for the project report.
--
--  Usage:  mysql -u root -p < schema.sql
-- =====================================================================

DROP DATABASE IF EXISTS food_ordering;
CREATE DATABASE food_ordering CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE food_ordering;

-- ---------------------------------------------------------------- users
CREATE TABLE users (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(120)  NOT NULL,
    email         VARCHAR(150)  NOT NULL UNIQUE,
    password_hash VARCHAR(200)  NOT NULL,
    phone         VARCHAR(20),
    address       VARCHAR(255),
    role          VARCHAR(20)   NOT NULL,
    active        BIT(1)        NOT NULL DEFAULT b'1',
    created_at    DATETIME(6)   NOT NULL,
    updated_at    DATETIME(6),
    CONSTRAINT chk_user_role CHECK (role IN ('CUSTOMER','RESTAURANT','DELIVERY_AGENT','ADMIN'))
);

-- ---------------------------------------------------------- restaurants
CREATE TABLE restaurants (
    id                 BIGINT AUTO_INCREMENT PRIMARY KEY,
    name               VARCHAR(150) NOT NULL,
    cuisine            VARCHAR(120),
    address            VARCHAR(255),
    city               VARCHAR(60),
    image_url          VARCHAR(500),
    tagline            VARCHAR(300),
    rating             DOUBLE       NOT NULL DEFAULT 4.2,
    rating_count       INT          NOT NULL DEFAULT 0,
    delivery_time_mins INT          NOT NULL DEFAULT 30,
    cost_for_two       DOUBLE       NOT NULL DEFAULT 400,
    active             BIT(1)       NOT NULL DEFAULT b'1',
    owner_id           BIGINT,
    created_at         DATETIME(6)  NOT NULL,
    updated_at         DATETIME(6),
    CONSTRAINT fk_restaurant_owner FOREIGN KEY (owner_id) REFERENCES users(id)
);

-- ----------------------------------------------------------- categories
CREATE TABLE categories (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(80) NOT NULL UNIQUE,
    icon        VARCHAR(10),
    description VARCHAR(200),
    created_at  DATETIME(6) NOT NULL,
    updated_at  DATETIME(6)
);

-- ----------------------------------------------------------- food_items
CREATE TABLE food_items (
    id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id       BIGINT       NOT NULL,
    category_id         BIGINT,
    name                VARCHAR(150) NOT NULL,
    description         VARCHAR(400),
    price               DOUBLE       NOT NULL,
    image_url           VARCHAR(500),
    stock_count         INT          NOT NULL DEFAULT 0,
    low_stock_threshold INT          NOT NULL DEFAULT 5,
    availability        VARCHAR(20)  NOT NULL DEFAULT 'AVAILABLE',
    prep_time_mins      INT          NOT NULL DEFAULT 15,
    is_veg              BIT(1)       NOT NULL DEFAULT b'0',
    times_ordered       INT          NOT NULL DEFAULT 0,
    rating              DOUBLE       NOT NULL DEFAULT 4.2,
    active              BIT(1)       NOT NULL DEFAULT b'1',
    created_at          DATETIME(6)  NOT NULL,
    updated_at          DATETIME(6),
    CONSTRAINT fk_food_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants(id),
    CONSTRAINT fk_food_category   FOREIGN KEY (category_id)   REFERENCES categories(id),
    CONSTRAINT chk_food_availability CHECK (availability IN ('AVAILABLE','LOW_STOCK','OUT_OF_STOCK')),
    CONSTRAINT chk_food_stock CHECK (stock_count >= 0)
);
CREATE INDEX idx_food_restaurant ON food_items(restaurant_id);
CREATE INDEX idx_food_availability ON food_items(availability);

-- ----------------------------------------------------------- cart_items
CREATE TABLE cart_items (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT      NOT NULL,
    food_id     BIGINT      NOT NULL,
    quantity    INT         NOT NULL,
    created_at  DATETIME(6) NOT NULL,
    updated_at  DATETIME(6),
    CONSTRAINT fk_cart_customer FOREIGN KEY (customer_id) REFERENCES users(id),
    CONSTRAINT fk_cart_food     FOREIGN KEY (food_id)     REFERENCES food_items(id),
    CONSTRAINT chk_cart_quantity CHECK (quantity > 0)
);

-- --------------------------------------------------------------- orders
CREATE TABLE orders (
    id                BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id       BIGINT      NOT NULL,
    restaurant_id     BIGINT      NOT NULL,
    delivery_agent_id BIGINT,
    subtotal          DOUBLE      NOT NULL DEFAULT 0,
    discount          DOUBLE      NOT NULL DEFAULT 0,
    delivery_fee      DOUBLE      NOT NULL DEFAULT 30,
    total             DOUBLE      NOT NULL DEFAULT 0,
    coupon_code       VARCHAR(40),
    payment_method    VARCHAR(20),
    status            VARCHAR(25) NOT NULL DEFAULT 'PLACED',
    priority_score    INT         NOT NULL DEFAULT 0,
    manual_priority   INT,
    promised_minutes  INT         NOT NULL DEFAULT 40,
    delivery_address  VARCHAR(255),
    cancel_reason     VARCHAR(255),
    delivered_at      DATETIME(6),
    created_at        DATETIME(6) NOT NULL,
    updated_at        DATETIME(6),
    CONSTRAINT fk_order_customer   FOREIGN KEY (customer_id)       REFERENCES users(id),
    CONSTRAINT fk_order_restaurant FOREIGN KEY (restaurant_id)     REFERENCES restaurants(id),
    CONSTRAINT chk_order_status CHECK (status IN
        ('PLACED','CONFIRMED','PREPARING','READY','ASSIGNED','OUT_FOR_DELIVERY','DELIVERED','CANCELLED'))
);
CREATE INDEX idx_order_customer ON orders(customer_id);
CREATE INDEX idx_order_restaurant_status ON orders(restaurant_id, status);

-- ---------------------------------------------------------- order_items
CREATE TABLE order_items (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id       BIGINT       NOT NULL,
    food_id        BIGINT,
    food_name      VARCHAR(150) NOT NULL,
    price          DOUBLE       NOT NULL,
    quantity       INT          NOT NULL,
    prep_time_mins INT          NOT NULL DEFAULT 15,
    created_at     DATETIME(6)  NOT NULL,
    updated_at     DATETIME(6),
    CONSTRAINT fk_orderitem_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_food  FOREIGN KEY (food_id)  REFERENCES food_items(id)
);

-- ------------------------------------------------------ delivery_agents
CREATE TABLE delivery_agents (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id          BIGINT      NOT NULL UNIQUE,
    vehicle          VARCHAR(60),
    vehicle_number   VARCHAR(30),
    zone             VARCHAR(80),
    status           VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE',
    total_deliveries INT         NOT NULL DEFAULT 0,
    rating           DOUBLE      NOT NULL DEFAULT 4.5,
    active           BIT(1)      NOT NULL DEFAULT b'1',
    created_at       DATETIME(6) NOT NULL,
    updated_at       DATETIME(6),
    CONSTRAINT fk_agent_user FOREIGN KEY (user_id) REFERENCES users(id),
    CONSTRAINT chk_agent_status CHECK (status IN ('AVAILABLE','ASSIGNED','OUT_FOR_DELIVERY','OFFLINE'))
);

ALTER TABLE orders
    ADD CONSTRAINT fk_order_agent FOREIGN KEY (delivery_agent_id) REFERENCES delivery_agents(id);

-- ------------------------------------------------------ item_pair_counts
-- Co-occurrence counts behind "Customers Also Ordered".
CREATE TABLE item_pair_counts (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    food_id_a  BIGINT      NOT NULL,
    food_id_b  BIGINT      NOT NULL,
    pair_count INT         NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6),
    CONSTRAINT uq_item_pair UNIQUE (food_id_a, food_id_b)
);

-- ------------------------------------------------------------- payments
CREATE TABLE payments (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id   BIGINT UNIQUE,
    method     VARCHAR(20) NOT NULL,
    status     VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    amount     DOUBLE      NOT NULL DEFAULT 0,
    txn_ref    VARCHAR(60),
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6),
    CONSTRAINT fk_payment_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT chk_payment_method CHECK (method IN ('UPI','CARD','COD')),
    CONSTRAINT chk_payment_status CHECK (status IN ('PENDING','PAID','REFUNDED','FAILED'))
);

-- -------------------------------------------------------------- coupons
CREATE TABLE coupons (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    code             VARCHAR(40) NOT NULL UNIQUE,
    description      VARCHAR(200),
    discount_percent INT         NOT NULL,
    max_discount     DOUBLE      NOT NULL DEFAULT 150,
    min_order_value  DOUBLE      NOT NULL DEFAULT 0,
    active           BIT(1)      NOT NULL DEFAULT b'1',
    created_at       DATETIME(6) NOT NULL,
    updated_at       DATETIME(6)
);

-- -------------------------------------------------------------- reviews
CREATE TABLE reviews (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id   BIGINT      NOT NULL,
    restaurant_id BIGINT      NOT NULL,
    order_id      BIGINT,
    rating        INT         NOT NULL,
    comment       VARCHAR(600),
    created_at    DATETIME(6) NOT NULL,
    updated_at    DATETIME(6),
    CONSTRAINT fk_review_customer   FOREIGN KEY (customer_id)   REFERENCES users(id),
    CONSTRAINT fk_review_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants(id),
    CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5)
);

-- ------------------------------------------------------- faq_categories
CREATE TABLE faq_categories (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(80) NOT NULL UNIQUE,
    slug       VARCHAR(80) NOT NULL UNIQUE,
    icon       VARCHAR(10),
    sort_order INT         NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6)
);

-- ----------------------------------------------------------------- faqs
CREATE TABLE faqs (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    faq_category_id BIGINT        NOT NULL,
    question        VARCHAR(300)  NOT NULL,
    answer          VARCHAR(2000) NOT NULL,
    tags            VARCHAR(300),
    active          BIT(1)        NOT NULL DEFAULT b'1',
    created_at      DATETIME(6)   NOT NULL,
    updated_at      DATETIME(6),
    CONSTRAINT fk_faq_category FOREIGN KEY (faq_category_id) REFERENCES faq_categories(id)
);

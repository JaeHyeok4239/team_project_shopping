-- ======================================
-- 🛍 SHOPPINGMALL DATABASE SCHEMA
-- ======================================

-- 기존 테이블 및 시퀀스 삭제
DROP TABLE product_option CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE delivery CASCADE CONSTRAINTS;
DROP TABLE delivery_info CASCADE CONSTRAINTS;
DROP TABLE order_item CASCADE CONSTRAINTS;
DROP TABLE orders CASCADE CONSTRAINTS;
DROP TABLE cart CASCADE CONSTRAINTS;
DROP TABLE product CASCADE CONSTRAINTS;
DROP TABLE category CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;

-- ========================
-- USERINFO TABLE
-- ========================
CREATE TABLE userinfo (
    user_id      VARCHAR2(100) NOT NULL,
    password     VARCHAR2(100),
    name         VARCHAR2(100),
    birth        VARCHAR2(100),
    phone_no     VARCHAR2(100),
    gender       VARCHAR2(10),
    CONSTRAINT IDX_userinfo_PK PRIMARY KEY (user_id)
);

-- ========================
-- CATEGORY TABLE
-- ========================
CREATE TABLE category (
    cg_no     NUMBER(10),
    cg_name   VARCHAR2(200),
    CONSTRAINT IDX_category_PK PRIMARY KEY (cg_no)
);

DROP SEQUENCE category_cg_no_SEQ;
CREATE SEQUENCE category_cg_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- PRODUCT TABLE
-- ========================
CREATE TABLE product (
    p_no      NUMBER(10),
    p_name    VARCHAR2(50) NOT NULL,
    p_price   NUMBER(10) DEFAULT 0 NOT NULL,
    p_image   VARCHAR2(100) DEFAULT 'images/no_image.jpg' NOT NULL,
    p_desc    VARCHAR2(200),
    p_cnt     NUMBER(10),
    cg_no     NUMBER(10),
    CONSTRAINT IDX_product_PK PRIMARY KEY (p_no),
    CONSTRAINT IDX_product_FK0 FOREIGN KEY (cg_no)
        REFERENCES category (cg_no)
);

DROP SEQUENCE product_p_no_SEQ;
CREATE SEQUENCE product_p_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- CART TABLE
-- ========================
CREATE TABLE cart (
    c_no     NUMBER(10),
    p_no     NUMBER(10),
    c_qty    NUMBER(10),
    user_id  VARCHAR2(100),
    CONSTRAINT IDX_cart_PK PRIMARY KEY (c_no),
    CONSTRAINT IDX_cart_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no),
    CONSTRAINT IDX_cart_FK1 FOREIGN KEY (user_id) REFERENCES userinfo (user_id)
);

DROP SEQUENCE cart_c_no_SEQ;
CREATE SEQUENCE cart_c_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- ORDERS TABLE
-- ========================
CREATE TABLE orders (
    o_no      NUMBER(10),
    o_desc    VARCHAR2(100),
    o_date    DATE DEFAULT sysdate,
    o_price   NUMBER(10),
    di_no     NUMBER(10),
    user_id   VARCHAR2(100),
    c_no      NUMBER(10),
    CONSTRAINT IDX_orders_PK PRIMARY KEY (o_no),
    CONSTRAINT IDX_orders_FK0 FOREIGN KEY (user_id) REFERENCES userinfo (user_id),
    CONSTRAINT IDX_orders_FK1 FOREIGN KEY (c_no) REFERENCES cart (c_no)
);

DROP SEQUENCE orders_o_no_SEQ;
CREATE SEQUENCE orders_o_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- ORDER_ITEM TABLE
-- ========================
CREATE TABLE order_item (
    oi_no   NUMBER(10),
    oi_qty  NUMBER(10),
    o_no    NUMBER(10),
    p_no    NUMBER(10),
    CONSTRAINT IDX_order_item_PK PRIMARY KEY (oi_no),
    CONSTRAINT IDX_order_item_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no),
    CONSTRAINT IDX_order_item_FK1 FOREIGN KEY (p_no) REFERENCES product (p_no)
);

DROP SEQUENCE order_item_oi_no_SEQ;
CREATE SEQUENCE order_item_oi_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- DELIVERY_INFO TABLE
-- ========================
CREATE TABLE delivery_info (
    di_no       NUMBER(10),
    di_place    VARCHAR2(200),
    di_name     VARCHAR2(100),
    di_phone    VARCHAR2(100),
    di_address  VARCHAR2(200),
    di_comment  VARCHAR2(1000),
    CONSTRAINT IDX_delivery_info_PK PRIMARY KEY (di_no)
);

DROP SEQUENCE delivery_info_di_no_SEQ;
CREATE SEQUENCE delivery_info_di_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- DELIVERY TABLE
-- ========================
CREATE TABLE delivery (
    d_no     NUMBER(10),
    d_date   DATE,
    o_no     NUMBER(10),
    di_no    NUMBER(10),
    CONSTRAINT IDX_delivery_PK PRIMARY KEY (d_no),
    CONSTRAINT IDX_delivery_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no),
    CONSTRAINT IDX_delivery_FK1 FOREIGN KEY (di_no) REFERENCES delivery_info (di_no)
);

DROP SEQUENCE delivery_d_no_SEQ;
CREATE SEQUENCE delivery_d_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- REVIEW TABLE
-- ========================
CREATE TABLE review (
    re_no       NUMBER(10),
    re_name     VARCHAR2(100),
    re_content  VARCHAR2(500),
    re_rating   NUMBER(10),
    p_no        NUMBER(10),
    CONSTRAINT IDX_review_PK PRIMARY KEY (re_no),
    CONSTRAINT IDX_review_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no)
);

DROP SEQUENCE review_re_no_SEQ;
CREATE SEQUENCE review_re_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ========================
-- PRODUCT_OPTION TABLE
-- ========================
CREATE TABLE product_option (
    p_option  NUMBER(10),
    op1       NUMBER(10),
    op2       NUMBER(10),
    op3       NUMBER(10),
    op4       NUMBER(10),
    p_no      NUMBER(10),
    CONSTRAINT IDX_product_option_PK PRIMARY KEY (p_option),
    CONSTRAINT IDX_product_option_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no)
);

DROP SEQUENCE product_option_p_option_SEQ;
CREATE SEQUENCE product_option_p_option_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

-- ======================================
-- ✅ 모든 테이블 및 시퀀스 생성 완료
-- ======================================
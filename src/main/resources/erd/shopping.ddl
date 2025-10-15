DROP TABLE product_option CASCADE CONSTRAINTS;
DROP TABLE cart CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE delivery CASCADE CONSTRAINTS;
DROP TABLE delivery_info CASCADE CONSTRAINTS;
DROP TABLE order_item CASCADE CONSTRAINTS;
DROP TABLE product CASCADE CONSTRAINTS;
DROP TABLE category CASCADE CONSTRAINTS;
DROP TABLE orders CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;

CREATE TABLE userinfo(
		user_id                       		VARCHAR2(100)		 NOT NULL,
		password                      		VARCHAR2(100)		 NULL ,
		name                          		VARCHAR2(100)		 NULL ,
		birth                         		VARCHAR2(100)		 NULL ,
		phone_no                      		VARCHAR2(100)		 NULL ,
		gender                        		VARCHAR2(10)		 NULL 
);


CREATE TABLE orders(
		o_no                          		NUMBER(10)		 NULL ,
		o_desc                        		VARCHAR2(100)		 NULL ,
		o_date                        		DATE		 DEFAULT sysdate		 NULL ,
		o_price                       		NUMBER(10)		 NULL ,
		user_id                       		VARCHAR2(100)		 NULL ,
		address                       		VARCHAR2(200)		 NULL 
);

DROP SEQUENCE orders_o_no_SEQ;

CREATE SEQUENCE orders_o_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER orders_o_no_TRG
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
IF :NEW.o_no IS NOT NULL THEN
  SELECT orders_o_no_SEQ.NEXTVAL INTO :NEW.o_no FROM DUAL;
END IF;
END;


CREATE TABLE category(
		cg_no                         		NUMBER(10)		 NULL ,
		cg_name                       		VARCHAR2(200)		 NULL 
);

DROP SEQUENCE category_cg_no_SEQ;

CREATE SEQUENCE category_cg_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER category_cg_no_TRG
BEFORE INSERT ON category
FOR EACH ROW
BEGIN
IF :NEW.cg_no IS NOT NULL THEN
  SELECT category_cg_no_SEQ.NEXTVAL INTO :NEW.cg_no FROM DUAL;
END IF;
END;


CREATE TABLE product(
		p_no                          		NUMBER(10)		 NULL ,
		p_name                        		VARCHAR2(50)		 NOT NULL,
		p_price                       		NUMBER(10)		 DEFAULT 0		 NOT NULL,
		p_image                       		VARCHAR2(100)		 DEFAULT 'images/no_image.jpg'		 NOT NULL,
		p_desc                        		VARCHAR2(200)		 NULL ,
		p_cnt                         		NUMBER(10)		 NULL ,
		cg_no                         		NUMBER(10)		 NULL 
);

DROP SEQUENCE product_p_no_SEQ;

CREATE SEQUENCE product_p_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER product_p_no_TRG
BEFORE INSERT ON product
FOR EACH ROW
BEGIN
IF :NEW.p_no IS NOT NULL THEN
  SELECT product_p_no_SEQ.NEXTVAL INTO :NEW.p_no FROM DUAL;
END IF;
END;


CREATE TABLE order_item(
		oi_no                         		NUMBER(10)		 NULL ,
		oi_qty                        		NUMBER(10)		 NULL ,
		o_no                          		NUMBER(10)		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);

DROP SEQUENCE order_item_oi_no_SEQ;

CREATE SEQUENCE order_item_oi_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER order_item_oi_no_TRG
BEFORE INSERT ON order_item
FOR EACH ROW
BEGIN
IF :NEW.oi_no IS NOT NULL THEN
  SELECT order_item_oi_no_SEQ.NEXTVAL INTO :NEW.oi_no FROM DUAL;
END IF;
END;


CREATE TABLE delivery_info(
		di_no                         		NUMBER(10)		 NULL ,
		di_place                      		VARCHAR2(200)		 NULL ,
		di_name                       		VARCHAR2(100)		 NULL ,
		di_phone                      		VARCHAR2(100)		 NULL ,
		di_address                    		VARCHAR2(200)		 NULL ,
		di_comment                    		VARCHAR2(1000)		 NULL 
);

DROP SEQUENCE delivery_info_di_no_SEQ;

CREATE SEQUENCE delivery_info_di_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER delivery_info_di_no_TRG
BEFORE INSERT ON delivery_info
FOR EACH ROW
BEGIN
IF :NEW.di_no IS NOT NULL THEN
  SELECT delivery_info_di_no_SEQ.NEXTVAL INTO :NEW.di_no FROM DUAL;
END IF;
END;


CREATE TABLE delivery(
		d_no                          		NUMBER(10)		 NULL ,
		d_date                        		DATE		 NULL ,
		o_no                          		NUMBER(10)		 NULL ,
		di_no                         		NUMBER(10)		 NULL 
);

DROP SEQUENCE delivery_d_no_SEQ;

CREATE SEQUENCE delivery_d_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER delivery_d_no_TRG
BEFORE INSERT ON delivery
FOR EACH ROW
BEGIN
IF :NEW.d_no IS NOT NULL THEN
  SELECT delivery_d_no_SEQ.NEXTVAL INTO :NEW.d_no FROM DUAL;
END IF;
END;


CREATE TABLE review(
		re_no                         		NUMBER(10)		 NULL ,
		re_name                       		VARCHAR2(100)		 NULL ,
		re_content                    		VARCHAR2(500)		 NULL ,
		re_rating                     		NUMBER(10)		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);

DROP SEQUENCE review_re_no_SEQ;

CREATE SEQUENCE review_re_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER review_re_no_TRG
BEFORE INSERT ON review
FOR EACH ROW
BEGIN
IF :NEW.re_no IS NOT NULL THEN
  SELECT review_re_no_SEQ.NEXTVAL INTO :NEW.re_no FROM DUAL;
END IF;
END;


CREATE TABLE cart(
		c_no                          		NUMBER(10)		 NULL ,
		p_no                          		NUMBER(10)		 NULL ,
		c_qty                         		NUMBER(10)		 NULL ,
		user_id                       		VARCHAR2(100)		 NULL 
);

DROP SEQUENCE cart_c_no_SEQ;

CREATE SEQUENCE cart_c_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER cart_c_no_TRG
BEFORE INSERT ON cart
FOR EACH ROW
BEGIN
IF :NEW.c_no IS NOT NULL THEN
  SELECT cart_c_no_SEQ.NEXTVAL INTO :NEW.c_no FROM DUAL;
END IF;
END;


CREATE TABLE product_option(
		p_option                      		NUMBER(10)		 NULL ,
		op1                           		VARCHAR2(100)		 NULL ,
		op2                           		VARCHAR2(100)		 NULL ,
		op3                           		VARCHAR2(100)		 NULL ,
		op4                           		VARCHAR2(100)		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);

DROP SEQUENCE product_option_p_option_SEQ;

CREATE SEQUENCE product_option_p_option_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

CREATE TRIGGER product_option_p_option_TRG
BEFORE INSERT ON product_option
FOR EACH ROW
BEGIN
IF :NEW.p_option IS NOT NULL THEN
  SELECT product_option_p_option_SEQ.NEXTVAL INTO :NEW.p_option FROM DUAL;
END IF;
END;



ALTER TABLE userinfo ADD CONSTRAINT IDX_userinfo_PK PRIMARY KEY (user_id);

ALTER TABLE orders ADD CONSTRAINT IDX_orders_PK PRIMARY KEY (o_no);
ALTER TABLE orders ADD CONSTRAINT IDX_orders_FK0 FOREIGN KEY (user_id) REFERENCES userinfo (user_id);

ALTER TABLE category ADD CONSTRAINT IDX_category_PK PRIMARY KEY (cg_no);

ALTER TABLE product ADD CONSTRAINT IDX_product_PK PRIMARY KEY (p_no);
ALTER TABLE product ADD CONSTRAINT IDX_product_FK0 FOREIGN KEY (cg_no) REFERENCES category (cg_no);

ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_PK PRIMARY KEY (oi_no);
ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no);
ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_FK1 FOREIGN KEY (p_no) REFERENCES product (p_no);

ALTER TABLE delivery_info ADD CONSTRAINT IDX_delivery_info_PK PRIMARY KEY (di_no);

ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_PK PRIMARY KEY (d_no);
ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no);
ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_FK1 FOREIGN KEY (di_no) REFERENCES delivery_info (di_no);

ALTER TABLE review ADD CONSTRAINT IDX_review_PK PRIMARY KEY (re_no);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no);

ALTER TABLE cart ADD CONSTRAINT IDX_cart_PK PRIMARY KEY (c_no);
ALTER TABLE cart ADD CONSTRAINT IDX_cart_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no);
ALTER TABLE cart ADD CONSTRAINT IDX_cart_FK1 FOREIGN KEY (user_id) REFERENCES userinfo (user_id);

ALTER TABLE product_option ADD CONSTRAINT IDX_product_option_PK PRIMARY KEY (p_option);
ALTER TABLE product_option ADD CONSTRAINT IDX_product_option_FK0 FOREIGN KEY (p_no) REFERENCES product (p_no);


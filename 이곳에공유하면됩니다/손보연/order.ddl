DROP TABLE delivery CASCADE CONSTRAINTS;
DROP TABLE delivery_info CASCADE CONSTRAINTS;
DROP TABLE order_item CASCADE CONSTRAINTS;
DROP TABLE orders CASCADE CONSTRAINTS;





CREATE TABLE orders(
		o_no                          		NUMBER(10)		 NULL ,
		o_desc                        		VARCHAR2(100)		 NULL ,
		o_date                        		DATE		 DEFAULT sysdate		 NULL ,
		o_price                       		NUMBER(10)		 NULL ,
		userId                        		VARCHAR2(100)		 NULL ,
		di_no                         		NUMBER(10)		 NULL 
);



CREATE TABLE order_item(
		oi_no                         		NUMBER(10)		 NULL ,
		oi_qty                        		NUMBER(10)		 NULL ,
		o_no                          		NUMBER(10)		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);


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



CREATE TABLE delivery(
		d_no                          		NUMBER(10)		 NULL ,
		d_date                        		DATE		 NULL ,
		o_no                          		NUMBER(10)		 NULL ,
		di_no                         		NUMBER(10)		 NULL 
);

DROP SEQUENCE delivery_d_no_SEQ;

CREATE SEQUENCE delivery_d_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;



ALTER TABLE orders ADD CONSTRAINT IDX_orders_PK PRIMARY KEY (o_no);
ALTER TABLE orders ADD CONSTRAINT IDX_orders_FK0 FOREIGN KEY (userId) REFERENCES userinfo (userId);


ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_PK PRIMARY KEY (oi_no);
ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no);
ALTER TABLE order_item ADD CONSTRAINT IDX_order_item_FK1 FOREIGN KEY (p_no) REFERENCES product (p_no);

ALTER TABLE delivery_info ADD CONSTRAINT IDX_delivery_info_PK PRIMARY KEY (di_no);

ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_PK PRIMARY KEY (d_no);
ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_FK0 FOREIGN KEY (o_no) REFERENCES orders (o_no);
ALTER TABLE delivery ADD CONSTRAINT IDX_delivery_FK1 FOREIGN KEY (di_no) REFERENCES delivery_info (di_no);


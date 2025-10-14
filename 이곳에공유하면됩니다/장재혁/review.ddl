DROP TABLE review CASCADE CONSTRAINTS;

CREATE TABLE review(
		review_no                     		NUMBER(10)		 NULL ,
		review_name                   		VARCHAR2(100)		 NULL ,
		review_content                		VARCHAR2(500)		 NULL ,
		review_rating                 		NUMBER(10)		 DEFAULT sysdate		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);



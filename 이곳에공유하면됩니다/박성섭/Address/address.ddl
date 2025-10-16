DROP TABLE Address CASCADE CONSTRAINTS;

CREATE TABLE Address(
		pk_seq                        		INTEGER(10)		 NULL ,
		zipcode                       		VARCHAR2(20)		 NULL ,
		address1                      		VARCHAR2(200)		 NULL ,
		address2                      		VARCHAR2(200)		 NULL 
);

DROP SEQUENCE Address_pk_seq_SEQ;

CREATE SEQUENCE Address_pk_seq_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

ALTER TABLE Address ADD CONSTRAINT IDX_Address_PK PRIMARY KEY (pk_seq);


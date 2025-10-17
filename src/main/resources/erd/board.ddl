DROP TABLE BOARD CASCADE CONSTRAINTS;

CREATE TABLE BOARD(
		BOARDNO                       		NUMBER(10)		 NOT NULL,
		TITLE                         		VARCHAR2(100)		 NOT NULL,
		WRITER                        		VARCHAR2(20)		 NOT NULL,
		CONTENT                       		VARCHAR2(2000)		 NOT NULL,
		REGDATE                       		DATE		 DEFAULT sysdate		 NULL ,
		READCOUNT                     		NUMBER(10)		 DEFAULT 0		 NULL ,
		GROUPNO                       		NUMBER(10)		 NOT NULL,
		STEP                          		NUMBER(10)		 NOT NULL,
		DEPTH                         		NUMBER(10)		 DEFAULT 0		 NULL 
);

DROP SEQUENCE BOARD_BOARDNO_SEQ;

CREATE SEQUENCE BOARD_BOARDNO_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;




ALTER TABLE BOARD ADD CONSTRAINT IDX_BOARD_PK PRIMARY KEY (BOARDNO);


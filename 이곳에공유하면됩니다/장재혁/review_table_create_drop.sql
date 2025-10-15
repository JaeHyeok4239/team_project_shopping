-- ===============================
-- REVIEW 테이블 삭제
-- ===============================
DROP TABLE review CASCADE CONSTRAINTS;

-- ===============================
-- REVIEW 테이블 생성
-- ===============================
CREATE TABLE review (
    review_no        NUMBER(10)       PRIMARY KEY,     -- 리뷰 번호
    review_name      VARCHAR2(100),                   -- 작성자 이름
    review_content   VARCHAR2(500),                   -- 리뷰 내용
    review_rating    NUMBER(10),                      -- 평점
    p_no             NUMBER(10),                      -- 상품 번호 (FK)
    CONSTRAINT review_fk_product FOREIGN KEY (p_no)
        REFERENCES product(p_no)
);

-- ===============================
-- REVIEW 시퀀스 생성
-- ===============================
DROP SEQUENCE review_review_no_SEQ;

CREATE SEQUENCE review_review_no_SEQ
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
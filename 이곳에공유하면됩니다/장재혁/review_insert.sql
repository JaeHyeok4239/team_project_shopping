-- ===============================
-- REVIEW 데이터 삽입
-- ===============================

INSERT INTO review (
    review_no,
    review_name,
    review_content,
    review_rating,
    p_no
) VALUES (
    review_review_no_SEQ.NEXTVAL,
    '장재혁',
    '상품 품질이 아주 만족스럽습니다!',
    5,
    1
);

COMMIT;
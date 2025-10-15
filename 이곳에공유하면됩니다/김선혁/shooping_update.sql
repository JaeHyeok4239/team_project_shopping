- 1. 특정 상품의 가격을 변경
UPDATE product
SET p_price = 29900
WHERE p_no = 1;

-- 2. 특정 사용자의 전화번호 업데이트
UPDATE userinfo
SET phone_no = '010-1234-5678'
WHERE user_id = 'rlatjsgur';

-- 3. 특정 주문의 설명 변경
UPDATE orders
SET o_desc = '긴급 배송 요청'
WHERE o_no = 2;

-- 4. 특정 리뷰의 평점 수정
UPDATE review
SET re_rating = 5
WHERE re_no = 1 AND re_name = '김선혁';

-- 5. 특정 카테고리 이름 변경
UPDATE category
SET cg_name = '소화기'
WHERE cg_no = 3;




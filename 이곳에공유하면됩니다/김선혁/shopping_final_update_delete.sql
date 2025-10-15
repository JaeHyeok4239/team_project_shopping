-- 1. userinfo에서 특정 사용자의 전화번호 변경
UPDATE userinfo
SET phone_no = '01011112222'
WHERE user_id = 'sonyfan01';

-- 2. product 테이블에서 특정 제품 가격 인상 (PlayStation 5 가격 720,000원으로 변경)
UPDATE product
SET p_price = 720000
WHERE p_no = 1001;

-- 3. orders 테이블에서 특정 주문의 배송지 주소 변경
UPDATE orders
SET address = '서울 강남구 삼성동 456'
WHERE o_no = 5001;

-- 4. review 테이블에서 특정 리뷰 평점 수정 (별점 4에서 5로 변경)
UPDATE review
SET re_rating = 5
WHERE re_no = 3;

-- 5. cart 테이블에서 특정 유저가 담은 특정 제품 수량 변경
UPDATE cart
SET c_qty = 3
WHERE user_id = 'gamer22' AND p_no = 1002;




-- 1. 특정 유저 정보 삭제 (삭제 전에 FK 제약조건 확인 필요) 
DELETE FROM userinfo
WHERE user_id = 'techlover';

-- 2. 특정 제품 옵션 삭제 (옵션 ID 4 삭제)
DELETE FROM product_option
WHERE p_option = 4;

-- 3. 특정 주문 항목 삭제 (order_item oi_no = 2 삭제)
DELETE FROM order_item
WHERE oi_no = 2;

-- 4. 특정 장바구니 항목 삭제 (user_id = 'sonyfan01', p_no = 1001 삭제)
DELETE FROM cart
WHERE user_id = 'sonyfan01' AND p_no = 1001;

-- 5. 특정 리뷰 삭제 (re_no = 1)
DELETE FROM review
WHERE re_no = 1;

-- (보연님이 요청하신 cascade 관한 delete 쿼리입니다.) orders 삭제 시 해당 주문의 order_item과 delivery도 자동 삭제
DELETE FROM orders
WHERE o_no = 5004;
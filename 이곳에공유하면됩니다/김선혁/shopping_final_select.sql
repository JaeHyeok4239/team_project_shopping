-- 1. 모든 사용자 조회
SELECT * FROM userinfo;

-- 2. Sony 제품 전체 조회
SELECT * FROM product;

-- 3. 특정 카테고리(카메라)에 속한 제품만 조회
SELECT * FROM product WHERE cg_no = 3;

-- 4. 주문 전체 목록
SELECT * FROM orders;

-- 5. 리뷰 평점 4 이상만 조회
SELECT * FROM review WHERE re_rating >= 4;

-- 6. 가격이 100만원 이상인 제품 조회
SELECT * FROM product WHERE p_price >= 1000000;

-- 7. 주문일자 내림차순 조회
SELECT * FROM orders ORDER BY o_date DESC;

-- 8. 최신 등록된 리뷰 3건 조회
SELECT * FROM review ORDER BY re_no DESC FETCH FIRST 3 ROWS ONLY;

-- 9. 특정 유저(user01)가 장바구니에 담은 제품 조회
SELECT * FROM cart WHERE user_id = 'sonyfan01';

-- 10. 배송이 완료된 날짜 순으로 배송 목록 조회
SELECT * FROM delivery ORDER BY d_date ASC;

-- 11. 제품명과 카테고리명을 함께 조회
SELECT p.p_name, c.cg_name
FROM product p
JOIN category c ON p.cg_no = c.cg_no;

-- 12. 주문자 이름과 주문 제품명을 함께 조회
SELECT u.name, p.p_name
FROM orders o
JOIN order_item oi ON o.o_no = oi.o_no
JOIN product p ON oi.p_no = p.p_no
JOIN userinfo u ON o.user_id = u.user_id;

-- 13. 리뷰와 해당 제품명 같이 조회
SELECT r.re_name, r.re_rating, r.re_content, p.p_name
FROM review r
JOIN product p ON r.p_no = p.p_no;

-- 14. 장바구니에 담긴 제품명과 수량 조회
SELECT u.name, p.p_name, c.c_qty
FROM cart c
JOIN userinfo u ON c.user_id = u.user_id
JOIN product p ON c.p_no = p.p_no;

-- 15. 배송 상태와 주문 상세 보기
SELECT d.d_date, o.o_desc, di.di_place, di.di_name
FROM delivery d
JOIN orders o ON d.o_no = o.o_no
JOIN delivery_info di ON d.di_no = di.di_no;

-- 16. 제품별 등록된 옵션 조회
SELECT p.p_name, po.op1, po.op2
FROM product p
JOIN product_option po ON p.p_no = po.p_no;

-- 17. 유저가 주문한 제품명, 수량, 배송지, 배송일자 조회
SELECT u.name, p.p_name, oi.oi_qty, di.di_address, d.d_date
FROM userinfo u
JOIN orders o ON u.user_id = o.user_id
JOIN order_item oi ON o.o_no = oi.o_no
JOIN product p ON oi.p_no = p.p_no
JOIN delivery d ON o.o_no = d.o_no
JOIN delivery_info di ON d.di_no = di.di_no;

-- 18. 각 주문에 대한 총 주문 금액, 유저명 출력
SELECT u.name, o.o_no, o.o_price
FROM orders o
JOIN userinfo u ON o.user_id = u.user_id;

-- 19. 리뷰 평점이 높은 순으로 제품명과 함께 정렬
SELECT p.p_name, r.re_rating, r.re_content
FROM review r
JOIN product p ON r.p_no = p.p_no
ORDER BY r.re_rating DESC;

-- 20. 장바구니에 담긴 유저별 제품 총 수량 합산
SELECT u.user_id, u.name, SUM(c.c_qty) AS total_qty
FROM cart c
JOIN userinfo u ON c.user_id = u.user_id
GROUP BY u.user_id, u.name;
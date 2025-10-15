
-- 1. 모든 사용자 정보 조회
SELECT * FROM userinfo;

-- 2. 모든 상품 정보 조회
SELECT * FROM product;

-- 3. 모든 주문 정보 조회
SELECT * FROM orders;

-- 4. 모든 리뷰 조회
SELECT * FROM review;

-- 5. 모든 카테고리 조회
SELECT * FROM category;

-- 6. 특정 사용자 아이디로 조회
SELECT * FROM userinfo WHERE user_id = 'rlatjsgur';

-- 7. 특정 상품 가격보다 비싼 상품 조회
SELECT * FROM product WHERE p_price > 1000;

-- 8. 재고 수량이 3인 상품 조회
SELECT * FROM product WHERE p_cnt = 3;

-- 9. 특정 등급 이상의 리뷰 조회
SELECT * FROM review WHERE re_rating >= 3;

-- 10. 상품 설명에 '카메라'이 포함된 상품 조회
SELECT * FROM product WHERE p_desc LIKE '카메라%';

-- 11. 배송 요청사항이 있는 배송 정보 조회
SELECT * FROM delivery_info WHERE di_comment IS NOT NULL;

-- 12. 전화번호가 있는 사용자 조회
SELECT * FROM userinfo WHERE phone_no IS NOT NULL;

-- 13. 상품 옵션 중 하나라도 값이 있는 경우 조회
SELECT * FROM product_option WHERE op1 IS NOT NULL OR op2 IS NOT NULL;

-- 14. 리뷰가 없는 상품 조회
SELECT * FROM product WHERE p_no NOT IN (SELECT p_no FROM review);

-- 15. 장바구니에 담긴 상품 수량이 2개 이상인 항목 조회
SELECT * FROM cart WHERE c_qty >= 2;

-- 16. 사용자별 장바구니에 담긴 상품 정보 조회
SELECT u.user_id, p.p_name, c.c_qty
FROM cart c
JOIN userinfo u ON c.user_id = u.user_id
JOIN product p ON c.p_no = p.p_no;

-- 17. 주문한 상품의 상세 정보 조회
SELECT o.o_no, p.p_name, oi.oi_qty, p.p_price
FROM orders o
JOIN order_item oi ON o.o_no = oi.o_no
JOIN product p ON oi.p_no = p.p_no;

-- 18. 사용자와 해당 사용자의 주문 정보 조회
SELECT u.user_id, o.o_no, o.o_date, o.o_price
FROM userinfo u
JOIN orders o ON u.user_id = o.user_id;

-- 19. 상품 리뷰와 작성자 정보 조회
SELECT r.re_name, r.re_rating, r.re_content, p.p_name
FROM review r
JOIN product p ON r.p_no = p.p_no;

-- 20. 상품과 해당 카테고리 이름 조회
SELECT p.p_name, c.cg_name
FROM product p
JOIN category c ON p.cg_no = c.cg_no;

-- 21. 주문과 배송 정보 함께 조회
SELECT o.o_no, o.o_date, d_info.di_place, d_info.di_address
FROM orders o
JOIN delivery d ON o.o_no = d.o_no
JOIN delivery_info d_info ON d.di_no = d_info.di_no;

-- 22. 특정 사용자의 주문 내역과 상품명 조회
SELECT u.user_id, o.o_no, p.p_name, oi.oi_qty
FROM userinfo u
JOIN orders o ON u.user_id = o.user_id
JOIN order_item oi ON o.o_no = oi.o_no
JOIN product p ON oi.p_no = p.p_no
WHERE u.user_id = 'rlatjsgur';

-- 23. 옵션이 있는 상품 리스트 조회
SELECT p.p_name, po.op1, po.op2, po.op3
FROM product p
JOIN product_option po ON p.p_no = po.p_no;

-- 24. 사용자별 작성한 리뷰 개수
SELECT re_name, COUNT(*) AS review_count
FROM review
GROUP BY re_name;

-- 25. 카테고리별 상품 수
SELECT c.cg_name, COUNT(*) AS product_count
FROM category c
JOIN product p ON c.cg_no = p.cg_no
GROUP BY c.cg_name;

-- 26. 가장 많이 주문된 상품 TOP 5
SELECT p.p_name, SUM(oi.oi_qty) AS total_sold
FROM product p
JOIN order_item oi ON p.p_no = oi.p_no
GROUP BY p.p_name
ORDER BY total_sold DESC
FETCH FIRST 5 ROWS ONLY;

-- 27. 사용자별 총 주문 금액
SELECT u.user_id, SUM(o.o_price) AS total_spent
FROM userinfo u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id;

-- 28. 각 상품별 평균 리뷰 평점
SELECT p.p_name, AVG(r.re_rating) AS avg_rating
FROM product p
JOIN review r ON p.p_no = r.p_no
GROUP BY p.p_name;

-- 29. 특정 카테고리에 속한 상품들 정보 조회
SELECT p.p_name, p.p_price
FROM product p
JOIN category c ON p.cg_no = c.cg_no
WHERE c.cg_name = '카메라';

-- 30. 배송된 주문의 사용자, 상품, 배송지 조회
SELECT u.user_id, p.p_name, d_info.di_address
FROM delivery d
JOIN delivery_info d_info ON d.di_no = d_info.di_no
JOIN orders o ON d.o_no = o.o_no
JOIN userinfo u ON o.user_id = u.user_id
JOIN order_item oi ON o.o_no = oi.o_no
JOIN product p ON oi.p_no = p.p_no;

-- 31. 리뷰 평점이 가장 높은 상품
SELECT p.p_name
FROM product p
JOIN review r ON p.p_no = r.p_no
GROUP BY p.p_name
ORDER BY AVG(r.re_rating) DESC
FETCH FIRST 1 ROWS ONLY;

-- 32. 주문 수가 많은 사용자 TOP 3
SELECT u.user_id, COUNT(*) AS order_count
FROM userinfo u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY order_count DESC
FETCH FIRST 3 ROWS ONLY;

-- 33. 리뷰 수가 가장 많은 상품
SELECT p.p_name, COUNT(*) AS review_count
FROM product p
JOIN review r ON p.p_no = r.p_no
GROUP BY p.p_name
ORDER BY review_count DESC
FETCH FIRST 1 ROWS ONLY;

-- 34. 장바구니에 담긴 총 수량이 많은 사용자
SELECT user_id, SUM(c_qty) AS total_cart_qty
FROM cart
GROUP BY user_id
ORDER BY total_cart_qty DESC;

-- 35. 최근 1달 내 주문 내역
SELECT * FROM orders
WHERE o_date >= SYSDATE - 30;

-- 36. 평균 주문 금액보다 높은 주문 조회
SELECT * FROM orders
WHERE o_price > (SELECT AVG(o_price) FROM orders);

-- 37. 리뷰 없이 판매 중인 상품 조회
SELECT * FROM product
WHERE p_no NOT IN (SELECT p_no FROM review);

-- 38. 카테고리별 평균 상품 가격
SELECT c.cg_name, AVG(p.p_price) AS avg_price
FROM category c
JOIN product p ON c.cg_no = p.cg_no
GROUP BY c.cg_name;

-- 39. 배송이 아직 이루어지지 않은 주문 (delivery 테이블에 없는)
SELECT * FROM orders
WHERE o_no NOT IN (SELECT o_no FROM delivery);

-- 40. 사용자별 가장 비싼 주문
SELECT user_id, MAX(o_price) AS max_order
FROM orders
GROUP BY user_id;

-- 41. 각 상품별 옵션 개수
SELECT p.p_name, 
       CASE 
         WHEN po.op1 IS NOT NULL THEN 1 ELSE 0 END +
       CASE 
         WHEN po.op2 IS NOT NULL THEN 1 ELSE 0 END +
       CASE 
         WHEN po.op3 IS NOT NULL THEN 1 ELSE 0 END +
       CASE 
         WHEN po.op4 IS NOT NULL THEN 1 ELSE 0 END AS option_count
FROM product p
JOIN product_option po ON p.p_no = po.p_no;

-- 42. 상품 가격 상위 10개 조회
SELECT * FROM product
ORDER BY p_price DESC
FETCH FIRST 10 ROWS ONLY;

-- 43. 리뷰 점수가 5점인 상품 리스트
SELECT DISTINCT p.p_name
FROM review r
JOIN product p ON r.p_no = p.p_no
WHERE r.re_rating = 5;

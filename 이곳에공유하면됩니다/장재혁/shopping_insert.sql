-- ======================================
-- 🛍 SHOPPINGMALL SAMPLE DATA INSERT
-- ======================================

-- USERINFO (회원)
INSERT INTO userinfo (user_id, password, name, birth, phone_no, gender)
VALUES ('user1', '1234', '장재혁', '1989-11-10', '010-1234-5678', 'M');
INSERT INTO userinfo (user_id, password, name, birth, phone_no, gender)
VALUES ('user2', 'abcd', '장동건', '1990-05-23', '010-8765-4321', 'F');
INSERT INTO userinfo (user_id, password, name, birth, phone_no, gender)
VALUES ('user3', 'pass123', '장혁', '1991-03-15', '010-1111-2222', 'M');

-- CATEGORY (카테고리)
INSERT INTO category (cg_no, cg_name) VALUES (category_cg_no_SEQ.NEXTVAL, '카메라');
INSERT INTO category (cg_no, cg_name) VALUES (category_cg_no_SEQ.NEXTVAL, '스피커');
INSERT INTO category (cg_no, cg_name) VALUES (category_cg_no_SEQ.NEXTVAL, '이어폰');
INSERT INTO category (cg_no, cg_name) VALUES (category_cg_no_SEQ.NEXTVAL, '게임기');

-- PRODUCT (상품)
INSERT INTO product (p_no, p_name, p_price, p_image, p_desc, p_cnt, cg_no)
VALUES (product_p_no_SEQ.NEXTVAL, '화이트 카메라', 19000, 'images/camera.jpg', '부드러운 화질', 100, 1);
INSERT INTO product (p_no, p_name, p_price, p_image, p_desc, p_cnt, cg_no)
VALUES (product_p_no_SEQ.NEXTVAL, '블랙 스피커', 69000, 'images/speaker.jpg', '편안한 음질', 50, 2);
INSERT INTO product (p_no, p_name, p_price, p_image, p_desc, p_cnt, cg_no)
VALUES (product_p_no_SEQ.NEXTVAL, '실버 이어폰', 29000, 'images/earphone.jpg', '깔끔한 소리', 80, 3);
INSERT INTO product (p_no, p_name, p_price, p_image, p_desc, p_cnt, cg_no)
VALUES (product_p_no_SEQ.NEXTVAL, '무선 게임기', 129000, 'images/game.jpg', '노잼', 30, 4);

-- PRODUCT_OPTION (옵션 예시)
INSERT INTO product_option (p_option, op1, op2, op3, op4, p_no)
VALUES (product_option_p_option_SEQ.NEXTVAL, silver, NULL, NULL, NULL, 1);  
INSERT INTO product_option (p_option, op1, op2, op3, op4, p_no)
VALUES (product_option_p_option_SEQ.NEXTVAL, darkgray, NULL, NULL, NULL, 1); 
INSERT INTO product_option (p_option, op1, op2, op3, op4, p_no)
VALUES (product_option_p_option_SEQ.NEXTVAL, XL, NULL, NULL, NULL, 2); 

-- CART (장바구니)
INSERT INTO cart (c_no, p_no, c_qty, user_id)
VALUES (cart_c_no_SEQ.NEXTVAL, 1, 2, 'user1');
INSERT INTO cart (c_no, p_no, c_qty, user_id)
VALUES (cart_c_no_SEQ.NEXTVAL, 2, 1, 'user1');
INSERT INTO cart (c_no, p_no, c_qty, user_id)
VALUES (cart_c_no_SEQ.NEXTVAL, 3, 1, 'user2');

-- DELIVERY_INFO (배송지)
INSERT INTO delivery_info (di_no, di_place, di_name, di_phone, di_address, di_comment)
VALUES (delivery_info_di_no_SEQ.NEXTVAL, '집', '장재혁', '010-1234-5678', '서울특별시 광진구', '문 앞에 놓아주세요');
INSERT INTO delivery_info (di_no, di_place, di_name, di_phone, di_address, di_comment)
VALUES (delivery_info_di_no_SEQ.NEXTVAL, '회사', '장동건', '010-8765-4321', '서울특별시 강남구', '택배실에 맡겨주세요');

-- ORDERS (주문)
INSERT INTO orders (o_no, o_desc, o_date, o_price, di_no, user_id, c_no)
VALUES (orders_o_no_SEQ.NEXTVAL, '화이트 카메라2개, 블랙 스피커 1개', SYSDATE, 107000, 1, 'user1', 1);
INSERT INTO orders (o_no, o_desc, o_date, o_price, di_no, user_id, c_no)
VALUES (orders_o_no_SEQ.NEXTVAL, '실버 이어폰', SYSDATE, 29000, 2, 'user2', 3);

-- ORDER_ITEM (주문 상세)
INSERT INTO order_item (oi_no, oi_qty, o_no, p_no)
VALUES (order_item_oi_no_SEQ.NEXTVAL, 2, 1, 1);
INSERT INTO order_item (oi_no, oi_qty, o_no, p_no)
VALUES (order_item_oi_no_SEQ.NEXTVAL, 1, 1, 2);
INSERT INTO order_item (oi_no, oi_qty, o_no, p_no)
VALUES (order_item_oi_no_SEQ.NEXTVAL, 1, 2, 3);

-- DELIVERY (배송 상태)
INSERT INTO delivery (d_no, d_date, o_no, di_no)
VALUES (delivery_d_no_SEQ.NEXTVAL, SYSDATE, 1, 1);
INSERT INTO delivery (d_no, d_date, o_no, di_no)
VALUES (delivery_d_no_SEQ.NEXTVAL, SYSDATE, 2, 2);

-- REVIEW (리뷰)
INSERT INTO review (re_no, re_name, re_content, re_rating, p_no)
VALUES (review_re_no_SEQ.NEXTVAL, '장재혁', '재질이 부드럽고 편해요.', 5, 1);
INSERT INTO review (re_no, re_name, re_content, re_rating, p_no)
VALUES (review_re_no_SEQ.NEXTVAL, '장동건', '디자인이 깔끔하고 예뻐요!', 4, 3);
INSERT INTO review (re_no, re_name, re_content, re_rating, p_no)
VALUES (review_re_no_SEQ.NEXTVAL, '장혁', '배터리 오래가고 음질 좋아요.', 5, 4);

-- 커밋
COMMIT;

-- ======================================
-- ✅ SAMPLE DATA INSERT 완료
-- ======================================
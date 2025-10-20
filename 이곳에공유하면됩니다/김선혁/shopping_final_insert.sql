
--user
INSERT INTO userinfo VALUES ('sonyfan01', 'pass1234', 'Jisoo Kim', '1990-05-12', '01012345678', 'F');
INSERT INTO userinfo VALUES ('gamer22', 'gamerpass', 'Minho Lee', '1988-11-30', '01087654321', 'M');
INSERT INTO userinfo VALUES ('cameraPro', 'cam2025!', 'Sora Choi', '1995-04-22', '01022334455', 'F');
INSERT INTO userinfo VALUES ('techlover', 'sony4life', 'Donghyun Park', '1985-08-10', '01099887766', 'M');

--category
INSERT INTO category VALUES (category_cg_no_SEQ.nextval, '게임기기');
INSERT INTO category VALUES (category_cg_no_SEQ.nextval, '이어폰');
INSERT INTO category VALUES (category_cg_no_SEQ.nextval, '카메라');
INSERT INTO category VALUES (category_cg_no_SEQ.nextval, '오디오');

--product
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PlayStation 5', 699000, 'ps5.jpg', '최신형 콘솔 게임기', 100, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'WH-1000XM5', 449000, 'xm5.jpg', '노이즈 캔슬링 무선 헤드폰', 200, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'Alpha 7 IV', 2990000, 'a7iv.jpg', '풀프레임 미러리스 카메라', 50, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BRAVIA OLED TV 55"', 1790000, 'bravia.jpg', '55인치 OLED 스마트 TV', 30, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PlayStation 5', 699000, 'ps5.jpg', '최신형 콘솔 게임기', 100, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'WH-1000XM5', 449000, 'xm5.jpg', '노이즈 캔슬링 무선 헤드폰', 200, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'Alpha 7 IV', 2990000, 'a7iv.jpg', '풀프레임 미러리스 카메라', 50,1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BRAVIA OLED TV 55"', 1790000, 'bravia.jpg', '55인치 OLED 스마트 TV', 30, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PlayStation 5', 699000, 'ps5.jpg', '최신형 콘솔 게임기', 100, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'WH-1000XM5', 449000, 'xm5.jpg', '노이즈 캔슬링 무선 헤드폰', 200, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'Alpha 7 IV', 2990000, 'a7iv.jpg', '풀프레임 미러리스 카메라', 50, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BRAVIA OLED TV 55"', 1790000, 'bravia.jpg', '55인치 OLED 스마트 TV', 30, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PlayStation 5', 699000, 'ps5.jpg', '최신형 콘솔 게임기', 100, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'WH-1000XM5', 449000, 'xm5.jpg', '노이즈 캔슬링 무선 헤드폰', 200, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'Alpha 7 IV', 2990000, 'a7iv.jpg', '풀프레임 미러리스 카메라', 50, 1);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BRAVIA OLED TV 55"', 1790000, 'bravia.jpg', '55인치 OLED 스마트 TV', 30, 1);

--product_option
INSERT INTO product_option VALUES (product_option_p_option_SEQ.nextval, '디스크 버전', '화이트', NULL, NULL, 1);
INSERT INTO product_option VALUES (product_option_p_option_SEQ.nextval, '디지털 버전', '화이트', NULL, NULL, 1);
INSERT INTO product_option VALUES (product_option_p_option_SEQ.nextval, '블랙', '무광', '하드 케이스 포함', NULL, 2);
INSERT INTO product_option VALUES (product_option_p_option_SEQ.nextval, '실버', '유광', '파우치 포함', NULL, 2);

--cart
INSERT INTO cart VALUES (cart_c_no_SEQ.nextval, 1, 1, 'sonyfan01');
INSERT INTO cart VALUES (cart_c_no_SEQ.nextval, 2, 2, 'gamer22');
INSERT INTO cart VALUES (cart_c_no_SEQ.nextval, 3, 1, 'cameraPro');
INSERT INTO cart VALUES (cart_c_no_SEQ.nextval, 4, 1, 'techlover');

--orders
INSERT INTO orders VALUES (orders_o_no_SEQ.nextval, 'PS5 구매', TO_DATE('2025-10-01', 'YYYY-MM-DD'), 699000, 'sonyfan01', '서울 강남구 역삼동 123');
INSERT INTO orders VALUES (orders_o_no_SEQ.nextval, '헤드폰 구매', TO_DATE('2025-10-03', 'YYYY-MM-DD'), 898000, 'gamer22', '부산 해운대구 센텀동 456');
INSERT INTO orders VALUES (orders_o_no_SEQ.nextval, '카메라 주문', TO_DATE('2025-10-05', 'YYYY-MM-DD'), 2990000, 'cameraPro', '대구 수성구 만촌동 789');
INSERT INTO orders VALUES (orders_o_no_SEQ.nextval, 'OLED TV 주문', TO_DATE('2025-10-07', 'YYYY-MM-DD'), 1790000, 'techlover', '광주 북구 용봉동 101');

--order-item
INSERT INTO order_item VALUES (order_item_oi_no_SEQ.nextval, 1, 1, 1);
INSERT INTO order_item VALUES (order_item_oi_no_SEQ.nextval, 2, 2, 2);
INSERT INTO order_item VALUES (order_item_oi_no_SEQ.nextval, 1, 3, 3);
INSERT INTO order_item VALUES (order_item_oi_no_SEQ.nextval, 1, 4, 4);

--delivery_info
INSERT INTO delivery_info VALUES (delivery_info_di_no_SEQ.nextval, '서울 강남구', 'Jisoo Kim', '01012345678', '서울 강남구 역삼로 101', '부재 시 경비실에 맡겨주세요');
INSERT INTO delivery_info VALUES (delivery_info_di_no_SEQ.nextval, '부산 해운대구', 'Minho Lee', '01087654321', '부산 해운대구 센텀1로 202', '현관 앞에 놓아주세요');
INSERT INTO delivery_info VALUES (delivery_info_di_no_SEQ.nextval, '대구 수성구', 'Sora Choi', '01022334455', '대구 수성구 달구벌대로 300', '카메라 충격 주의');
INSERT INTO delivery_info VALUES (delivery_info_di_no_SEQ.nextval, '광주 북구', 'Donghyun Park', '01099887766', '광주 북구 우치로 400', '엘리베이터 없음, 연락 주세요');

--delivery
INSERT INTO delivery VALUES (delivery_d_no_SEQ.nextval, TO_DATE('2025-10-02', 'YYYY-MM-DD'), 1, 1);
INSERT INTO delivery VALUES (delivery_d_no_SEQ.nextval, TO_DATE('2025-10-04', 'YYYY-MM-DD'), 2, 2);
INSERT INTO delivery VALUES (delivery_d_no_SEQ.nextval, TO_DATE('2025-10-06', 'YYYY-MM-DD'), 3, 3);
INSERT INTO delivery VALUES (delivery_d_no_SEQ.nextval, TO_DATE('2025-10-08', 'YYYY-MM-DD'), 4, 4);

--review
INSERT INTO review VALUES (review_re_no_SEQ.nextval, 'Jisoo Kim', '플스5 진짜 좋아요. 빠른 배송 감사합니다!', 5, 1);
INSERT INTO review VALUES (review_re_no_SEQ.nextval, 'Minho Lee', 'XM5 헤드폰 정말 만족스럽습니다.', 5, 2);
INSERT INTO review VALUES (review_re_no_SEQ.nextval, 'Sora Choi', 'A7 IV는 전문가용으로 최고네요.', 4, 3);
INSERT INTO review VALUES (review_re_no_SEQ.nextval, 'Sora Choa', 'A7 IV는 뭐 이딴게 다있어.', 4, 1);

INSERT INTO review VALUES (review_re_no_SEQ.nextval, 'Donghyun Park', 'BRAVIA OLED 화질 끝내줍니다!', 5, 4);

--user
INSERT INTO userinfo VALUES ('sonyfan01', 'pass1234', 'Jisoo Kim', '1990-05-12', '01012345678', 'F');
INSERT INTO userinfo VALUES ('gamer22', 'gamerpass', 'Minho Lee', '1988-11-30', '01087654321', 'M');
INSERT INTO userinfo VALUES ('cameraPro', 'cam2025!', 'Sora Choi', '1995-04-22', '01022334455', 'F');
INSERT INTO userinfo VALUES ('techlover', 'sony4life', 'Donghyun Park', '1985-08-10', '01099887766', 'M');

--category
INSERT INTO category VALUES (1, '게임기기');
INSERT INTO category VALUES (2, '이어폰');
INSERT INTO category VALUES (3, '카메라');
INSERT INTO category VALUES (4, '오디오');

--product
INSERT INTO product VALUES (1001, 'PlayStation 5', 699000, 'ps5.jpg', '최신형 콘솔 게임기', 100, 1);
INSERT INTO product VALUES (1002, 'WH-1000XM5', 449000, 'xm5.jpg', '노이즈 캔슬링 무선 헤드폰', 200, 2);
INSERT INTO product VALUES (1003, 'Alpha 7 IV', 2990000, 'a7iv.jpg', '풀프레임 미러리스 카메라', 50, 3);
INSERT INTO product VALUES (1004, 'BRAVIA OLED TV 55"', 1790000, 'bravia.jpg', '55인치 OLED 스마트 TV', 30, 4);

--product_option
INSERT INTO product_option VALUES (1, '디스크 버전', '화이트', NULL, NULL, 1001);
INSERT INTO product_option VALUES (2, '디지털 버전', '화이트', NULL, NULL, 1001);
INSERT INTO product_option VALUES (3, '블랙', '무광', '하드 케이스 포함', NULL, 1002);
INSERT INTO product_option VALUES (4, '실버', '유광', '파우치 포함', NULL, 1002);

--cart
INSERT INTO cart VALUES (1, 1001, 1, 'sonyfan01');
INSERT INTO cart VALUES (2, 1002, 2, 'gamer22');
INSERT INTO cart VALUES (3, 1003, 1, 'cameraPro');
INSERT INTO cart VALUES (4, 1004, 1, 'techlover');

--orders
INSERT INTO orders VALUES (5001, 'PS5 구매', TO_DATE('2025-10-01', 'YYYY-MM-DD'), 699000, 'sonyfan01', '서울 강남구 역삼동 123');
INSERT INTO orders VALUES (5002, '헤드폰 구매', TO_DATE('2025-10-03', 'YYYY-MM-DD'), 898000, 'gamer22', '부산 해운대구 센텀동 456');
INSERT INTO orders VALUES (5003, '카메라 주문', TO_DATE('2025-10-05', 'YYYY-MM-DD'), 2990000, 'cameraPro', '대구 수성구 만촌동 789');
INSERT INTO orders VALUES (5004, 'OLED TV 주문', TO_DATE('2025-10-07', 'YYYY-MM-DD'), 1790000, 'techlover', '광주 북구 용봉동 101');

--order-item
INSERT INTO order_item VALUES (1, 1, 5001, 1001);
INSERT INTO order_item VALUES (2, 2, 5002, 1002);
INSERT INTO order_item VALUES (3, 1, 5003, 1003);
INSERT INTO order_item VALUES (4, 1, 5004, 1004);

--delivery_info
INSERT INTO delivery_info VALUES (1, '서울 강남구', 'Jisoo Kim', '01012345678', '서울 강남구 역삼로 101', '부재 시 경비실에 맡겨주세요');
INSERT INTO delivery_info VALUES (2, '부산 해운대구', 'Minho Lee', '01087654321', '부산 해운대구 센텀1로 202', '현관 앞에 놓아주세요');
INSERT INTO delivery_info VALUES (3, '대구 수성구', 'Sora Choi', '01022334455', '대구 수성구 달구벌대로 300', '카메라 충격 주의');
INSERT INTO delivery_info VALUES (4, '광주 북구', 'Donghyun Park', '01099887766', '광주 북구 우치로 400', '엘리베이터 없음, 연락 주세요');

--delivery
INSERT INTO delivery VALUES (3001, TO_DATE('2025-10-02', 'YYYY-MM-DD'), 5001, 1);
INSERT INTO delivery VALUES (3002, TO_DATE('2025-10-04', 'YYYY-MM-DD'), 5002, 2);
INSERT INTO delivery VALUES (3003, TO_DATE('2025-10-06', 'YYYY-MM-DD'), 5003, 3);
INSERT INTO delivery VALUES (3004, TO_DATE('2025-10-08', 'YYYY-MM-DD'), 5004, 4);

--review
INSERT INTO review VALUES (1, 'Jisoo Kim', '플스5 진짜 좋아요. 빠른 배송 감사합니다!', 5, 1001);
INSERT INTO review VALUES (2, 'Minho Lee', 'XM5 헤드폰 정말 만족스럽습니다.', 5, 1002);
INSERT INTO review VALUES (3, 'Sora Choi', 'A7 IV는 전문가용으로 최고네요.', 4, 1003);
INSERT INTO review VALUES (4, 'Donghyun Park', 'BRAVIA OLED 화질 끝내줍니다!', 5, 1004);
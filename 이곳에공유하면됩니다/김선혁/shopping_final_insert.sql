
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
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PlayStation 5', 699000, 'ps5.png', 'ps5.jpg', 100, 1);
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




-- 네온포켓
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 프로', 299000, '레온 포켓 프로.png', '레온 포켓 프로.jpg', 100, 6);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 5', 199000, '레온 포켓 5.png', '레온 포켓 5.jpg', 100, 6);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 5 넥벤드 Small', 20000, '레온 포켓 5 넥벤드 Small.png', '레온 포켓 5 넥벤드 Small.jpg', 100, 6);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 프로 넥벤드', 20000, '레온 포켓 프로 넥벤드.png', '레온 포켓 프로 넥벤드.jpg', 100, 6);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 프로 케이스', 30000, '레온 포켓 프로 케이스.png', '레온 포켓 프로 케이스.jpg', 100, 6);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '레온 포켓 5 케이스', 30000, '레온 포켓 5 케이스.png', '레온 포켓 5 케이스.jpg', 100, 6);

--엑세서리

INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LCS-U30/B', 39000, 'LCS-U30/B.png', 'LCS-U30/B.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NP-FV70A', 99000, 'NP-FV70A.png', 'NP-FV70A.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LCS-SL20/B', 49000, 'LCS-SL20/B.png', 'LCS-SL20/B.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LCS-U11', 19000, 'LCS-U11.png', 'LCS-U11.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LCS-U21', 29000, 'LCS-U21.png', 'LCS-U21.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ECM-GZ1M', 29000, 'ECM-GZ1M.png', 'ECM-GZ1M.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ACC-TRBX', 89000, 'ACC-TRBX.png', 'ACC-TRBX.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ACC-TRDCX', 75000, 'ACC-TRDCX.png', 'ACC-TRDCX.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NP-FW50', 75000, 'NP-FW50.png', 'NP-FW50.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ACC-TRW', 109000, 'ACC-TRW.png', 'ACC-TRW.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NP-FV100A', 179000, 'NP-FV100A.png', 'NP-FV100A.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'CLM-FHD5', 679000, 'CLM-FHD5.png', 'CLM-FHD5.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NP-BX1', 65000, 'NP-BX1.png', 'NP-BX1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M64', 79000, 'SF-M64.png', 'SF-M64.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M128', 129000, 'SF-M128.png', 'SF-M128.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BC-TRW', 55000, 'BC-TRW.png', 'BC-TRW.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LSC-SL10', 29000, 'LSC-SL10.png', 'LSC-SL10.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BC-TRX', 65000, 'BC-TRX.png', 'BC-TRX.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BC-TRV', 75000, 'BC-TRV.png', 'BC-TRV.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'MRW-S1', 79900, 'MRW-S1.png', 'MRW-S1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NP-FZ100', 85000, 'NP-FZ100.png', 'NP-FZ100.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'BC-QZ1', 99000, 'BC-QZ1.png', 'BC-QZ1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'NPA-MQZ1K', 469000, 'NPA-MQZ1K.png', 'NPA-MQZ1K.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PCK-LG1', 36000, 'PCK-LG1.png', 'PCK-LG1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VG-C3EM', 399000, 'VG-C3EM.png', 'VG-C3EM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-G64T', 209000, 'SF-G64T.png', 'SF-G64T.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-G128T', 289000, 'SF-G128T.png', 'SF-G128T.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VG-C4EM', 449000, 'VG-C4EM.png', 'VG-C4EM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ECM-B1M', 429000, 'ECM-B1M.png', 'ECM-B1M.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-E256', 179000, 'SF-E256.png', 'SF-E256.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M256', 189000, 'SF-M256.png', 'SF-M256.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'XLR-K3M', 699000, 'XLR-K3M.png', 'XLR-K3M.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M64T', 99000, 'SF-M64T.png', 'SF-M64T.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M128T', 149000, 'SF-M128T.png', 'SF-M128T.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'SF-M256T', 229000, 'SF-M256T.png', 'SF-M256T.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'MRW-G1', 137900, 'MRW-G1.png', 'MRW-G1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'LA-EA5', 299000, 'LA-EA5.png', 'LA-EA5.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ECM-LV1', 32000, 'ECM-LV1.png', 'ECM-LV1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ECM-W2BT', 269000, 'ECM-W2BT.png', 'ECM-W2BT.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'PCK-LG2', 39000, 'PCK-LG2.png', 'PCK-LG2.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'HVL-F60RM2', 649000, 'HVL-F60RM2.png', 'HVL-F60RM2.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-55MPAM', 79000, 'VF-55MPAM.png', 'VF-55MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-62MPAM', 89000, 'VF-62MPAM.png', 'VF-62MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-49MPAM', 69000, 'VF-49MPAM.png', 'VF-49MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-67MPAM', 99000, 'VF-67MPAM.png', 'VF-67MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-72MPAM', 109000, 'VF-72MPAM.png', 'VF-72MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-77MPAM', 119000, 'VF-77MPAM.png', 'VF-77MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'VF-82MPAM', 159000, 'VF-82MPAM.png', 'VF-82MPAM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'UWP-D21', 850000, 'UWP-D21.png', 'UWP-D21.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'UWP-D27', 2200000, 'UWP-D27.png', 'UWP-D27.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ECM-G1', 179000, 'ECM-G1.png', 'ECM-G1.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '셀프수리키트 2470GMZ', 7000, '셀프수리키트 2470GMZ.png', '셀프수리키트 2470GMZ.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, '셀프수리키트 2470GMF', 7000, '셀프수리키트 2470GMF.png', '셀프수리키트 2470GMF.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ALC-B1EM', 8000, 'ALC-B1EM.png', 'ALC-B1EM.jpg', 100, 7);
INSERT INTO product VALUES (product_p_no_SEQ.nextval, 'ALC-F405S', 12000, 'ALC-F405S.png', 'ALC-F405S.jpg', 100, 7);
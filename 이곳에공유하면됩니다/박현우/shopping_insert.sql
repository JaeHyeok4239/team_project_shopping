/**********************member insert************************/
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('hw9106','1234','박현우1','1995.06.15','010-7176-0282','남');
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('hw9106@naver.com','1234','박현우2','1995.06.15','010-7176-0282','남');
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('hw910615@naver.com','1234','박현우3','1995.06.15','010-7176-0282','남');
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('tjdtjq23456@naver.com','1674','박성서23','1967.06.15','010-7176-2882','남');


insert into category values(1,'오디오');

insert into category values(category_cg_no_SEQ.NEXTVAL,'카메라');
insert into category values(category_cg_no_SEQ.NEXTVAL,'악세사리');
insert into category values(category_cg_no_SEQ.NEXTVAL,'게이밍');

insert into PRODUCT_OPTION values(product_option_p_option_SEQ.NEXTVAL,1,2,3,4,NULL);


/**********************product insert************************/
insert into PRODUCT values(product_p_no_SEQ.NEXTVAL,'비글', 550000, 'bigle.png','기타 상세 정보 등...', 100,NULL);
insert into product values(product_p_no_SEQ.nextval, '비글', 550000, 'bigle.png','기타 상세 정보 등...', 100, 1);
insert into product values(product_p_no_SEQ.nextval, '달마시안', 500000, 'dalma.jpg','기타 상세 정보 등...', 200,2);
insert into product values(product_p_no_SEQ.nextval, '퍼그', 400000, 'pug.jpg','기타 상세 정보 등...', 300,3);
insert into product values(product_p_no_SEQ.nextval, '페키니즈', 450000, 'pekiniz.png','기타 상세 정보 등...',400,4);
insert into product values(product_p_no_SEQ.nextval, '포메라니안', 800000, 'pomeranian.jpg','기타 상세 정보 등...', 500,1);
insert into product values(product_p_no_SEQ.nextval, '샤페이', 700000, 'shaipei.jpg','기타 상세 정보 등...', 0,1);
insert into product values(product_p_no_SEQ.nextval, '닥스훈트', 800000, 'dachshund.jpg','기타 상세 정보 등...', 300,1);
insert into product values(product_p_no_SEQ.nextval, '사모예드', 800000, 'samoyed.jpg','기타 상세 정보 등...', 100,1);


/**********************cart insert************************/
--guard1님이 1번2개,3번1개,7번3개 제품담기 
insert into cart(c_no,user_Id,p_no,c_qty) values(cart_c_no_SEQ.nextval,'hw9106',4,2); 
insert into cart(c_no,user_Id,p_no,c_qty) values(cart_c_no_SEQ.nextval,'hw9106',3,1); 
insert into cart(c_no,user_Id,p_no,c_qty) values(cart_c_no_SEQ.nextval,'hw9106',7,3); 


/**********************orders insert************************/
--guard1
--제품상세보기에서주문
insert into orders(o_no,o_desc,o_date,o_price,di_no,user_id,c_no) values (orders_o_no_SEQ.nextval,'비글외0종',sysdate,550000,NULL,'hw9106',4);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,1);
--카트에서주문
insert into orders(o_no,o_desc,o_date,o_price,di_no,user_id,c_no) values (orders_o_no_SEQ.nextval,'비글외2종',sysdate,180000,NULL,'hw9106',5);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,1);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,2);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,3);



commit;




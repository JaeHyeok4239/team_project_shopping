/******member insert******/
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('goguma@naver.com','1357','김지연','1995-03-20','010-1234-1111','여');
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('potato@naver.com','2468','김연준','1987-07-15','010-7585-0715','남');
insert into userinfo(user_id,password,name,birth,phone_no,gender) values('carrot@naver.com','3690','정예인','1998-06-04','010-3456-2222','여');


/******product insert******/
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt) values(product_p_no_SEQ.nextval,'camera',10000,'camera.png','카메라',3);
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt) values(product_p_no_SEQ.nextval,'earphone',2000,'earphone.png','이어폰',3);
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt) values(product_p_no_SEQ.nextval,'hearset',3000,'headset.png','헤드셋',3);


/******cart insert******/
insert into cart(cart_no,user_id,p_no,cart_qty) values(cart_cart_no_seq.nextval,'goguma@naver.com',1,1); 
insert into cart(cart_no,user_id,p_no,cart_qty) values(cart_cart_no_seq.nextval,'goguma@naver.com',3,1); 
insert into cart(cart_no,user_id,p_no,cart_qty) values(cart_cart_no_seq.nextval,'goguma@naver.com',2,3); 


/******orders insert******/
insert into orders(o_no,o_desc,o_date,o_price,userid) values (orders_o_no_SEQ.nextval,'카메라 외 2종',sysdate,10000,'goguma@naver.com');
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,1);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,2);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,3);


commit;



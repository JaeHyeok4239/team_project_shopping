--userid, password, name, birth,phone_no,gender

--userinfo 
insert into userinfo(user_id,password,name,birth,phone_no,gender) 
            values('rlatjsgur','1111','김선혁','960322','010-3333-4444','남');
            
insert into userinfo(user_id,password,name,birth,phone_no,gender)
            values('dltjsrud','2222','이선경','760322','010-2222-3333','여');
         

insert into userinfo(user_id,password,name,birth,phone_no,gender)
            values('dhgusrud','3333','오현경','870321','010-2222-3333','여');
            
--product(p_no, p_name, p_price, p_image, p_desc, p_cnt, p_option, category_no )
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt,cg_no) values(product_p_no_SEQ.nextval,'canon',1000,'canon.png','카메라입니다.',3,1);
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt,cg_no) values(product_p_no_SEQ.nextval,'earphone',2000,'earphone.png','이어폰입니다.',4,2);
insert into product(p_no,p_name,p_price,p_image,p_desc,p_cnt,cg_no) values(product_p_no_SEQ.nextval,'headset',3000,'headset.png','헤드셋입니다.',5,3);



--category(category_no,category_name)
insert into category values(category_cg_no_SEQ.nextval,'카메라');
insert into category values(category_cg_no_SEQ.nextval,'이어폰');
insert into category values(category_cg_no_SEQ.nextval,'헤드셋');

--review(review_no, review_name, review_content, review_rating, p_no)
insert into review(re_no,re_name,re_content,re_rating,p_no) values (review_re_no_SEQ.nextval, '김선혁','좋아요',4,3);
insert into review(re_no,re_name,re_content,re_rating,p_no) values (review_re_no_SEQ.nextval, '김덕수','좋습니다',5,2);


--product_option
insert into product_option values(product_option_p_option_SEQ.nextval,'검정','빨강','노랑','흰색',1);
insert into product_option values(product_option_p_option_SEQ.nextval,2,'1000사이즈','500사이즈','100사이즈',2);
insert into product_option values(product_option_p_option_SEQ.nextval,3,'고성능','중간성능','작은성능',3);

--cart
insert into cart(c_no,p_no,c_qty,user_id) values(cart_c_no_SEQ.nextval,1,1,'rlatjsgur');
insert into cart(c_no,p_no,c_qty,user_id) values(cart_c_no_SEQ.nextval,2,2,'dltjsrud');
insert into cart(c_no,p_no,c_qty,user_id) values(cart_c_no_SEQ.nextval,3,3,'dhgusrud');

--orders
insert into orders values(orders_o_no_SEQ.nextval,'구매합니다.',sysdate,13000,'rlatjsgur');
insert into orders values(orders_o_no_SEQ.nextval,'구매합니다.',sysdate,13000,'dltjsrud');
insert into orders values(orders_o_no_SEQ.nextval,'구매합니다.',sysdate,13000,'dhgusrud');

--order_item
insert into order_item values(order_item_oi_no_SEQ.nextval,2,1,1);
insert into order_item values(order_item_oi_no_SEQ.nextval,3,2,3);

--delivery_info
insert into delivery_info values(delivery_info_di_no_SEQ.nextval,'보내는곳','김철민','010-1111-2222','받는곳','조심히 부탁드립니다.');
insert into delivery_info values(delivery_info_di_no_SEQ.nextval,'보내는곳','김민철','010-3333-2222','받는곳','경비실에 부탁드립니다.');

--delivery
insert into delivery values(delivery_d_no_SEQ.nextval,sysdate,1,1);
insert into delivery values(delivery_d_no_SEQ.nextval,sysdate,2,2);


/**********************member insert************************/
insert into userinfo(user_id,password,name,birth, phone_no, gender) values('guard1','1111','고양이','1111/11/11', '010-1111-1111', '남');
insert into userinfo(user_id,password,name,birth, phone_no, gender) values('guard2','2222','강아지','2222/22/22', '010-2222-2222', '남');
/**********************category insert************************/
insert into category(cg_no, cg_name) values(category_cg_no_SEQ.nextval, '반려묘');
insert into category(cg_no, cg_name) values(category_cg_no_SEQ.nextval, '반려견');
/**********************product insert************************/

insert into product values(product_p_no_SEQ.nextval, '먼치킨', 3330000, 'cat.png','기타 상세', 0, 1);
insert into product values(product_p_no_SEQ.nextval, '비글', 550000, 'bigle.png','기타 상세 정보 등...', 0, 1);

/**********************product option insert************************/

insert into product_option values(product_option_p_option_SEQ.nextval, 1, 1, 1, 1, 1);
insert into product_option values(product_option_p_option_SEQ.nextval, 2, 2, 2, 2, 2);

/**********************cart insert************************/

insert into cart(c_no, p_no, c_qty, user_id) values(cart_c_no_seq.nextval, 1, 2, 'guard1');
insert into cart(c_no, p_no, c_qty, user_id) values(cart_c_no_seq.nextval, 2, 1, 'guard1');
insert into cart(c_no, p_no, c_qty, user_id) values(cart_c_no_seq.nextval, 1, 2, 'guard2');
insert into cart(c_no, p_no, c_qty, user_id) values(cart_c_no_seq.nextval, 2, 1, 'guard2');

/**********************orders insert************************/

insert into orders(o_no, o_desc, o_date, o_price, user_id) values(orders_o_no_SEQ.nextval, '먼치킨외0종', sysdate, 3330000, 'guard1');``
insert into orders(o_no, o_desc, o_date, o_price, user_id) values(orders_o_no_SEQ.nextval, '비글외0종', sysdate, 550000, 'guard1');

/**********************order_item insert************************/
insert into order_item(oi_no, oi_qty, o_no, p_no) values(order_item_oi_no_SEQ.nextval, 1, 1, 1);
insert into order_item(oi_no, oi_qty, o_no, p_no) values(order_item_oi_no_SEQ.nextval, 2, 2, 2);

/**********************delivery info insert************************/
insert into delivery_info(di_no, di_place, di_name, di_phone, di_address, di_comment) values(delivery_info_di_no_SEQ.nextval, '고양시', '고양', '010-1111-1111', '고양', '고양');
insert into delivery_info(di_no, di_place, di_name, di_phone, di_address, di_comment) values(delivery_info_di_no_SEQ.nextval, '강아지', '고양', '010-2222-2222', '고양', '고양');

/**********************delivery insert************************/
insert into delivery(d_no, d_date, o_no, di_no) values(delivery_d_no_SEQ.nextval, sysdate, 1, 1);
insert into delivery(d_no, d_date, o_no, di_no) values(delivery_d_no_SEQ.nextval, sysdate, 2, 2);

/**********************review insert************************/
insert into review(re_no, re_name, re_content, re_rating, p_no) values(review_re_no_SEQ.nextval, '고양이', '등록', 1, 1);
insert into review(re_no, re_name, re_content, re_rating, p_no) values(review_re_no_SEQ.nextval, '강아지', '등록', 2, 2);

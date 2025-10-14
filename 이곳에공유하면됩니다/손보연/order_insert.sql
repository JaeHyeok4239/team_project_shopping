insert into orders(o_no,o_desc,o_date,o_price,user_id,c_no) values (orders_o_no_SEQ.nextval,'비글외0종',sysdate,550000,'hw9106',1);
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,1,orders_o_no_SEQ.currval,1);
commit; 
select * from cart;
insert into delivery_info(di_no,di_place,di_name,di_phone,di_address,di_comment) 
values (delivery_info_di_no_SEQ.nextval, '배송지명','수령인이름','123-1234','주소지','문앞배송');
commit;
insert into delivery_info(di_no,di_place,di_name,di_phone,di_address,di_comment) 
values (delivery_info_di_no_SEQ.nextval, '배송지명1','수령인이름1','123-1234','주소지1','총알배송');


insert into delivery(d_no ,d_date,o_no,di_no) values
(delivery_d_no_SEQ.nextval, sysdate,1 ,1);
commit;
select * from orders;
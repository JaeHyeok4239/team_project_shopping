--/order_create_form.jsp
--cartService.getCartItemByUserId(sUserId);
select c.*,p.* from cart c join product p on c.p_no=p.p_no where user_id='hw9106';
--cartService.getCartItemByCartNo(cart_no);
select * from cart c join product p on c.p_no=p.p_no where c_no=1;
-- productService.productDetail(Integer.parseInt(p_noStr));
select * from product where p_no=4;
----/order_create_action.jsp
--orderService.create(order)
--//orderMapper.insert(order);
select orders_o_no_SEQ.nextval from dual;
insert into orders(o_no,o_desc,o_date,o_price,user_id,c_no) values (orders_o_no_SEQ.nextval,'핸드폰',sysdate,43000,'hw9106',3);
commit;
--//orderMapper.insertOrderItem(orderItem)
insert into order_item(oi_no,oi_qty,o_no,p_no) values(order_item_oi_no_SEQ.nextval,2,3,4);
commit;
--//생성예정

delete from cart where c_no=1;
delete from cart where user_id='hw9106';

--List<Order> orderList = orderService.orderList(sUserId);
select * from orders where user_id='hw9106';
--order_delete_all_action.jsp
--//orderService.delete(sUserId);
delete from orders where  user_id='hw9106';
--order_detail.jsp
--orderService.orderWithOrderItem(Integer.parseInt(o_noStr))
select * from orders o join order_item oi on o.o_no=oi.o_no  join  product p on oi.p_no=p.p_no where  o.o_no = 3;
--order_delete_action.jsp
--//orderService.deleteByOrderNo(Integer.parseInt(o_noStr));
delete from orders where o_no=3;

select * from order_item;
select * from orders;
select * from cart;
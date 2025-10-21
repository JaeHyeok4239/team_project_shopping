package com.itwill.shopping.mapper;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.ResultMap;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.SelectKey;
import org.apache.ibatis.annotations.Update;

import com.itwill.shopping.delivery.Delivery;
import com.itwill.shopping.delivery.DeliveryInfo;

public interface DeliveryMapper {
	@ResultMap("deliveryResultMap")
	@Select("select d.*, di.*, o.* from delivery d\r\n"
			+ "join delivery_info di \r\n"
			+ "on d.di_no = di.di_no\r\n"
			+ "join orders o\r\n"
			+ "on o.o_no = d.o_no \r\n"
			+ "where d.o_no=#{o_no}")
	Delivery findDeliveryByOrderNo(int o_no) throws Exception;

	@Insert("insert into delivery_info(di_no, di_place, di_name, di_phone, di_address1, di_address2, di_comment, user_id)\r\n"
			+ "values(#{di_no}, #{di_place}, #{di_name},#{di_phone},#{di_address1},#{di_address2},#{di_comment},#{user_id})")
	@SelectKey(before = true,keyProperty ="di_no",statement = "select orders_o_no_SEQ.nextval from dual",resultType = Integer.class)
	void insertDeliveryInfo(DeliveryInfo deliveryInfo);

	@Insert("insert into delivery(d_no, d_date, o_no, di_no)\r\n"
			+ "values(#{d_no}, sysdate, #{o_no},#{di_no})")
	@SelectKey(before = true,keyProperty ="d_no",statement = "select delivery_d_no_SEQ.nextval from dual",resultType = Integer.class)
	void insertDelivery(Delivery delivery);

	@Update("update delivery set di_no = #{di_no} where o_no = #{o_no}")
	int updateDelivery(Delivery delivery);

	@Update("update delivery_info set di_place = #{di_place}, di_name=#{di_name}, di_phone=#{di_phone}, \r\n"
			+ "                       di_address1=#{di_address1}, di_address2=#{di_address2}, di_comment=#{di_comment}\r\n"
			+ "where di_no = #{di_no}")
	int updateDeliveryInfo(DeliveryInfo deliveryInfo);
}

package com.itwill.shopping.mapper;

import org.apache.ibatis.annotations.ResultMap;
import org.apache.ibatis.annotations.Select;

import com.itwill.shopping.delivery.Delivery;

public interface DeliveryMapper {
	@ResultMap("deliveryResultMap")
	@Select("select d.*, di.*, o.* from delivery d\r\n"
			+ "join delivery_info di \r\n"
			+ "on d.di_no = di.di_no\r\n"
			+ "join orders o\r\n"
			+ "on o.o_no = d.o_no \r\n"
			+ "where d.o_no=#{o_no}")
	Delivery findDeliveryByOrderNo(int o_no) throws Exception;
}

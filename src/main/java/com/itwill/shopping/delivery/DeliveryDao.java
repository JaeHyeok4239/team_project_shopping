package com.itwill.shopping.delivery;



public interface DeliveryDao {
	//배달정보 가져오기
	Delivery findDeliveryByOrderNo(int o_no) throws Exception;
}

package com.itwill.shopping.delivery;

public interface DeliveryDao {
	//배송지정보 가져오기
	Delivery findDeliveryByOrderNo(int o_no) throws Exception;

	
	//배송지 입력
	DeliveryInfo insertDeliveryInfo(DeliveryInfo deliveryInfo) throws Exception;
	

	//주문항목과 배송지항목 매핑 
	int insertDelivery(Delivery delivery) throws Exception;
	
	int updateDelivery(Delivery delivery) throws Exception;
	
	int updateDeliveryInfo(DeliveryInfo deliveryInfo) throws Exception;
}

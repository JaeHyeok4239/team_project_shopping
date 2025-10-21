package com.itwill.shopping.delivery;

import com.itwill.shopping.order.Order;

public class DeliveryService {
	private DeliveryDao deliveryDao;
	
	public Delivery findDeliveryByOrderNo(int o_no)throws Exception{
		return deliveryDao.findDeliveryByOrderNo(o_no);
	}
}

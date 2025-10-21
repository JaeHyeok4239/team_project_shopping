package com.itwill.shopping.delivery;

public class DeliveryDaoMain {

	public static void main(String[] args) throws Exception {
		DeliveryDao deliveryDao = new DeliveryDaoImplMyBatis();
		System.out.println(deliveryDao.findDeliveryByOrderNo(1));
		

	}

}

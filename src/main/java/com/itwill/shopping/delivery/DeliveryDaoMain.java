package com.itwill.shopping.delivery;

public class DeliveryDaoMain {

	public static void main(String[] args) throws Exception {
		DeliveryDao deliveryDao = new DeliveryDaoImplMyBatis();

		System.out.println(deliveryDao.findDeliveryByOrderNo(1));
		/*
		//START :: 새로운 배송지 입력시 insert
		DeliveryInfo deliveryInfo = new DeliveryInfo();
		deliveryInfo.setDi_place("흠1");
		deliveryInfo.setDi_name("흠1");
		deliveryInfo.setDi_phone("흠-흠1");
		deliveryInfo.setDi_address1("흠1");
		deliveryInfo.setDi_address2("흠1");
		deliveryInfo.setDi_comment("흠1");
		deliveryInfo.setUser_id("1");
		deliveryInfo = deliveryDao.insertDeliveryInfo(deliveryInfo);
		System.out.println("제발 --" + deliveryInfo.getDi_no());
		//주문화면에서 새로 입력시엔 이 것도 같이
		Delivery delivery = new Delivery();
		delivery.setDi_no(deliveryInfo.getDi_no());
		delivery.setO_no(1);
		System.out.println(deliveryDao.insertDelivery(delivery));
		//END :: 새로운 배송지 입력시 insert

		//기존 배송지에서 선택한 배송지로 변경
		//Delivery delivery = new Delivery();
		delivery.setDi_no(18);
		delivery.setO_no(1);
		System.out.println(deliveryDao.updateDelivery(delivery));
		*/
		
		DeliveryInfo deliveryInfo = new DeliveryInfo();
		deliveryInfo.setDi_no(24);
		deliveryInfo.setDi_place("업뎃");
		deliveryInfo.setDi_name("업뎃");
		deliveryInfo.setDi_phone("업뎃");
		deliveryInfo.setDi_address1("업뎃");
		deliveryInfo.setDi_address2("업뎃");
		deliveryInfo.setDi_comment("업뎃");
		deliveryInfo.setUser_id("1");
		System.out.println(deliveryDao.updateDeliveryInfo(deliveryInfo));
	}

}

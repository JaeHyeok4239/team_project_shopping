package com.itwill.shopping.delivery;

import java.util.Date;
import java.util.List;

import com.itwill.shopping.order.Order;
import com.itwill.shopping.order.OrderItem;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class Delivery {
/*
 		d_no                          		NUMBER(10)		 NULL ,
		d_date                        		DATE		 NULL ,
		o_no                          		NUMBER(10)		 NULL ,
		di_no                         		NUMBER(10)		 NULL 
		
 */
	private int d_no;
	private Date d_date;
	private int o_no;
	private int di_no;
	
	private List<DeliveryInfo> deliveryInfoList;
	private List<Order> orderList;
}

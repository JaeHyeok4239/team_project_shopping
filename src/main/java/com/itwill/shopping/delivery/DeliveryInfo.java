package com.itwill.shopping.delivery;

import com.itwill.shopping.order.Order;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor

public class DeliveryInfo {
/*
CREATE TABLE delivery_info(
		di_no                         		NUMBER(10)		 NULL ,
		di_place                      		VARCHAR2(200)		 NULL ,
		di_name                       		VARCHAR2(100)		 NULL ,
		di_phone                      		VARCHAR2(100)		 NULL ,
		di_address1                    		VARCHAR2(200)		 NULL ,
        di_address2                    		VARCHAR2(200)		 NULL ,
		di_comment                    		VARCHAR2(1000)		 NULL ,
        user_id                       		VARCHAR2(100)		 NULL
);
 */
	private int di_no;
	private String di_place;
	private String di_name;
	private String di_phone;
	private String di_address1;
	private String di_address2;
	private String di_comment;
	private int o_no;
	private String user_id;
	
	private Order order ;
}

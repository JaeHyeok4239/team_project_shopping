package com.itwill.shopping.product_option;

import java.util.List;


public interface ProductOptionDao {
	/*
	 * selelctByPK : 상품번호로 검색
	 */
	ProductOption OptionfindByPrimaryKey(int p_no) throws Exception;

	/*
	 * selectAll : 상품전체검색
	 */
	List<ProductOption> OptionfindAll() throws Exception;

}

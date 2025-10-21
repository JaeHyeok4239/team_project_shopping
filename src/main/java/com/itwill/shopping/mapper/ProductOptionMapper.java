
package com.itwill.shopping.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import com.itwill.shopping.product_option.ProductOption;



public interface ProductOptionMapper {

	/*
	 * selelctByPK : 상품번호로 검색
	 */
	@Select("select * from product_option where p_no=#{p_no}")
	ProductOption OptionfindByPrimaryKey(@Param("p_no") int p_no) throws Exception;

	/*
	 * selectAll : 상품전체검색
	 */
	@Select("select * from product_option")
	List<ProductOption> OptionfindAll() throws Exception;
	
}

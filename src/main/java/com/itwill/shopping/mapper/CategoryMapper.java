
package com.itwill.shopping.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import com.itwill.shopping.category.Category;

public interface CategoryMapper {

	/*
	 * selelctByPK : 상품번호로 검색
	 */
	@Select("select * from category where cg_no=#{cg_no}")
	Category categoryByPrimaryKey(@Param("cg_no") int cg_no) throws Exception;

	/*
	 * selectAll : 상품전체검색
	 */
	@Select("select * from category")
	List<Category> categoryAll() throws Exception;

}

package com.itwill.shopping.category;

import java.util.List;


public interface CategoryDao {
	/*
	 * selelctByPK : 카테고리 1개 클릭 보기
	 */
	Category categoryByPrimaryKey(int cg_no) throws Exception;

	/*
	 * selectAll : 카테고리 전체 보기
	 */
	List<Category> categoryAll() throws Exception;
}

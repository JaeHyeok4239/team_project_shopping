package com.itwill.shopping.category;
/*
 * - 쇼핑몰 제품 업무(비즈니스로직,예외처리,트랜젝션,보안,로깅)을 수행하는 클래스
 * - UI(SWING,서블릿,JSP)에서 직접접근(메쏘드호출)하는 클래스(객체)
 * - Dao를 이용해서 데이타베이스를 조작작업(CRUD)하는 클래스
 */

import java.util.List;

public class CategoryService {
	private CategoryDao categoryDao;
	public CategoryService() throws Exception{
		//productDao=new ProductDaoImplJDBC();
		categoryDao=new CategoryDaoImplMyBatis();
	}
	/*
	 * 전체상품보기
	 */
	public List<Category> categoryList() throws Exception{
			return categoryDao.categoryAll();
	}
	/*
	 * 상품상세보기
	 */
	public Category categoryDetail(int cg_no) throws Exception{
		return categoryDao.categoryByPrimaryKey(cg_no);
	}
	
}



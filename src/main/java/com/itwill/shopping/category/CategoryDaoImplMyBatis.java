package com.itwill.shopping.category;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.sql.DataSource;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.shopping.mapper.CategoryMapper;
import com.itwill.shopping.mapper.ProductMapper;


/*
쇼핑몰에서 상품테이블과의 데이타베이스와의 작업을 전담하는 클래스
PRODUCT 테이블에 제품 검색 등의 작업을한다.
*/
public class CategoryDaoImplMyBatis implements CategoryDao {
	private SqlSessionFactory sqlSessionFactory;

	public CategoryDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}

	
	
	
	/*
	 * selelctByPK : 카테고리 1개 클릭 보기
	 */
	@Override
	public Category categoryByPrimaryKey(int cg_no) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		CategoryMapper categoryMapper=sqlSession.getMapper(CategoryMapper.class);
		Category category=categoryMapper.categoryByPrimaryKey(cg_no);
		sqlSession.close();
		return category;
	}

	/*
	 * selectAll : 카테고리 전체 보기
	 */
	@Override
	public List<Category> categoryAll() throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		CategoryMapper categoryMapper=sqlSession.getMapper(CategoryMapper.class);
		List<Category> categoryList=categoryMapper.categoryAll();
		return categoryList;
	}



}

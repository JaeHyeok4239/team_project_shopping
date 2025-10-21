package com.itwill.shopping.product_option;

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


import com.itwill.shopping.mapper.ProductOptionMapper;


/*
쇼핑몰에서 상품테이블과의 데이타베이스와의 작업을 전담하는 클래스
PRODUCT 테이블에 제품 검색 등의 작업을한다.
*/
public class ProductOptionDaoImplMyBatis implements ProductOptionDao {
	private SqlSessionFactory sqlSessionFactory;

	public ProductOptionDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}

	
	
	
	/*
	 * selelctByPK : 상품번호로 검색
	 */
	@Override
	public ProductOption OptionfindByPrimaryKey(int p_no) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		ProductOptionMapper productOptionMapper=sqlSession.getMapper(ProductOptionMapper.class);
		ProductOption productOption=productOptionMapper.OptionfindByPrimaryKey(p_no);
		sqlSession.close();
		return productOption;
	}

	/*
	 * selectAll : 상품전체검색
	 */
	@Override
	public List<ProductOption> OptionfindAll() throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		ProductOptionMapper productOptionMapper=sqlSession.getMapper(ProductOptionMapper.class);
		List<ProductOption> productOptionList=productOptionMapper.OptionfindAll();
		return productOptionList;
	}

}

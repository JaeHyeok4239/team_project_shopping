package com.itwill.shopping.delivery;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.shopping.mapper.DeliveryMapper;
import com.itwill.shopping.order.Order;

public class DeliveryDaoImplMyBatis implements DeliveryDao{

	private SqlSessionFactory sqlSessionFactory;

	public DeliveryDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}
	
	@Override
	public Delivery findDeliveryByOrderNo(int o_no) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		DeliveryMapper deliveryMapper=sqlSession.getMapper(DeliveryMapper.class);
		Delivery delivery=deliveryMapper.findDeliveryByOrderNo(o_no);
		sqlSession.close();
		return delivery;
	}

}

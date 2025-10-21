package com.itwill.shopping.delivery;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.shopping.mapper.DeliveryMapper;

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

	public DeliveryInfo insertDeliveryInfo(DeliveryInfo deliveryInfo) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(false);
		DeliveryMapper deliveryMapper=sqlSession.getMapper(DeliveryMapper.class);
		deliveryMapper.insertDeliveryInfo(deliveryInfo);
		sqlSession.commit();
		sqlSession.close();
		return deliveryInfo;
	}
	
	@Override
	public int insertDelivery(Delivery delivery) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(false);
		DeliveryMapper deliveryMapper=sqlSession.getMapper(DeliveryMapper.class);
		deliveryMapper.insertDelivery(delivery);
		sqlSession.commit();
		sqlSession.close();
		return 0;
	}

	@Override
	public int updateDelivery(Delivery delivery) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		DeliveryMapper deliveryMapper=sqlSession.getMapper(DeliveryMapper.class);
		int rowCount=deliveryMapper.updateDelivery(delivery);
		sqlSession.close();
		return rowCount;
	}

	@Override
	public int updateDeliveryInfo(DeliveryInfo deliveryInfo) throws Exception {
		SqlSession sqlSession= sqlSessionFactory.openSession(true);
		DeliveryMapper deliveryMapper=sqlSession.getMapper(DeliveryMapper.class);
		int rowCount=deliveryMapper.updateDeliveryInfo(deliveryInfo);
		sqlSession.close();
		return rowCount;
	}

}

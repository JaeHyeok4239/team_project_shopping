package com.itwill.shopping.dao.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import com.itwill.shop.vo.User;

public interface UserMapper {

	@Insert("insert into userinfo(user_id,password,name, birth, phone_no, gender) values(#{user_id},#{password},#{name}, #{birth}, #{phone_no}, #{gender})")
	public int insert(User user);

	@Update("update  userinfo set password=#{password},name=#{name},phone_no=#{phone_no} where userid=#{user_id}")
	public int update(User user);

	@Delete("delete userinfo where userid=#{user_id}")
	public int delete(String user_id) throws Exception;

	@Select("select user_id,password,name, brith, phone_no, gender from userinfo where userid=#{user_id}")
	public User findUser(@Param("user_id") String user_id);

	@Select("select user_id,password,name, birth, phone_no, gender from userinfo")
	public List<User> findUserList();

	@Select("select count(*) cnt from userinfo where userid=#{user_id}")
	int countByUserId(@Param("user_id") String user_id) throws Exception;

}
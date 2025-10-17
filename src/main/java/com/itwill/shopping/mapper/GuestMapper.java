package com.itwill.shopping.mapper;

import java.util.Date;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.SelectKey;
import org.apache.ibatis.annotations.Update;

import com.itwill.shopping.guest.Guest;

public interface GuestMapper {
	@Select("select * from guest")
	public List<Guest>  findByAll();
	
	@Select("select * from guest where guest_no=#{guestNo}")
	public Guest findByGuestNo(Integer guestNo);
	

	
	
	@SelectKey(before = true,
			   statement = "select guest_guest_no_seq.nextval as GUEST_NO from dual",
			   keyColumn = "GUEST_NO",
			   keyProperty = "guestNo",
			   resultType =Integer.class 
				)
	@Insert("insert into guest values(#{guestNo},\r\n"
			+ "								#{guestName},sysdate,#{guestEmail},\r\n"
			+ "								#{guestHomepage},#{guestTitle},\r\n"
			+ "								#{guestContent})")
	public int insert(Guest guest);
	
	
	@Delete("delete from guest where guest_no=#{guestNo}")
	public int delete(Integer guestNo);
	
	@Update("update guest set guest_name=#{guestName},\r\n"
			+ "						 guest_email=#{guestEmail},\r\n"
			+ "						 guest_homepage=#{guestHomepage},\r\n"
			+ "						 guest_title=#{guestTitle},\r\n"
			+ "						 guest_content=#{guestContent} \r\n"
			+ "					where guest_no=#{guestNo}")
	public int update(Guest guest);
	
	/**********************************
	 방명록 이름,제목,내용,날짜 로검색
	***********************************/
	@Select("select * from guest where guest_name like '%'||#{guestName}||'%'")
	public List<Guest> findByGuestName(String guestName);
	@Select("select * from guest where guest_title like '%'||#{guestTitle}||'%'")
	public List<Guest> findByGuestTitle(String guestTitle);
	@Select("select * from guest where guest_content like '%'||#{guestContent}||'%'")
	public List<Guest> findByGuestContent(String guestContent);
	@Select("select * from guest where guest_date >= #{searchDate1} and guest_date <= #{searchDate2}")
	public List<Guest> findByGuestDate(Map<String, Date> paramDateMap);
	
	
	
	
	
	
	
	
	
	
	
	
	
}

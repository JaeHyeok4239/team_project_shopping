package com.itwill.shopping.cart;

import java.util.List;
public class CartService {
	private CartDao cartDao;
	public CartService() throws Exception {
		//cartDao=new CartDaoImplJDBC();
		cartDao=new CartDaoImplMyBatis();
	}
	/*
	 * 카트추가 or 수정
	 */
	public int addCart(String sUserId,int p_no,int c_qty)throws Exception {
		if(cartDao.countByProductNo(sUserId, p_no) > 0) {
			System.out.println(sUserId);
			System.out.println(p_no);
			return cartDao.updateByProductNo(sUserId, p_no, c_qty);
			
		}else {
			System.out.println(sUserId);
			System.out.println(p_no);
			return cartDao.insert(sUserId, p_no, c_qty);
		}
	}
	/*
	public int addCart(Cart cart)throws Exception {
		if(cartDao.countByProductNo(cart.getUserid(),cart.getProduct().getP_no()) > 0) {
			return cartDao.updateByProductNo(cart);
		}else {
			return cartDao.insert(cart);
		}
	}
	*/
	/*
	 * 카트수량변경수정
	 */
	public int updateCart(int c_no,int c_qty)throws Exception {
		return cartDao.updateByCartNo(c_no, c_qty);
	}
	/*
	public int updateCart(Cart cart)throws Exception {
		return cartDao.updateByCartNo(cart);
	}
	*/
	/*
	 * 카트보기
	 */
	public List<Cart> getCartItemByUserId(String sUserId) throws Exception{
		return cartDao.findByUserId(sUserId);
	}
	/*
	 * 카트아이템1개보기
	 */
	public Cart getCartItemByCartNo(int c_no) throws Exception{
		return cartDao.findByCartNo(c_no);
	}
	
	/*
	 * 카트아이템1개삭제
	 */
	public int deleteCartItemByCartNo(int c_no) throws Exception{
		return cartDao.deleteByCartNo(c_no);
	}
	/*
	 * 카트삭제
	 */
	public int deleteCartItemByUserId(String sUserId)throws Exception {
		return cartDao.deleteByUserId(sUserId);
	}
}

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
			return cartDao.increaseQtyByProductNo(sUserId, p_no, c_qty);
		}else {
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
		return cartDao.updateQtyByCartNo(c_no, c_qty);
	}
	/*
	public int updateCart(Cart cart)throws Exception {
		return cartDao.updateByCartNo(cart);
	}
	*/package com.itwill.shopping.cart;

import java.util.List;
import java.util.Optional;

/**
 * 장바구니 서비스 계층
 * - 비즈니스 규칙(수량 검증, upsert 흐름 등)
 * - 트랜잭션 경계(주문과 묶일 때는 상위 Service에서)
 */
public class CartService {

    private final CartDao cartDao;

    /**
     * 생산 환경에서는 DI(스프링/마이바티스 매퍼 주입)를 권장합니다.
     * 여기서는 기본 생성자 + Impl 직접 생성/바인딩 예시를 제공합니다.
     */
    public CartService() throws Exception {
        // TODO: 실제 프로젝트에서는 CartDaoImpl 또는 MyBatis Mapper를 주입하세요.
        // 예) this.cartDao = new CartDaoImpl();
        // 예) this.cartDao = sqlSession.getMapper(CartDao.class);
        this.cartDao = new CartDaoImpl(); // 구현체가 있다면 사용
    }

    public CartService(CartDao cartDao) {
        this.cartDao = cartDao;
    }

    /* ========================= 조회 ========================= */

    /** 사용자 장바구니 목록 (DAO에서 정렬 기준 고정: cart_no ASC) */
    public List<Cart> getCartItemByUserId(String userId) throws Exception {
        requireUserId(userId);
        return cartDao.findByUserId(userId);
    }

    /** 단건 조회 */
    public Optional<Cart> findByCartNo(int cartNo) throws Exception {
        requirePositive(cartNo, "cartNo");
        return cartDao.findByCartNo(cartNo);
    }

    /* ========================= 추가/수정 ========================= */

    /**
     * 장바구니 담기(UPsert)
     * - 이미 담긴 상품이면 수량 가산
     * - 없으면 신규 insert
     */
    public void addCart(String userId, int productNo, int qty) throws Exception {
        requireUserId(userId);
        requirePositive(productNo, "productNo");
        requirePositive(qty, "qty");

        if (cartDao.existsByUserIdAndProductNo(userId, productNo)) {
            cartDao.increaseQtyByProductNo(userId, productNo, qty);
        } else {
            cartDao.insert(userId, productNo, qty);
        }
    }

    /**
     * 장바구니 수량 설정(카트 화면에서 직접 수정)
     * - 0 이하면 예외(삭제는 delete API 사용 권장)
     */
    public void updateQty(int cartNo, int qty) throws Exception {
        requirePositive(cartNo, "cartNo");
        requirePositive(qty, "qty");
        cartDao.updateQtyByCartNo(cartNo, qty);
    }

    /* ========================= 삭제 ========================= */

    /** 개별 아이템 삭제 */
    public void deleteCartItem(int cartNo) throws Exception {
        requirePositive(cartNo, "cartNo");
        cartDao.deleteByCartNo(cartNo);
    }

    /** 사용자 장바구니 비우기 */
    public void deleteAllCart(String userId) throws Exception {
        requireUserId(userId);
        cartDao.deleteByUserId(userId);
    }

    /* ========================= 유틸(합계 등) ========================= */

    /**
     * 총 금액 계산(옵션)
     * - Cart에 Product(가격)가 포함되어 있을 때만 동작
     * - DAO가 join 없이 qty만 채우는 구조면, 별도 ProductDao로 가격을 채우세요.
     */
    public int calculateTotalPrice(List<Cart> cartList) {
        if (cartList == null || cartList.isEmpty()) return 0;
        int sum = 0;
        for (Cart c : cartList) {
            if (c.getProduct() != null) {
                sum += c.getProduct().getP_price() * c.getC_qty();
            }
        }
        return sum;
    }

    /* ========================= 검증 헬퍼 ========================= */

    private void requireUserId(String userId) {
        if (userId == null || userId.isBlank()) {
            throw new IllegalArgumentException("userId must not be null/blank");
        }
    }

    private void requirePositive(int n, String name) {
        if (n <= 0) {
            throw new IllegalArgumentException(name + " must be > 0");
        }
    }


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

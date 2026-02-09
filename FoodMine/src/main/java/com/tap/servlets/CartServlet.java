
package com.tap.servlets;

import java.io.IOException;

import com.tap.dao.MenuDAO;
import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession ses = req.getSession(false);
		
		String restIdStr = req.getParameter("restId");
		if(restIdStr == null) {
		    restIdStr = req.getParameter("restaurantId"); // fallback
		}// ✅ null check needed
		if (restIdStr == null || restIdStr.isEmpty()) {
			res.sendRedirect("menu");
			return;
		}
		//System.out.print(restIdStr);// succesfullly got it restarant
		Cart cart = (Cart) ses.getAttribute("cart");
		
		Integer oldRest = (Integer) ses.getAttribute("restId");
		int newRest = Integer.parseInt(restIdStr); // ✅ Only parsed after check
		
		if (cart != null && oldRest != null && oldRest != newRest) {
            ses.removeAttribute("cart");
            cart = null;
        }
		
		if (cart == null || oldRest == null || newRest != oldRest) {
			cart = new Cart();
			ses.setAttribute("cart", cart);
			ses.setAttribute("restId", newRest);
		}

		String action = req.getParameter("action");

		try {
			if (action != null && action.equalsIgnoreCase("add")) {
				addItemToCart(req, cart,newRest);
			} else if (action != null && action.equalsIgnoreCase("update")) {
				updateCart(req, cart);
			} else if (action != null && action.equalsIgnoreCase("remove")) {
				//System.out.println(req.getParameter("restaurantId"));
				delete(req, cart);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		res.sendRedirect("cart.jsp");
	}

	private void addItemToCart(HttpServletRequest req, Cart cart,int restId) {
		try {
			String itemIdStr = req.getParameter("itemId");
			String quantityStr = req.getParameter("quantity");

			// ✅ Safely check for null before parsing
			if (itemIdStr == null || quantityStr == null) return;

			int itemId = Integer.parseInt(itemIdStr);
			int quantity = Integer.parseInt(quantityStr);

			MenuDAO menuDAO = new MenuDAOImpl();
			Menu menuItem = menuDAO.getMenu(itemId);

			System.out.println("the menu in Cart servltet" + menuItem);

			if (menuItem != null) {
				CartItem item = new CartItem(
					menuItem.getMenuId(),
					menuItem.getRestId(),
					menuItem.getItemName(),
					quantity,
					menuItem.getPrice(),quantity*menuItem.getPrice() // You can change to menuItem.getPrice() if needed
				);
				cart.addItem(item);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	private void updateCart(HttpServletRequest req, Cart cart) {
		try {
			int itemId = Integer.parseInt(req.getParameter("itemId"));
			int quantity = Integer.parseInt(req.getParameter("quantity"));
//			cart.updateItem(itemId, quantity);
			CartItem item = cart.getItems().get(itemId);
			if(item != null) {
				if(quantity<=0) {
					cart.getItems().remove(itemId);
					
				}
				else {
					item.setQuantity(quantity);
					item.setTotalPrice(quantity*item.getPrice());
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	private void delete(HttpServletRequest req, Cart cart) {
		try {
			int itemId = Integer.parseInt(req.getParameter("itemId"));
			cart.getItems().remove(itemId);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}

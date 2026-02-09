package com.tap.servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			// ✅ Get username from session (if logged in)
			String username = (String) req.getSession().getAttribute("username");
			req.setAttribute("username", username); // Pass to JSP
			
			// ✅ GET SEARCH QUERY (if any)
	        String query = req.getParameter("query");
			
			// Load restaurants
			RestaurantDAOImpl rest = new RestaurantDAOImpl();
			List<Restaurant> allRest = rest.getAllRestaurants();
			
			// ✅ FILTER IF QUERY EXISTS
	        if (query != null && !query.trim().isEmpty()) {
	            String term = query.trim().toLowerCase();
	            allRest = allRest.stream()
	                .filter(r -> r.getName().toLowerCase().contains(term) ||
	                             r.getCuisineType().toLowerCase().contains(term))
	                .collect(java.util.stream.Collectors.toList());
	            req.setAttribute("searchQuery", query); // Optional: send back to JSP
	        }
			
			req.setAttribute("allRest", allRest);
			req.setAttribute("username", username);			
			RequestDispatcher rd = req.getRequestDispatcher("Home.jsp");
			rd.forward(req, resp);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
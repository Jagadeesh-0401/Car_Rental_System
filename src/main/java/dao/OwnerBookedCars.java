package dao;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dto.BookCar;
import dto.Car;
@WebServlet("/ownerbookedcar")
public class OwnerBookedCars extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("car");
		EntityManager entityManager = entityManagerFactory.createEntityManager();
		EntityTransaction entityTransaction = entityManager.getTransaction();

		
		
		
		
		BookCar b= new BookCar();
		
		
		entityTransaction.begin();
		// J P L Query to get all cars
		List<BookCar> bookcarlist = entityManager.createQuery("select b from BookCar b").getResultList();
		req.setAttribute("bookcarlist", bookcarlist);
		entityTransaction.commit();
		
//		System.out.println(carlist);

	
		
// Forward  to a  Jsp

		RequestDispatcher dispatcher = req.getRequestDispatcher("OwnerBookedCar.jsp");
		dispatcher.forward(req, resp);

	}

}

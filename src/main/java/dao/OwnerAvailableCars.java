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

import dto.Car;
@WebServlet("/owneravailablecars")
public class OwnerAvailableCars extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("car");
		EntityManager entityManager = entityManagerFactory.createEntityManager();
		EntityTransaction entityTransaction = entityManager.getTransaction();

		Car c = new Car();

		entityTransaction.begin();
		// J P L Query to get all cars
		List<Car> carlist = entityManager.createQuery("select c from Car c where c.carStatus=:value")
				.setParameter("value", "Available").getResultList();

		entityTransaction.commit();
		
//		System.out.println(carlist);

		req.setAttribute("carList", carlist);
// Forward  to a jsp  Jsp

		RequestDispatcher dispatcher = req.getRequestDispatcher("OwnerAvailableCars.jsp");
		dispatcher.forward(req, resp);

	}
}

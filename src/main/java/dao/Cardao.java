package dao;

import java.io.IOException;
import java.io.PrintWriter;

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

@WebServlet("/CarReg")
public class Cardao extends HttpServlet {

	EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("car");
	EntityManager entityManager = entityManagerFactory.createEntityManager();
	EntityTransaction entityTransaction = entityManager.getTransaction();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String CarName = req.getParameter("carname");
		String CarModel = req.getParameter("carmodel");
		String CarNo = req.getParameter("carno");
		double CarPrice = Double.parseDouble(req.getParameter("carprice"));
		String OwnerName = req.getParameter("ownername");

		Car car = new Car();
		car.setCarName(CarName);
		car.setCarModel(CarModel);
		car.setCarNo(CarNo);
		car.setCarPricePerHour(CarPrice);
		car.setOwnerName(OwnerName);
		
		
		entityTransaction.begin();
		entityManager.persist(car);
		
		entityTransaction.commit();

		RequestDispatcher dispatcher=req.getRequestDispatcher("RegisteredSuccesfull.html");
		dispatcher.forward(req, resp);
		
	}

}

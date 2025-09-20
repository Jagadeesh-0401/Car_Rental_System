package dao;

import java.io.IOException;
import java.lang.annotation.Repeatable;
import java.sql.Date;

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

@WebServlet("/bookcar")
public class BookCarDao extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("car");
		EntityManager entityManager = entityManagerFactory.createEntityManager();
		EntityTransaction entityTransaction = entityManager.getTransaction();

		int Carid = Integer.parseInt(req.getParameter("carId"));
		String Start_date = req.getParameter("startDate");
		String End_date = req.getParameter("endDate");

		BookCar bookCar = new BookCar();
		bookCar.setCar_StartDate(Start_date);
		bookCar.setCar_EndDate(End_date);
		bookCar.setCarid(Carid);

		entityTransaction.begin();
		entityManager.persist(bookCar);

		entityTransaction.commit();

		Car car = entityManager.find(Car.class, Carid);
		car.setCarStatus("Booked");

		entityTransaction.begin();

		entityManager.merge(car);
		entityTransaction.commit();
		
		
		RequestDispatcher dispatcher=req.getRequestDispatcher("BookSuccessfull.jsp");
		dispatcher.forward(req, resp);
		

	}

}

package dao;

import java.io.IOException;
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

@WebServlet("/deleteBookCar")
public class DeleteBookCar extends HttpServlet {

	private static final long serialVersionUID = 1L;

	EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("car");
	EntityManager entityManager = entityManagerFactory.createEntityManager();
	EntityTransaction entityTransaction = entityManager.getTransaction();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String carIdParam = req.getParameter("carid");

		if (carIdParam != null && !carIdParam.isEmpty()) {
			int carid = Integer.parseInt(carIdParam);
//			System.out.println(carid);

			entityTransaction.begin();

			// Update Car status 
			String q = "UPDATE Car c SET c.carStatus = 'Available' WHERE c.id = :id";

			int i = entityManager.createQuery(q).setParameter("id", carid).executeUpdate();

			System.out.println(i);
			String query = "Select b from BookCar b where b.Carid=:cid";

			BookCar bookedCar = (BookCar) entityManager.createQuery(query).setParameter("cid", carid).getSingleResult();
			// 2️⃣ Delete the booking entry also (important!)

			System.out.println(bookedCar);
			if (bookedCar != null) {
				entityManager.remove(bookedCar);
			}

			entityTransaction.commit();

			RequestDispatcher dispatcher = req.getRequestDispatcher("DeletedSuccesfully.jsp");
			dispatcher.forward(req, resp);
		}

	}
}

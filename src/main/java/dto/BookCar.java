package dto;

import java.sql.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
@Entity
public class BookCar {
	
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int Bookid;
	private String Car_StartDate;
	private String Car_EndDate;
	private  int Carid;

	
	public String getCar_StartDate() {
		return Car_StartDate;
	}
	public void setCar_StartDate(String car_StartDate) {
		Car_StartDate = car_StartDate;
	}
	public String getCar_EndDate() {
		return Car_EndDate;
	}
	public void setCar_EndDate(String car_EndDate) {
		Car_EndDate = car_EndDate;
	}
	public int getBookid() {
		return Bookid;
	}
	public void setBookid(int bookid) {
		Bookid = bookid;
	}
	
	public int getCarid() {
		return Carid;
	}
	public void setCarid(int carid) {
		Carid = carid;
	}
	@Override
	public String toString() {
		return "BookCar [Bookid=" + Bookid + ", Car_StartDate=" + Car_StartDate + ", Car_EndDate=" + Car_EndDate
				+ ", Carid=" + Carid + "]";
	}
	 
	
	
	

}

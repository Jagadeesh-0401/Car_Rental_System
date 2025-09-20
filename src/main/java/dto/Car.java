package dto;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Car {
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int Carid;
	private String CarName;
	private String CarModel;
	private String CarNo;
	private double CarPricePerHour;
	private String OwnerName;
	private String carStatus="Available";
	public int getCarid() {
		return Carid;
	}
	public void setCarid(int carid) {
		Carid = carid;
	}
	public String getCarName() {
		return CarName;
	}
	public void setCarName(String carName) {
		CarName = carName;
	}
	public String getCarModel() {
		return CarModel;
	}
	public void setCarModel(String carModel) {
		CarModel = carModel;
	}
	public String getCarNo() {
		return CarNo;
	}
	public void setCarNo(String carNo) {
		CarNo = carNo;
	}
	public double getCarPricePerHour() {
		return CarPricePerHour;
	}
	public void setCarPricePerHour(double carPricePerHour) {
		CarPricePerHour = carPricePerHour;
	}
	public String getOwnerName() {
		return OwnerName;
	}
	public void setOwnerName(String ownerName) {
		OwnerName = ownerName;
	}
	public String getCarStatus() {
		return carStatus;
	}
	public void setCarStatus(String carStatus) {
		this.carStatus = carStatus;
	}
	@Override
	public String toString() {
		return "Car [Carid=" + Carid + ", CarName=" + CarName + ", CarModel=" + CarModel + ", CarNo=" + CarNo
				+ ", CarPricePerHour=" + CarPricePerHour + ", OwnerName=" + OwnerName + ", carStatus=" + carStatus
				+ "]";
	}
	public Car(int carid, String carName, String carModel, String carNo, double carPricePerHour, String ownerName) {
		super();
		Carid = carid;
		CarName = carName;
		CarModel = carModel;
		CarNo = carNo;
		CarPricePerHour = carPricePerHour;
		OwnerName = ownerName;
		
	}
	public Car() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	

}

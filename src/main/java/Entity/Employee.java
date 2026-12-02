package Entity;


public class Employee {
private String name;
private String no;
private String email;
private String department;
private String designation;
private float salary;
private String location;
private String address;
public Employee() {
	
}
public Employee(String name, String no, String email, String department, String designation,
		float salary, String location, String address) {
	this.name = name;
	this.no = no;
	this.email = email;
	this.department = department;
	this.designation = designation;
	this.salary = salary;
	this.location = location;
	this.address = address;
}
@Override
public String toString() {
	return "Employee [name=" + name + ", no=" + no + ", email=" + email + ", department=" + department
			+ ", designation=" + designation + ", joiningDate=" +", salary=" + salary + ", location="
			+ location + ", address=" + address + "]";
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getNo() {
	return no;
}
public void setNo(String no) {
	this.no = no;
}
public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getDepartment() {
	return department;
}
public void setDepartment(String department) {
	this.department = department;
}
public String getDesignation() {
	return designation;
}
public void setDesignation(String designation) {
	this.designation = designation;
}

public float getSalary() {
	return salary;
}
public void setSalary(float salary) {
	this.salary = salary;
}
public String getLocation() {
	return location;
}
public void setLocation(String location) {
	this.location = location;
}
public String getAddress() {
	return address;
}
public void setAddress(String address) {
	this.address = address;
}
}

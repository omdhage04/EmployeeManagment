
package Dao;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;


import Entity.Employee;
import Entity.EmployeeMapper;

@Repository
public class HomeDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;
    
    
    
    
    
    
    
    
    

    public boolean registerUser(Employee e) {

        String sql = "INSERT INTO employee "
                + "(name, phone, email, department, designation, location, salary, address) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        Object[] args = {
            e.getName(),
            e.getNo(),
            e.getEmail(),
            e.getDepartment(),
            e.getDesignation(),
            e.getLocation(),
            e.getSalary(),
            e.getAddress()
        };

        int result = jdbcTemplate.update(sql, args);

        return result > 0;
    }

    
    
    
    
    
    
    
    
	public boolean deleteRecordByEmail(Employee e) {
		String sql = "delete from employee where email = ? ";
		Object args[] = {e.getEmail()};
		int result = jdbcTemplate.update(sql,args);
		return result > 0;
	}
	
	
	
	public Employee viewRecordByEmail(Employee e) {
	    String sql = "SELECT * FROM employee WHERE email = ?";
	    List<Employee> employees = jdbcTemplate.query(sql, (rs, rowNum) -> {
	        Employee employee = new Employee();
	        employee.setName(rs.getString("name"));
	        employee.setNo(rs.getString("phone")); 
	        employee.setEmail(rs.getString("email"));
	        employee.setDepartment(rs.getString("department"));
	        employee.setDesignation(rs.getString("designation"));
	        employee.setSalary(rs.getFloat("salary"));
	        employee.setLocation(rs.getString("location"));
	        employee.setAddress(rs.getString("address"));
	        return employee;
	    }, e.getEmail());

	    return employees.isEmpty() ? null : employees.get(0);
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	public boolean updateByEmail(Employee e) {
		String sql = "UPDATE employee \r\n"
				+ "SET name = ?, \r\n"
				+ "    phone = ?, \r\n"
				+ "    department = ?, \r\n"
				+ "    designation = ?, \r\n"
				+ "    location = ?, \r\n"
				+ "    salary = ?, \r\n"
				+ "    address = ? \r\n"
				+ "WHERE email = ?;";

		
		Object args[]= {e.getName(),e.getNo(),e.getDepartment(),e.getDesignation(),e.getLocation(),e.getSalary(),e.getAddress() ,e.getEmail()		};
		int result = jdbcTemplate.update(sql,args);
		return result > 0;
		
	}









	public List<Employee> viewAll() {
        return jdbcTemplate.query("SELECT * FROM employee", new EmployeeMapper());
    }


	};
	

package Entity;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

public class EmployeeMapper implements RowMapper<Employee> {
	@Override
	public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
		return new Employee(
				rs.getString("name"),
				rs.getString("phone"),
				rs.getString("email"),
				rs.getString("department"),
				rs.getString("designation"),
				rs.getFloat("salary"),
				rs.getString("location"),
				rs.getString("address")
		);
	}
}

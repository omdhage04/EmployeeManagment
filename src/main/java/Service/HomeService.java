package Service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import Dao.HomeDao;
import Entity.Employee;

@Service
public class HomeService {
    @Autowired
    private HomeDao homeDao;

    public boolean registerUser(Employee employee) { return homeDao.registerUser(employee); }
    public boolean deleteRecordByEmail(Employee employee) { return homeDao.deleteRecordByEmail(employee); }
    public Employee viewDataByEmail(Employee employee) { return homeDao.viewRecordByEmail(employee); }
    public boolean updateByEmail(Employee employee) { return homeDao.updateByEmail(employee); }
    public List<Employee> viewAll() { return homeDao.viewAll(); }
}

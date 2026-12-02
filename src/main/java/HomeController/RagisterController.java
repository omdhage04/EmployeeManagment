package HomeController;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import Entity.Employee;
import Service.HomeService;

@Controller
public class RagisterController {
    @Autowired
    private HomeService homeService;

    @RequestMapping("/")
    public String landingPage() {
	    	return "index";
    }
    @RequestMapping("/register")
    public String registerUser(Employee employee, RedirectAttributes attributes) {
        try {
            boolean result = homeService.registerUser(employee);
            attributes.addFlashAttribute(result ? "success" : "failed", result
                    ? "Employee Registered Successfully!" : "Employee Registration Failed.");
        } catch (Exception ex) {
            attributes.addFlashAttribute("failed", "Employee Registration Failed. Please check the details and database connection.");
        }
        return "redirect:/viewAll";
    }

    @RequestMapping("/viewAll")
    public String viewAll(Model model) {
        List<Employee> employees = homeService.viewAll();
        model.addAttribute("empList", employees);
        return "viewAll";
    }
}

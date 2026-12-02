package HomeController;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import Entity.Employee;
import Service.HomeService;

@Controller
public class DeleteController {
    @Autowired
    private HomeService homeService;

    @RequestMapping("/delete")
    public String deleteRecordByEmail(@ModelAttribute Employee employee, RedirectAttributes attributes) {
        try {
            boolean result = homeService.deleteRecordByEmail(employee);
            attributes.addFlashAttribute(result ? "success" : "failed", result
                    ? "Employee Deleted Successfully!" : "Employee Deletion Failed! Employee Not Found.");
        } catch (Exception ex) {
            attributes.addFlashAttribute("failed", "Employee Deletion Failed. Please try again.");
        }
        return "redirect:/viewAll";
    }
}

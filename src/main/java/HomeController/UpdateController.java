package HomeController;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import Entity.Employee;
import Service.HomeService;

@Controller
public class UpdateController {

    @Autowired
    private HomeService homeService;

    @RequestMapping(value = "/updatePage", method = RequestMethod.GET)
    public String updatePage() {
        return "update";
    }

    @RequestMapping(value = "/findEmployeeForUpdate", method = RequestMethod.POST)
    public String findEmployeeForUpdate(@RequestParam("email") String email, Model model) {
        Employee lookup = new Employee();
        lookup.setEmail(email.trim());
        Employee employee = homeService.viewDataByEmail(lookup);

        if (employee == null) {
            model.addAttribute("errorMsg", "Is email se koi employee nahi mila.");
            model.addAttribute("lookupEmail", email);
        } else {
            model.addAttribute("emp", employee);
        }
        return "update";
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String updateByEmail(@ModelAttribute("emp") Employee employee, Model model,
                                RedirectAttributes redirectAttributes) {
        boolean updated = homeService.updateByEmail(employee);
        if (updated) {
            redirectAttributes.addAttribute("success", "Employee details updated successfully.");
            return "redirect:/";
        }

        model.addAttribute("errorMsg", "Update nahi hua. Employee record dobara search karke try karein.");
        model.addAttribute("lookupEmail", employee.getEmail());
        return "update";
    }
}

package HomeController;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import Entity.Employee;
import Service.HomeService;

@Controller
public class SearchController {
@Autowired
	private HomeService homeService;
	
	@RequestMapping(value = "/search", method = {RequestMethod.GET, RequestMethod.POST})
	public String viewDataByEmail(Employee e, Model model) {
		if (e.getEmail() != null && !e.getEmail().trim().isEmpty()) {
			Employee found = homeService.viewDataByEmail(e);
			if (found == null) {
				model.addAttribute("errorMsg", "No employee found with that email address.");
			} else {
				model.addAttribute("emp", found);
			}
		}
		return "search";
	}
}

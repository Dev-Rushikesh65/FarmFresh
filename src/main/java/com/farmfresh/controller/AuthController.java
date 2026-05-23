package com.farmfresh.controller;

import com.farmfresh.dao.UserDAO;
import com.farmfresh.model.User;
import com.farmfresh.model.Buyer;
import com.farmfresh.model.Farmer;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

@Controller
public class AuthController {

    private final UserDAO userDAO = new UserDAO();

    // GET /login -> Show beautiful consolidated login/register screen
    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public String showLoginScreen() {
        return "login";
    }

    // POST /login -> Process login credentials
    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String handleLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpServletRequest request) {

        User user = userDAO.login(email, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if ("buyer".equals(user.getRole())) {
                Buyer buyer = userDAO.getBuyerByUserId(user.getId());
                if (buyer != null) {
                    session.setAttribute("buyer", buyer);
                    return "redirect:/buyer/dashboard";
                }
            } else if ("farmer".equals(user.getRole())) {
                Farmer farmer = userDAO.getFarmerByUserId(user.getId());
                if (farmer != null) {
                    session.setAttribute("farmer", farmer);
                    return "redirect:/farmer/dashboard";
                }
            }
        }
        
        // Return with error flag
        return "redirect:/login?error=true";
    }

    // POST /register/buyer -> Process buyer signup
    @RequestMapping(value = "/register/buyer", method = RequestMethod.POST)
    public String handleBuyerSignup(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("companyName") String companyName) {

        if (userDAO.emailExists(email)) {
            return "redirect:/login?regError=emailExists&tab=signup";
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);

        boolean success = userDAO.registerBuyer(user, companyName);
        if (success) {
            return "redirect:/login?regSuccess=true";
        } else {
            return "redirect:/login?regError=true&tab=signup";
        }
    }

    // POST /register/farmer -> Process farmer signup
    @RequestMapping(value = "/register/farmer", method = RequestMethod.POST)
    public String handleFarmerSignup(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("farmName") String farmName,
            @RequestParam("location") String location,
            @RequestParam("experience") String experience) {

        if (userDAO.emailExists(email)) {
            return "redirect:/login?regError=emailExists&tab=signup";
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);

        boolean success = userDAO.registerFarmer(user, farmName, location, experience);
        if (success) {
            return "redirect:/login?regSuccess=true";
        } else {
            return "redirect:/login?regError=true&tab=signup";
        }
    }

    // GET /logout -> Clean sessions
    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String handleLogout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}

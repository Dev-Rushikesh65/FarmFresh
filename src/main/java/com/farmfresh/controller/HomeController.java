package com.farmfresh.controller;

import com.farmfresh.dao.ProductDAO;
import com.farmfresh.model.Product;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
public class HomeController {

    private final ProductDAO productDAO = new ProductDAO();

    @RequestMapping("/")
    public String homePage(Model model) {
        List<Product> list = productDAO.getAllProducts();
        // Limit to first 3 products for index page preview
        if (list.size() > 3) {
            list = list.subList(0, 3);
        }
        model.addAttribute("products", list);
        return "index";
    }
}

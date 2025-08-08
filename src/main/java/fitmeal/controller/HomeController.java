package fitmeal.controller;

import org.springframework.stereotype.*;
import org.springframework.web.bind.annotation.*;

@Controller
public class HomeController {
	
    @GetMapping("/")
    public String index() {
        return "home/index";
    }
}
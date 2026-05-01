package com.grownited.controller;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
	
	@GetMapping("/Welcome")
	public String Welcomepage() {
		return "Welcome";
	}
	
}

package com.grownited.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.UserEntity;
import com.grownited.entity.UserTypeEntity;
import com.grownited.repository.UserRepository;
import com.grownited.repository.UserTypeRepository;

@Controller
public class UserController {

	@Autowired
	UserRepository userRepository;

	@Autowired
	UserTypeRepository userTypeRepository;

	@GetMapping("/ListUser")
	public String ListUser(Model model) {

		List<UserEntity> allUser = userRepository.findAll();
		List<UserTypeEntity> allUserType = userTypeRepository.findAll();

		model.addAttribute("userList", allUser);
		model.addAttribute("userTypeList", allUserType);

		return "ListUser";
	}

	@GetMapping("/makeJudge")
	public String makeJudge(@RequestParam Integer userId) {

		Optional<UserEntity> op = userRepository.findById(userId);
		if (op.isPresent()) {
			UserEntity user = op.get();
			user.setRole("judge");
			userRepository.save(user);
		}

		return "redirect:/ListUser";
	}

	@GetMapping("/makeAdmin")
	public String makeAdmin(@RequestParam Integer userId) {

		Optional<UserEntity> op = userRepository.findById(userId);
		if (op.isPresent()) {
			UserEntity user = op.get();
			user.setRole("admin");
			userRepository.save(user);
		}

		return "redirect:/ListUser";
	}

	@GetMapping("/makeParticipant")
	public String makeParticipant(@RequestParam Integer userId) {

		Optional<UserEntity> op = userRepository.findById(userId);
		if (op.isPresent()) {
			UserEntity user = op.get();
			user.setRole("participant");
			userRepository.save(user);
		}

		return "redirect:/ListUser";
	}
}
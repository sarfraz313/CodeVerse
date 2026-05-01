package com.grownited.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.grownited.entity.UserDetailEntity;
import com.grownited.entity.UserEntity;
import com.grownited.entity.UserTypeEntity;
import com.grownited.repository.UserDetailRepository;
import com.grownited.repository.UserRepository;
import com.grownited.repository.UserTypeRepository;
import com.grownited.service.Email;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

@Controller
public class SessionController {

    @Autowired UserRepository userRepository;
    @Autowired UserDetailRepository userDetailRepository;
    @Autowired UserTypeRepository userTypeRepository;
    @Autowired Email mailerService;

    // Tracks currently logged-in user IDs across sessions
    private static final java.util.Set<Integer> loggedInUsers =
            java.util.Collections.synchronizedSet(new java.util.HashSet<>());

    // ================= SIGNUP PAGE =================
    @GetMapping("/signup")
    public String signupPage(Model model) {
        List<UserTypeEntity> allUserType = userTypeRepository.findAll();
        model.addAttribute("allUserType", allUserType);
        return "signup";
    }

    // ================= LOGIN PAGE =================
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // ================= REGISTER =================
    @PostMapping("/register")
    public String register(@ModelAttribute UserEntity user,
                           @ModelAttribute UserDetailEntity userDetail,
                           Model model) {
        try {
            user.setCreatedAt(LocalDate.now());
            user.setActive(true);
            user.setRole("participant");
            user.setProfilePicURL("default.png");

            UserEntity savedUser = userRepository.save(user);

            userDetail.setUserId(savedUser.getUserId());
            userDetailRepository.save(userDetail);

            try {
                mailerService.sendWelcomeMail(savedUser.getEmail(), savedUser.getFirstName());
            } catch (Exception e) {
                System.out.println("Mail sending failed: " + e.getMessage());
            }

            return "redirect:/login";
        } catch (Exception e) {
            model.addAttribute("error", "Registration failed");
            return "signup";
        }
    }

    // ================= LOGIN USER =================
    @PostMapping("/loginUser")
    public String loginUser(@RequestParam String email,
                            @RequestParam String password,
                            Model model,
                            HttpSession session) {

        Optional<UserEntity> userOpt = userRepository.findByEmail(email);

        if (userOpt.isEmpty()) {
            model.addAttribute("error", "Invalid Email");
            return "login";
        }

        UserEntity user = userOpt.get();

        if (!user.getPassword().equals(password)) {
            model.addAttribute("error", "Invalid Password");
            return "login";
        }

        // ✅ Block if same user is already logged in from another session
        if (loggedInUsers.contains(user.getUserId())) {
            model.addAttribute("error", "This account is already logged in. Please log out first.");
            return "login";
        }

        // ✅ Block if another admin is already logged in (only one admin at a time)
        if (user.getRole().equalsIgnoreCase("admin")) {
            boolean anotherAdminOnline = loggedInUsers.stream().anyMatch(id -> {
                Optional<UserEntity> u = userRepository.findById(id);
                return u.isPresent() && u.get().getRole().equalsIgnoreCase("admin");
            });
            if (anotherAdminOnline) {
                model.addAttribute("error", "An admin is already logged in. Only one admin session is allowed.");
                return "login";
            }
        }

        // ✅ Mark user as logged in
        loggedInUsers.add(user.getUserId());

        // ✅ Store userId in session so we can remove it on logout
        session.setAttribute("user", user);
        session.setAttribute("loggedInUserId", user.getUserId());

        // ✅ Role-based redirect
        if (user.getRole().equalsIgnoreCase("admin")) {
            return "redirect:/admin-Dashboard";
        } else if (user.getRole().equalsIgnoreCase("participant")) {
            return "redirect:/participant/dashboard";
        } else if (user.getRole().equalsIgnoreCase("judge")) {
            return "redirect:/judge/dashboard";
        }

        model.addAttribute("error", "Unknown role. Please contact support.");
        return "login";
    }

    // ================= LOGOUT =================
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // ✅ Remove user from logged-in tracking set
        Integer userId = (Integer) session.getAttribute("loggedInUserId");
        if (userId != null) {
            loggedInUsers.remove(userId);
        }
        session.invalidate();
        return "redirect:/login";
    }

    // ================= VIEW USER =================
    @GetMapping("/viewUser")
    public String viewUser(@RequestParam("userId") Integer userId, Model model) {
        Optional<UserEntity> opUser = userRepository.findById(userId);
        Optional<UserDetailEntity> opUserDetail = userDetailRepository.findByUserId(userId);

        if (opUser.isEmpty()) return "redirect:/ListUser";

        model.addAttribute("user", opUser.get());
        if (opUserDetail.isPresent()) {
            model.addAttribute("userDetail", opUserDetail.get());
        }
        return "ViewUser";
    }

    // ================= DELETE USER =================
    @GetMapping("/deleteUser")
    public String deleteUser(@RequestParam("userId") Integer userId) {
        Optional<UserDetailEntity> opUserDetail = userDetailRepository.findByUserId(userId);
        if (opUserDetail.isPresent()) {
            userDetailRepository.delete(opUserDetail.get());
        }
        userRepository.deleteById(userId);
        return "redirect:/ListUser";
    }

    // ================= FORGOT PASSWORD PAGE =================
    @GetMapping("/ForgotPassword")
    public String forgotPasswordPage() {
        return "ForgotPassword";
    }
}

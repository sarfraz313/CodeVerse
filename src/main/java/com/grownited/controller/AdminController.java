package com.grownited.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.grownited.entity.UserEntity;
import com.grownited.repository.HackathonParticipantRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.UserRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {

    @Autowired UserRepository userRepository;
    @Autowired HackathonRepository hackathonRepository;
    @Autowired HackathonParticipantRepository hackathonParticipantRepository;

    @GetMapping("/admin-Dashboard")
    public String adminDashboard(HttpSession session, Model model) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login";
        }

        // Total counts
        long totalUsers        = userRepository.count();
        long totalHackathons   = hackathonRepository.count();
        long totalParticipants = hackathonParticipantRepository.count();

        // Users by role
        long totalAdmins   = userRepository.findByRole("admin").size();
        long totalJudges   = userRepository.findByRole("judge").size();
        long totalMembers  = userRepository.findByRole("participant").size();

        // Hackathons by status
        long ongoingHackathons   = hackathonRepository.findByStatus("ONGOING").size();
        long upcomingHackathons  = hackathonRepository.findByStatus("UPCOMING").size();
        long completedHackathons = hackathonRepository.findByStatus("COMPLETED").size();

        model.addAttribute("totalUsers",          totalUsers);
        model.addAttribute("totalHackathons",     totalHackathons);
        model.addAttribute("totalParticipants",   totalParticipants);
        model.addAttribute("totalAdmins",         totalAdmins);
        model.addAttribute("totalJudges",         totalJudges);
        model.addAttribute("totalMembers",        totalMembers);
        model.addAttribute("ongoingHackathons",   ongoingHackathons);
        model.addAttribute("upcomingHackathons",  upcomingHackathons);
        model.addAttribute("completedHackathons", completedHackathons);

        return "AdminDashboard";
    }
}

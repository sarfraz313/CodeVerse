package com.grownited.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.HackathonEntity;
import com.grownited.entity.HackathonParticipantEntity;
import com.grownited.entity.UserDetailEntity;
import com.grownited.entity.UserEntity;
import com.grownited.repository.HackathonParticipantRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.LeaderboardRepository;
import com.grownited.repository.UserDetailRepository;
import com.grownited.repository.UserRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class ParticipantController {

    @Autowired
    HackathonParticipantRepository hackathonParticipantRepository;

    @Autowired
    HackathonRepository hackathonRepository;

    @Autowired
    UserRepository userRepository;

    @Autowired
    UserDetailRepository userDetailRepository;

    @Autowired
    LeaderboardRepository leaderboardRepository;

    // ================================
    // DASHBOARD
    // ================================

    @GetMapping("/participant/dashboard")
    public String participantDashboard(HttpSession session, Model model) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Integer participantId = user.getUserId();

        // Total hackathons joined
        List<HackathonParticipantEntity> myHackathons =
                hackathonParticipantRepository.findByParticipantId(participantId);
        model.addAttribute("totalJoined", myHackathons.size());

        // Recent 5 hackathons joined (for dashboard table)
        List<HackathonParticipantEntity> recentHackathons =
                myHackathons.size() > 5 ? myHackathons.subList(0, 5) : myHackathons;
        model.addAttribute("recentHackathons", recentHackathons);

        // Best rank from leaderboard
        Integer bestRank = leaderboardRepository.findBestRankByParticipantId(participantId);
        model.addAttribute("bestRank", bestRank);

        // Total submissions count (using leaderboard entries as proxy until SubmissionEntity exists)
        long totalSubmissions = leaderboardRepository.countByParticipantId(participantId);
        model.addAttribute("totalSubmissions", totalSubmissions);

        // Team count placeholder — update when TeamEntity is ready
        model.addAttribute("teamCount", 0);

        return "participant/ParticipantDashboard";
    }

    // ================================
    // MY HACKATHONS
    // ================================

    @GetMapping("/participant/myhackathon")
    public String myhackathon(HttpSession session, Model model) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<HackathonParticipantEntity> myHackathons =
                hackathonParticipantRepository.findByParticipantId(user.getUserId());
        model.addAttribute("myHackathons", myHackathons);

        return "participant/myhackathon";
    }

    // ================================
    // HOME — BROWSE HACKATHONS
    // ================================

    @GetMapping("/participant/home")
    public String participantHome(HttpSession session, Model model) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        // home.jsp uses h.status == 'ACTIVE' or 'UPCOMING'
        // HackathonEntity uses UPCOMING / ONGOING / COMPLETED
        // We show all so participant can see all statuses
        List<HackathonEntity> hackathons = hackathonRepository.findAllByOrderByCreatedAtDesc();
        model.addAttribute("hackathons", hackathons);

        return "participant/home";
    }

    // ================================
    // PARTICIPANT PROFILE — GET
    // ================================

    @GetMapping("/participant/ParticipantProfile")
    public String participantProfile(
            HttpSession session,
            Model model,
            @RequestParam(value = "success", required = false) String success,
            @RequestParam(value = "error",   required = false) String error) {

        UserEntity sessionUser = (UserEntity) session.getAttribute("user");
        if (sessionUser == null) return "redirect:/login";

        Optional<UserEntity> opUser =
                userRepository.findById(sessionUser.getUserId());
        Optional<UserDetailEntity> opUserDetail =
                userDetailRepository.findByUserId(sessionUser.getUserId());

        model.addAttribute("user",       opUser.orElse(sessionUser));
        model.addAttribute("userDetail", opUserDetail.orElse(new UserDetailEntity()));
        model.addAttribute("success",    success);
        model.addAttribute("error",      error);

        return "participant/ParticipantProfile";
    }

    // ================================
    // PARTICIPANT PROFILE — SAVE
    // ================================

    // FIX: was redirecting to /participant/profile (wrong URL)
    // Correct URL is /participant/ParticipantProfile
    @PostMapping("/participant/profile/save")
    public String saveParticipantProfile(
            HttpSession session,
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam(required = false) String contactNum,
            @RequestParam(required = false) String gender,
            @RequestParam(required = false) Integer birthYear,
            @RequestParam(required = false) String city,
            @RequestParam(required = false) String state,
            @RequestParam(required = false) String country) {

        UserEntity sessionUser = (UserEntity) session.getAttribute("user");
        if (sessionUser == null) return "redirect:/login";

        // Validate required fields
        if (firstName == null || firstName.trim().isEmpty()
                || lastName == null || lastName.trim().isEmpty()) {
            return "redirect:/participant/ParticipantProfile?error=invalidName";
        }

        // Update UserEntity
        Optional<UserEntity> opUser = userRepository.findById(sessionUser.getUserId());
        if (opUser.isPresent()) {
            UserEntity user = opUser.get();
            user.setFirstName(firstName.trim());
            user.setLastName(lastName.trim());
            user.setContactNum(contactNum);
            user.setGender(gender);
            user.setBirthYear(birthYear);
            userRepository.save(user);

            // Update session with fresh user data
            session.setAttribute("user", user);
        }

        // Update or create UserDetailEntity
        Optional<UserDetailEntity> opUserDetail =
                userDetailRepository.findByUserId(sessionUser.getUserId());

        UserDetailEntity userDetail = opUserDetail.orElse(new UserDetailEntity());

        // If new record, set the userId
        if (userDetail.getUserDetailId() == null) {
            userDetail.setUserId(sessionUser.getUserId());
        }

        userDetail.setCity(city);
        userDetail.setState(state);
        userDetail.setCountry(country);
        userDetailRepository.save(userDetail);

        return "redirect:/participant/ParticipantProfile?success=updated";
    }
}

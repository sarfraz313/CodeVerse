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
import com.grownited.entity.HackathonJudgeEntity;
import com.grownited.entity.HackathonParticipantEntity;
import com.grownited.entity.HackathonResultEntity;
import com.grownited.entity.UserEntity;
import com.grownited.entity.UserDetailEntity;
import com.grownited.repository.HackathonJudgeRepository;
import com.grownited.repository.HackathonParticipantRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.HackathonResultRepository;
import com.grownited.repository.UserDetailRepository;
import com.grownited.repository.UserRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class JudgeController {

    @Autowired HackathonJudgeRepository hackathonJudgeRepository;
    @Autowired HackathonRepository hackathonRepository;
    @Autowired HackathonParticipantRepository hackathonParticipantRepository;
    @Autowired HackathonResultRepository hackathonResultRepository;
    @Autowired UserRepository userRepository;
    @Autowired UserDetailRepository userDetailRepository;

    private UserEntity getJudge(HttpSession session) {
        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null || !"judge".equalsIgnoreCase(user.getRole())) return null;
        return user;
    }

    @GetMapping("/judge/dashboard")
    public String judgeDashboard(HttpSession session, Model model) {
        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        List<HackathonJudgeEntity> assignments =
                hackathonJudgeRepository.findByUserId(judge.getUserId());
        model.addAttribute("totalAssigned", assignments.size());

        long totalReviews = hackathonResultRepository.countByJudgeId(judge.getUserId());
        model.addAttribute("totalReviews", totalReviews);

        List<HackathonJudgeEntity> recentAssignments =
                assignments.size() > 5 ? assignments.subList(0, 5) : assignments;
        model.addAttribute("recentAssignments", recentAssignments);

        return "Judge/JudgeDashboard";
    }

    @GetMapping("/judge/hackathons")
    public String judgeViewHackathons(HttpSession session, Model model) {
        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        List<HackathonJudgeEntity> assignments =
                hackathonJudgeRepository.findByUserId(judge.getUserId());

        List<HackathonEntity> hackathons = assignments.stream()
                .map(a -> hackathonRepository.findById(a.getHackathonId()).orElse(null))
                .filter(h -> h != null)
                .toList();

        model.addAttribute("hackathons", hackathons);
        return "Judge/JudgeHackathonView";
    }

    @GetMapping("/judge/submissions")
    public String judgeSubmissions(
            HttpSession session,
            Model model,
            @RequestParam Integer hackathonId) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        Optional<HackathonEntity> hackathon = hackathonRepository.findById(hackathonId);
        if (hackathon.isEmpty()) return "redirect:/judge/hackathons";

        List<HackathonParticipantEntity> participants =
                hackathonParticipantRepository.findByHackathonId(hackathonId);

        List<HackathonResultEntity> results =
                hackathonResultRepository.findByHackathonIdAndJudgeId(hackathonId, judge.getUserId());

        model.addAttribute("hackathon", hackathon.get());
        model.addAttribute("participants", participants);
        model.addAttribute("results", results);
        return "Judge/JudgeSubmission";
    }

    @GetMapping("/judge/review")
    public String reviewSubmission(
            HttpSession session,
            Model model,
            @RequestParam Integer hackathonId,
            @RequestParam Integer teamId,
            @RequestParam(value = "success", required = false) String success) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        Optional<HackathonEntity> hackathon = hackathonRepository.findById(hackathonId);

        Optional<HackathonResultEntity> existingResult =
                hackathonResultRepository.findByHackathonIdAndTeamId(hackathonId, teamId);

        model.addAttribute("hackathon", hackathon.orElse(null));
        model.addAttribute("teamId", teamId);
        model.addAttribute("result", existingResult.orElse(new HackathonResultEntity()));
        model.addAttribute("success", success);
        return "Judge/ReviewSubmission";
    }

    @PostMapping("/judge/review/save")
    public String saveReview(
            HttpSession session,
            @RequestParam Integer hackathonId,
            @RequestParam Integer teamId,
            @RequestParam Integer innovation,
            @RequestParam Integer implementation,
            @RequestParam Integer codingStandard,
            @RequestParam(required = false) String round) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        Optional<HackathonResultEntity> existing =
                hackathonResultRepository.findByHackathonIdAndTeamId(hackathonId, teamId);

        HackathonResultEntity result = existing.orElse(new HackathonResultEntity());
        result.setHackathonId(hackathonId);
        result.setTeamId(teamId);
        result.setJudgeId(judge.getUserId());
        result.setInnovation(innovation);
        result.setImplementation(implementation);
        result.setCodingStandard(codingStandard);
        result.setRound(round);

        hackathonResultRepository.save(result);

        return "redirect:/judge/review?hackathonId=" + hackathonId
                + "&teamId=" + teamId + "&success=saved";
    }

    @GetMapping("/judge/profile")
    public String judgeProfile(
            HttpSession session,
            Model model,
            @RequestParam(value = "success", required = false) String success,
            @RequestParam(value = "error",   required = false) String error) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        Optional<UserEntity> opUser = userRepository.findById(judge.getUserId());
        Optional<UserDetailEntity> opDetail = userDetailRepository.findByUserId(judge.getUserId());

        model.addAttribute("user",       opUser.orElse(judge));
        model.addAttribute("userDetail", opDetail.orElse(new UserDetailEntity()));
        model.addAttribute("success", success);
        model.addAttribute("error",   error);
        return "Judge/JudgeProfile";
    }

    @PostMapping("/judge/profile/save")
    public String updateJudgeProfile(
            HttpSession session,
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam(required = false) String contactNum,
            @RequestParam(required = false) String gender,
            @RequestParam(required = false) Integer birthYear,
            @RequestParam(required = false) String city,
            @RequestParam(required = false) String state,
            @RequestParam(required = false) String country) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        if (firstName == null || firstName.trim().isEmpty()
                || lastName == null || lastName.trim().isEmpty()) {
            return "redirect:/judge/profile?error=invalidName";
        }

        Optional<UserEntity> opUser = userRepository.findById(judge.getUserId());
        if (opUser.isPresent()) {
            UserEntity u = opUser.get();
            u.setFirstName(firstName.trim());
            u.setLastName(lastName.trim());
            u.setContactNum(contactNum);
            u.setGender(gender);
            u.setBirthYear(birthYear);
            userRepository.save(u);
            session.setAttribute("user", u);
        }

        Optional<UserDetailEntity> opDetail = userDetailRepository.findByUserId(judge.getUserId());
        UserDetailEntity detail = opDetail.orElse(new UserDetailEntity());
        if (detail.getUserDetailId() == null) detail.setUserId(judge.getUserId());
        detail.setCity(city);
        detail.setState(state);
        detail.setCountry(country);
        userDetailRepository.save(detail);

        return "redirect:/judge/profile?success=updated";
    }

    @GetMapping("/judge/changepassword")
    public String judgeChangePassword(
            HttpSession session,
            Model model,
            @RequestParam(value = "success", required = false) String success,
            @RequestParam(value = "error",   required = false) String error) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        model.addAttribute("success", success);
        model.addAttribute("error",   error);
        return "Judge/JudgeChangePassword";
    }

    @PostMapping("/judge/password/update")
    public String judgeUpdatePassword(
            HttpSession session,
            @RequestParam String currentPassword,
            @RequestParam String newPassword,
            @RequestParam String confirmPassword) {

        UserEntity judge = getJudge(session);
        if (judge == null) return "redirect:/login";

        if (!newPassword.equals(confirmPassword)) {
            return "redirect:/judge/changepassword?error=passwordMismatch";
        }

        Optional<UserEntity> opUser = userRepository.findById(judge.getUserId());
        if (opUser.isEmpty() || !opUser.get().getPassword().equals(currentPassword)) {
            return "redirect:/judge/changepassword?error=wrongPassword";
        }

        UserEntity u = opUser.get();
        u.setPassword(newPassword);
        userRepository.save(u);
        session.setAttribute("user", u);

        return "redirect:/judge/changepassword?success=updated";
    }
}

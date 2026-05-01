package com.grownited.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.HackathonDescriptionEntity;
import com.grownited.entity.HackathonEntity;
import com.grownited.entity.HackathonJudgeEntity;
import com.grownited.entity.HackathonPrizeEntity;
import com.grownited.entity.UserEntity;
import com.grownited.repository.HackathonDescriptionRepository;
import com.grownited.repository.HackathonJudgeRepository;
import com.grownited.repository.HackathonPrizeRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.UserRepository;

@Controller
public class HackathonExtraController {

    @Autowired
    HackathonDescriptionRepository hackathonDescriptionRepository;

    @Autowired
    HackathonPrizeRepository hackathonPrizeRepository;

    @Autowired
    HackathonJudgeRepository hackathonJudgeRepository;

    @Autowired
    HackathonRepository hackathonRepository;

    @Autowired
    UserRepository userRepository;

    // ================================
    // DESCRIPTION
    // ================================

    @GetMapping("/ListHackathonDescription")
    public String ListHackathonDescription(@RequestParam Integer hackathonId, Model model) {
        List<HackathonDescriptionEntity> descriptionList =
                hackathonDescriptionRepository.findByHackathonId(hackathonId);

        model.addAttribute("descriptionList", descriptionList);
        model.addAttribute("hackathonId", hackathonId);

        return "ListHackathonDescription";
    }

    @GetMapping("/NewHackathonDescription")
    public String NewHackathonDescription(@RequestParam Integer hackathonId, Model model) {
        model.addAttribute("hackathonId", hackathonId);
        return "NewHackathonDescription";
    }

    @PostMapping("/saveHackathonDescription")
    public String saveHackathonDescription(HackathonDescriptionEntity description) {
        hackathonDescriptionRepository.save(description);
        return "redirect:/ListHackathonDescription?hackathonId=" + description.getHackathonId();
    }

    @GetMapping("/EditHackathonDescription")
    public String EditHackathonDescription(@RequestParam Integer hackathonDescriptionId, Model model) {
        Optional<HackathonDescriptionEntity> op =
                hackathonDescriptionRepository.findById(hackathonDescriptionId);

        if (op.isEmpty()) {
            return "redirect:/ListHackathon";
        }

        model.addAttribute("description", op.get());
        return "EditHackathonDescription";
    }

    // FIXED: redirect casing now matches @GetMapping("/ListHackathonDescription")
    @GetMapping("/DeleteHackathonDescription")
    public String deleteHackathonDescription(@RequestParam Integer hackathonDescriptionId,
                                             @RequestParam Integer hackathonId) {
        hackathonDescriptionRepository.deleteById(hackathonDescriptionId);
        return "redirect:/ListHackathonDescription?hackathonId=" + hackathonId;
    }

    // ================================
    // PRIZE
    // ================================

    @GetMapping("/ListHackathonPrize")
    public String ListHackathonPrize(@RequestParam Integer hackathonId, Model model) {
        List<HackathonPrizeEntity> prizeList =
                hackathonPrizeRepository.findByHackathonIdOrderByHackathonPrizeIdAsc(hackathonId);

        model.addAttribute("prizeList", prizeList);
        model.addAttribute("hackathonId", hackathonId);

        return "ListHackathonPrize";
    }

    // FIXED: mapping changed to capital N to match links in JSP
    @GetMapping("/NewHackathonPrize")
    public String NewHackathonPrize(@RequestParam Integer hackathonId, Model model) {
        model.addAttribute("hackathonId", hackathonId);
        return "NewHackathonPrize";
    }

    @PostMapping("/saveHackathonPrize")
    public String saveHackathonPrize(HackathonPrizeEntity prize) {
        hackathonPrizeRepository.save(prize);
        return "redirect:/ListHackathonPrize?hackathonId=" + prize.getHackathonId();
    }

    @GetMapping("/editHackathonPrize")
    public String editHackathonPrize(@RequestParam Integer hackathonPrizeId, Model model) {
        Optional<HackathonPrizeEntity> op =
                hackathonPrizeRepository.findById(hackathonPrizeId);

        if (op.isEmpty()) {
            return "redirect:/ListHackathon";
        }

        model.addAttribute("prize", op.get());
        return "EditHackathonPrize";
    }

    @GetMapping("/deleteHackathonPrize")
    public String deleteHackathonPrize(@RequestParam Integer hackathonPrizeId,
                                       @RequestParam Integer hackathonId) {
        hackathonPrizeRepository.deleteById(hackathonPrizeId);
        return "redirect:/ListHackathonPrize?hackathonId=" + hackathonId;
    }

    // ================================
    // JUDGE
    // ================================

    @GetMapping("/ManageHackathonJudge")
    public String ManageHackathonJudge(@RequestParam Integer hackathonId,
                                       @RequestParam(required = false) String success,
                                       @RequestParam(required = false) String error,
                                       Model model) {

        Optional<HackathonEntity> opHackathon = hackathonRepository.findById(hackathonId);

        if (opHackathon.isEmpty()) {
            return "redirect:/ListHackathon";
        }

        List<HackathonJudgeEntity> assignedJudges =
                hackathonJudgeRepository.findByHackathonId(hackathonId);

        List<UserEntity> availableJudges = userRepository.findByRole("judge");

        Map<Integer, UserEntity> judgeMap = new HashMap<>();
        for (HackathonJudgeEntity a : assignedJudges) {
            userRepository.findById(a.getUserId())
                    .ifPresent(user -> judgeMap.put(a.getUserId(), user));
        }

        model.addAttribute("hackathon", opHackathon.get());
        model.addAttribute("assignedJudges", assignedJudges);
        model.addAttribute("availableJudges", availableJudges);
        model.addAttribute("judgeMap", judgeMap);
        model.addAttribute("success", success);
        model.addAttribute("error", error);

        return "ManageHackathonJudge";
    }

    @PostMapping("/saveHackathonJudge")
    public String saveHackathonJudge(HackathonJudgeEntity hackathonJudgeEntity) {

        List<HackathonJudgeEntity> existing =
                hackathonJudgeRepository.findByHackathonId(hackathonJudgeEntity.getHackathonId());

        for (HackathonJudgeEntity h : existing) {
            if (h.getUserId().equals(hackathonJudgeEntity.getUserId())) {
                return "redirect:/ManageHackathonJudge?hackathonId="
                        + hackathonJudgeEntity.getHackathonId()
                        + "&error=alreadyAssigned";
            }
        }

        hackathonJudgeRepository.save(hackathonJudgeEntity);

        return "redirect:/ManageHackathonJudge?hackathonId="
                + hackathonJudgeEntity.getHackathonId()
                + "&success=added";
    }

    // FIXED: redirect now matches @GetMapping("/ManageHackathonJudge") exactly
    @GetMapping("/deleteHackathonJudge")
    public String deleteHackathonJudge(@RequestParam Integer hackathonJudgeId,
                                       @RequestParam Integer hackathonId) {
        hackathonJudgeRepository.deleteById(hackathonJudgeId);
        return "redirect:/ManageHackathonJudge?hackathonId=" + hackathonId + "&success=removed";
    }

    // FIXED: assignJudge and removeJudge were referenced in JSP but missing from controller
    @GetMapping("/assignJudge")
    public String assignJudge(@RequestParam Integer userId,
                              @RequestParam Integer hackathonId) {

        boolean alreadyAssigned = hackathonJudgeRepository
                .existsByHackathonIdAndUserId(hackathonId, userId);

        if (alreadyAssigned) {
            return "redirect:/ManageHackathonJudge?hackathonId=" + hackathonId + "&error=alreadyAssigned";
        }

        HackathonJudgeEntity judge = new HackathonJudgeEntity();
        judge.setHackathonId(hackathonId);
        judge.setUserId(userId);
        hackathonJudgeRepository.save(judge);

        return "redirect:/ManageHackathonJudge?hackathonId=" + hackathonId + "&success=assigned";
    }

    @GetMapping("/removeJudge")
    public String removeJudge(@RequestParam Integer userId,
                              @RequestParam Integer hackathonId) {

        List<HackathonJudgeEntity> judges =
                hackathonJudgeRepository.findByHackathonId(hackathonId);

        for (HackathonJudgeEntity j : judges) {
            if (j.getUserId().equals(userId)) {
                hackathonJudgeRepository.deleteById(j.getHackathonJudgeId());
                break;
            }
        }

        return "redirect:/ManageHackathonJudge?hackathonId=" + hackathonId + "&success=removed";
    }
}
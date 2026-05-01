package com.grownited.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.CategoryEntity;
import com.grownited.entity.HackathonDescriptionEntity;
import com.grownited.entity.HackathonEntity;
import com.grownited.entity.HackathonPrizeEntity;
import com.grownited.entity.UserEntity;
import com.grownited.entity.UserTypeEntity;
import com.grownited.repository.CategoryRepository;
import com.grownited.repository.HackathonDescriptionRepository;
import com.grownited.repository.HackathonPrizeRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.UserTypeRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class HackathonController {

    @Autowired HackathonRepository hackathonRepository;
    @Autowired UserTypeRepository userTypeRepository;
    @Autowired HackathonDescriptionRepository hackathonDescriptionRepository;
    @Autowired HackathonPrizeRepository hackathonPrizeRepository;
    @Autowired CategoryRepository categoryRepository;

    // ================================
    // NEW HACKATHON FORM
    // ================================

    @GetMapping("/NewHackathon")
    public String NewHackathon(Model model) {
        model.addAttribute("allUserType", userTypeRepository.findAll());
        model.addAttribute("categoryList", categoryRepository.findByActiveTrue());
        return "NewHackathon";
    }

    // ================================
    // SAVE HACKATHON
    // ================================

    @PostMapping("/saveHackathon")
    public String saveHackathon(
            HackathonEntity hackathonEntity,
            @RequestParam(required = false) String hackathonDetails,
            @RequestParam(required = false) String prizeTitle1,
            @RequestParam(required = false) String prizeDescription1,
            @RequestParam(required = false) String prizeTitle2,
            @RequestParam(required = false) String prizeDescription2,
            @RequestParam(required = false) String prizeTitle3,
            @RequestParam(required = false) String prizeDescription3,
            HttpSession session,
            Model model) {

        try {
            UserEntity currentUser = (UserEntity) session.getAttribute("user");
            if (currentUser != null) {
                hackathonEntity.setUserId(currentUser.getUserId());
            }

            if (hackathonEntity.getLeaderboardPublished() == null) {
                hackathonEntity.setLeaderboardPublished(false);
            }

            hackathonRepository.save(hackathonEntity);
            Integer hackathonId = hackathonEntity.getHackathonId();

            // Save hackathon description
            if (hackathonDetails != null && !hackathonDetails.trim().isEmpty()) {
                HackathonDescriptionEntity desc = new HackathonDescriptionEntity();
                desc.setHackathonId(hackathonId);
                desc.setHackathonDetails(hackathonDetails.trim());
                hackathonDescriptionRepository.save(desc);
            }

            // Save prizes
            savePrizeIfPresent(hackathonId, prizeTitle1, prizeDescription1);
            savePrizeIfPresent(hackathonId, prizeTitle2, prizeDescription2);
            savePrizeIfPresent(hackathonId, prizeTitle3, prizeDescription3);

            return "redirect:/ListHackathon?success=saved";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("allUserType", userTypeRepository.findAll());
            model.addAttribute("categoryList", categoryRepository.findByActiveTrue());
            model.addAttribute("error", "Failed to save hackathon: " + e.getMessage());
            return "NewHackathon";
        }
    }

    // ================================
    // LIST HACKATHON
    // ================================

    @GetMapping("/ListHackathon")
    public String ListHackathon(Model model,
                                @RequestParam(required = false) String success,
                                @RequestParam(required = false) String error) {
        model.addAttribute("allHackthon", hackathonRepository.findAll());
        model.addAttribute("success", success);
        model.addAttribute("error", error);
        return "ListHackathon";
    }

    // ================================
    // DELETE HACKATHON
    // ================================

    @GetMapping("/deleteHackathon")
    public String deleteHackathon(@RequestParam Integer hackathonId) {
        hackathonRepository.deleteById(hackathonId);
        return "redirect:/ListHackathon";
    }

    // ================================
    // VIEW HACKATHON
    // ================================

    @GetMapping("/ViewHackathon")
    public String ViewHackathon(@RequestParam Integer hackathonId, Model model) {
        Optional<HackathonEntity> op = hackathonRepository.findById(hackathonId);
        if (op.isEmpty()) return "redirect:/ListHackathon";

        model.addAttribute("hackathon", op.get());
        model.addAttribute("hackathonDescription",
                hackathonDescriptionRepository.findFirstByHackathonId(hackathonId).orElse(null));
        model.addAttribute("prizeList",
                hackathonPrizeRepository.findByHackathonIdOrderByHackathonPrizeIdAsc(hackathonId));

        return "ViewHackathon";
    }

    // ================================
    // EDIT HACKATHON FORM
    // ================================

    @GetMapping("/editHackathon")
    public String EditHackathon(@RequestParam Integer hackathonId, Model model) {
        Optional<HackathonEntity> op = hackathonRepository.findById(hackathonId);
        if (op.isEmpty()) return "redirect:/ListHackathon";

        List<HackathonPrizeEntity> prizeList =
                hackathonPrizeRepository.findByHackathonIdOrderByHackathonPrizeIdAsc(hackathonId);

        model.addAttribute("hackathon", op.get());
        model.addAttribute("allUserType", userTypeRepository.findAll());
        model.addAttribute("categoryList", categoryRepository.findByActiveTrue());
        model.addAttribute("hackathonDescription",
                hackathonDescriptionRepository.findFirstByHackathonId(hackathonId)
                        .orElse(new HackathonDescriptionEntity()));
        model.addAttribute("prize1", getPrizeOrNew(prizeList, 0));
        model.addAttribute("prize2", getPrizeOrNew(prizeList, 1));
        model.addAttribute("prize3", getPrizeOrNew(prizeList, 2));

        return "EditHackathon";
    }

    // ================================
    // UPDATE HACKATHON
    // ================================

    @PostMapping("/updateHackathon")
    public String UpdateHackathon(HackathonEntity hackathonEntity,
                                  HttpSession session,
                                  Model model) {
        try {
            Optional<HackathonEntity> existing =
                    hackathonRepository.findById(hackathonEntity.getHackathonId());

            if (existing.isPresent()) {
                if (hackathonEntity.getLeaderboardPublished() == null) {
                    hackathonEntity.setLeaderboardPublished(existing.get().getLeaderboardPublished());
                }
                if (hackathonEntity.getUserId() == null) {
                    hackathonEntity.setUserId(existing.get().getUserId());
                }
                hackathonEntity.setCreatedAt(existing.get().getCreatedAt());
            }

            hackathonRepository.save(hackathonEntity);
            return "redirect:/ListHackathon?success=updated";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Failed to update: " + e.getMessage());
            return "EditHackathon";
        }
    }

    // ================================
    // TOGGLE LEADERBOARD
    // ================================

    @GetMapping("/toggleLeaderboardPublish")
    public String toggleLeaderboardPublish(@RequestParam Integer hackathonId) {
        Optional<HackathonEntity> op = hackathonRepository.findById(hackathonId);
        if (op.isEmpty()) return "redirect:/ListHackathon?error=notfound";

        HackathonEntity h = op.get();
        if (!("COMPLETED".equalsIgnoreCase(h.getStatus()) || "COMPLETE".equalsIgnoreCase(h.getStatus()))) {
            return "redirect:/ListHackathon?error=leaderboardNeedsComplete";
        }

        boolean next = !Boolean.TRUE.equals(h.getLeaderboardPublished());
        h.setLeaderboardPublished(next);
        hackathonRepository.save(h);

        return next
                ? "redirect:/ListHackathon?success=leaderboardPublished"
                : "redirect:/ListHackathon?success=leaderboardUnpublished";
    }

    // ================================
    // HELPERS
    // ================================

    private void savePrizeIfPresent(Integer hackathonId, String title, String description) {
        if (title != null && !title.trim().isEmpty()) {
            HackathonPrizeEntity prize = new HackathonPrizeEntity();
            prize.setHackathonId(hackathonId);
            prize.setPrizeTitle(title.trim());
            prize.setPrizeDescription(description != null ? description.trim() : "");
            hackathonPrizeRepository.save(prize);
        }
    }

    private HackathonPrizeEntity getPrizeOrNew(List<HackathonPrizeEntity> list, int index) {
        return list.size() > index ? list.get(index) : new HackathonPrizeEntity();
    }
}

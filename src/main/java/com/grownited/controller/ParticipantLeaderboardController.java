package com.grownited.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import com.grownited.service.Email;
import com.grownited.entity.HackathonEntity;
import com.grownited.entity.HackathonParticipantEntity;
import com.grownited.entity.HackathonTeamEntity;
import com.grownited.entity.HackathonTeamInviteEntity;
import com.grownited.entity.HackathonTeamMemberEntity;
import com.grownited.entity.Leaderboardentity;
import com.grownited.entity.UserEntity;
import com.grownited.repository.HackathonParticipantRepository;
import com.grownited.repository.HackathonRepository;
import com.grownited.repository.HackathonTeamInviteRepository;
import com.grownited.repository.HackathonTeamMemberRepository;
import com.grownited.repository.HackathonTeamRepository;
import com.grownited.repository.LeaderboardRepository;
import com.grownited.repository.UserRepository;

import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

// Class-level prefix = /participant
// ALL method mappings below must NOT repeat /participant/
@Controller
@RequestMapping("/participant")
public class ParticipantLeaderboardController {

    @Autowired private HackathonRepository            hackathonRepository;
    @Autowired private HackathonParticipantRepository hackathonParticipantRepository;
    @Autowired private LeaderboardRepository          leaderboardRepository;
    @Autowired private HackathonTeamRepository        hackathonTeamRepository;
    @Autowired private HackathonTeamMemberRepository  hackathonTeamMemberRepository;
    @Autowired private HackathonTeamInviteRepository  hackathonTeamInviteRepository;
    @Autowired private UserRepository                 userRepository;
    @Autowired
    private Email emailService;

    // ================================
    // LEADERBOARD  →  /participant/leaderboard
    // ================================

    @GetMapping("/LeaderBoard")
    public String leaderBoard(HttpSession session, Model model,
            @RequestParam(value = "hackathonId", required = false) Integer hackathonId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<Leaderboardentity> leaderboard = (hackathonId != null)
                ? leaderboardRepository.findByHackathonIdOrderByScoreDesc(hackathonId)
                : leaderboardRepository.findAllByOrderByScoreDesc();

        for (int i = 0; i < leaderboard.size(); i++) {
            leaderboard.get(i).setRankPosition(i + 1);
        }

        List<HackathonEntity> hackathonList =
                hackathonRepository.findByLeaderboardPublishedTrue();

        model.addAttribute("leaderboard",        leaderboard);
        model.addAttribute("hackathonList",       hackathonList);
        model.addAttribute("selectedHackathonId", hackathonId);

        return "participant/LeaderBoard";
    }

    // ================================
    // HACKATHON DETAIL  →  /participant/hackathon/detail
    // ================================

    @GetMapping("/hackathon/detail")
    public String hackathonDetail(HttpSession session, Model model,
            @RequestParam("id") Integer hackathonId,
            @RequestParam(value = "success", required = false) String success,
            @RequestParam(value = "error",   required = false) String error) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Optional<HackathonEntity> opHack = hackathonRepository.findById(hackathonId);
        if (opHack.isEmpty()) {
            model.addAttribute("error", "notFound");
            return "participant/HackathonDetail";
        }

        boolean alreadyJoined = hackathonParticipantRepository
                .findByParticipantId(user.getUserId())
                .stream()
                .anyMatch(hp -> hp.getHackathonId().equals(hackathonId));

        model.addAttribute("hackathon",     opHack.get());
        model.addAttribute("alreadyJoined", alreadyJoined);
        model.addAttribute("success",       success);
        model.addAttribute("error",         error);

        return "participant/HackathonDetail";
    }

    // ================================
    // JOIN HACKATHON  →  /participant/hackathon/join
    // ================================

    @PostMapping("/hackathon/join")
    public String joinHackathon(HttpSession session,
            @RequestParam("hackathonId") Integer hackathonId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Optional<HackathonEntity> opHack = hackathonRepository.findById(hackathonId);
        if (opHack.isEmpty()) {
            return "redirect:/participant/hackathon/detail?id=" + hackathonId + "&error=notFound";
        }

        String status = opHack.get().getStatus();
        if (!"UPCOMING".equalsIgnoreCase(status) && !"ONGOING".equalsIgnoreCase(status)) {
            return "redirect:/participant/hackathon/detail?id=" + hackathonId + "&error=closed";
        }

        boolean alreadyJoined = hackathonParticipantRepository
                .findByParticipantId(user.getUserId())
                .stream()
                .anyMatch(hp -> hp.getHackathonId().equals(hackathonId));

        if (alreadyJoined) {
            return "redirect:/participant/hackathon/detail?id=" + hackathonId + "&error=alreadyJoined";
        }

        HackathonParticipantEntity hpe = new HackathonParticipantEntity();
        hpe.setHackathonId(hackathonId);
        hpe.setParticipantId(user.getUserId());
        hpe.setJoinedDate(LocalDate.now());
        hackathonParticipantRepository.save(hpe);

        return "redirect:/participant/hackathon/detail?id=" + hackathonId + "&success=joined";
    }

    // ================================
    // SUBMISSION PAGE  →  /participant/submission
    // ================================

    @GetMapping("/submission")
    public String submissionPage(HttpSession session, Model model,
            @RequestParam(value = "hackathonId", required = false) Integer hackathonId,
            @RequestParam(value = "success",     required = false) String success,
            @RequestParam(value = "error",       required = false) String error) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<HackathonParticipantEntity> myHackathons =
                hackathonParticipantRepository.findByParticipantId(user.getUserId());
        model.addAttribute("myHackathons", myHackathons);

        if (hackathonId != null) {
            hackathonRepository.findById(hackathonId)
                    .ifPresent(h -> model.addAttribute("selectedHackathon", h));
        }

        model.addAttribute("success", success);
        model.addAttribute("error",   error);

        return "participant/HackathonSubmission";
    }

    // ================================
    // SAVE SUBMISSION  →  /participant/submission/save
    // ================================

    @PostMapping("/submission/save")
    public String saveSubmission(HttpSession session,
            @RequestParam("hackathonId")  Integer hackathonId,
            @RequestParam("projectTitle") String  projectTitle,
            @RequestParam("description")  String  description,
            @RequestParam(value = "repoUrl",   required = false) String repoUrl,
            @RequestParam(value = "demoUrl",   required = false) String demoUrl,
            @RequestParam(value = "techStack", required = false) String techStack) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        boolean joined = hackathonParticipantRepository
                .findByParticipantId(user.getUserId())
                .stream()
                .anyMatch(hp -> hp.getHackathonId().equals(hackathonId));

        if (!joined) {
            return "redirect:/participant/submission?hackathonId=" + hackathonId + "&error=notJoined";
        }

        Optional<HackathonEntity> opHack = hackathonRepository.findById(hackathonId);
        if (opHack.isPresent() && "COMPLETED".equalsIgnoreCase(opHack.get().getStatus())) {
            return "redirect:/participant/submission?hackathonId=" + hackathonId + "&error=closed";
        }

        // TODO: wire up SubmissionEntity + SubmissionRepository

        return "redirect:/participant/submission?hackathonId=" + hackathonId + "&success=submitted";
    }

    // ================================
    // TEAM PAGE  →  /participant/team
    // FIX: was @GetMapping("/participant/team") — double prefix made actual URL
    //      /participant/participant/team which doesn't exist → 404
    // ================================

    @GetMapping("/team")
    public String teamPage(HttpSession session, Model model,
            @RequestParam(value = "success", required = false) String success,
            @RequestParam(value = "error",   required = false) String error) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        // Load participant's hackathons for team creation dropdown
        List<HackathonParticipantEntity> myHackathons =
                hackathonParticipantRepository.findByParticipantId(user.getUserId());
        model.addAttribute("myHackathons", myHackathons);

        // Find team for this user (as leader or member)
        HackathonTeamEntity team = findTeamForUser(user.getUserId());

        if (team != null) {
            // Load all members as UserEntity list
            List<HackathonTeamMemberEntity> memberEntities =
                    hackathonTeamMemberRepository
                            .findByTeamIdOrderByHackathonTeamMemberIdAsc(team.getHackathonTeamId());

            List<UserEntity> members = new ArrayList<>();
            for (HackathonTeamMemberEntity me : memberEntities) {
                userRepository.findById(me.getMemberId()).ifPresent(members::add);
            }

            // Load pending invites sent BY this team
            List<HackathonTeamInviteEntity> pendingInvites =
                    hackathonTeamInviteRepository
                            .findByTeamIdOrderByHackathonTeamInviteIdDesc(team.getHackathonTeamId())
                            .stream()
                            .filter(i -> "PENDING".equals(i.getInviteStatus()))
                            .toList();

            model.addAttribute("team",           team);
            model.addAttribute("members",        members);
            model.addAttribute("pendingInvites", pendingInvites);
        }

        // FIX: Fetch pending invites FOR this user using BOTH userId AND email
        // Old code looped through myHackathons — if user hadn't joined any hackathon,
        // the loop never ran and invites were never found.
        // Now we fetch directly by userId and by email so it always works.
        if (team == null) {
            List<HackathonTeamInviteEntity> myInvites = new ArrayList<>();

            // 1. Find invites by userId (if invitedUserId was set when invite was created)
            List<HackathonTeamInviteEntity> byUserId =
                    hackathonTeamInviteRepository
                            .findByInvitedUserIdAndInviteStatus(user.getUserId(), "PENDING");
            myInvites.addAll(byUserId);

            // 2. Find invites by email (covers case where invite was sent before user registered,
            //    or invitedUserId was not set)
            List<HackathonTeamInviteEntity> byEmail =
                    hackathonTeamInviteRepository
                            .findByInvitedEmailAndInviteStatus(user.getEmail(), "PENDING");

            // Avoid duplicates — only add email-based invites not already in the list
            for (HackathonTeamInviteEntity inv : byEmail) {
                boolean alreadyAdded = myInvites.stream()
                        .anyMatch(i -> i.getHackathonTeamInviteId()
                                .equals(inv.getHackathonTeamInviteId()));
                if (!alreadyAdded) {
                    myInvites.add(inv);
                }
            }

            model.addAttribute("myInvites", myInvites);
        }

        model.addAttribute("success", success);
        model.addAttribute("error",   error);

        return "participant/ManageTeam";
    }


    // ================================
    // CREATE TEAM  →  /participant/team/create
    // FIX: was @PostMapping("/participant/team/create") — double prefix → 404
    // ================================

    @PostMapping("/team/create")
    public String createTeam(HttpSession session,
            @RequestParam("teamName") String teamName,
            @RequestParam(value = "hackathonId", required = false) Integer hackathonId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        if (hackathonId != null &&
                hackathonTeamRepository.existsByHackathonIdAndTeamLeaderId(
                        hackathonId, user.getUserId())) {
            return "redirect:/participant/team?error=alreadyInTeam";
        }

        if (findTeamForUser(user.getUserId()) != null) {
            return "redirect:/participant/team?error=alreadyInTeam";
        }

        HackathonTeamEntity team = new HackathonTeamEntity();
        team.setTeamName(teamName.trim());
        team.setTeamLeaderId(user.getUserId());
        team.setHackathonId(hackathonId);
        team.setTeamStatus("ACTIVE");
        hackathonTeamRepository.save(team);

        HackathonTeamMemberEntity leader = new HackathonTeamMemberEntity();
        leader.setTeamId(team.getHackathonTeamId());
        leader.setHackathonId(hackathonId);
        leader.setMemberId(user.getUserId());
        leader.setRoleTitle("Leader");
        hackathonTeamMemberRepository.save(leader);

        return "redirect:/participant/team?success=created";
    }

    // ================================
    // INVITE MEMBER  →  /participant/team/invite
    // FIX: was @PostMapping("/participant/team/invite") — double prefix → 404
    // ================================

    @PostMapping("/team/invite")
    public String inviteMember(HttpSession session,
            @RequestParam("teamId") Integer teamId,
            @RequestParam("email")  String email,
            @RequestParam(value = "roleTitle", required = false,
                          defaultValue = "Member") String roleTitle) {

        UserEntity leader = (UserEntity) session.getAttribute("user");
        if (leader == null) return "redirect:/login";

        Optional<HackathonTeamEntity> opTeam = hackathonTeamRepository.findById(teamId);
        if (opTeam.isEmpty() || !opTeam.get().getTeamLeaderId().equals(leader.getUserId())) {
            return "redirect:/participant/team?error=unauthorized";
        }

        HackathonTeamEntity team = opTeam.get();

        long currentSize = hackathonTeamMemberRepository.countByTeamId(teamId);
        if (currentSize >= 5) {
            return "redirect:/participant/team?error=teamFull";
        }

        Optional<UserEntity> opUser = userRepository.findByEmail(email.trim());

        if (hackathonTeamInviteRepository.existsByTeamIdAndInvitedEmailAndInviteStatus(
                teamId, email.trim(), "PENDING")) {
            return "redirect:/participant/team?error=alreadyInvited";
        }

        if (opUser.isPresent() &&
                hackathonTeamInviteRepository.existsByTeamIdAndInvitedUserIdAndInviteStatus(
                        teamId, opUser.get().getUserId(), "PENDING")) {
            return "redirect:/participant/team?error=alreadyInvited";
        }

        HackathonTeamInviteEntity invite = new HackathonTeamInviteEntity();
        invite.setTeamId(teamId);
        invite.setHackathonId(team.getHackathonId());
        invite.setInvitedBy(leader.getUserId());
        invite.setInviteType("EMAIL");
        invite.setInvitedEmail(email.trim());
        invite.setRoleTitle(roleTitle);
        invite.setInviteStatus("PENDING");
        invite.setCreatedAt(LocalDate.now());
        opUser.ifPresent(u -> invite.setInvitedUserId(u.getUserId()));
        hackathonTeamInviteRepository.save(invite);
        
        String leaderName = leader.getFirstName() + " " + leader.getLastName();
        emailService.sendTeamInviteMail(
                email.trim(),
                leaderName,
                team.getTeamName(),
                roleTitle,
                team.getHackathonId()
        );

        return "redirect:/participant/team?success=invited";
    }

    // ================================
    // ACCEPT INVITE  →  /participant/team/invite/accept
    // FIX: was @PostMapping("/participant/team/invite/accept") — double prefix → 404
    // ================================

    @PostMapping("/team/invite/accept")
    public String acceptInvite(HttpSession session,
            @RequestParam("inviteId") Integer inviteId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Optional<HackathonTeamInviteEntity> opInvite =
                hackathonTeamInviteRepository.findById(inviteId);
        if (opInvite.isEmpty()) return "redirect:/participant/team?error=inviteNotFound";

        HackathonTeamInviteEntity invite = opInvite.get();

        if (hackathonTeamMemberRepository.existsByHackathonIdAndMemberId(
                invite.getHackathonId(), user.getUserId())) {
            return "redirect:/participant/team?error=alreadyInTeam";
        }

        HackathonTeamMemberEntity member = new HackathonTeamMemberEntity();
        member.setTeamId(invite.getTeamId());
        member.setHackathonId(invite.getHackathonId());
        member.setMemberId(user.getUserId());
        member.setRoleTitle(invite.getRoleTitle() != null ? invite.getRoleTitle() : "Member");
        hackathonTeamMemberRepository.save(member);

        invite.setInviteStatus("ACCEPTED");
        hackathonTeamInviteRepository.save(invite);

        return "redirect:/participant/team?success=memberAdded";
    }

    // ================================
    // DECLINE INVITE  →  /participant/team/invite/decline
    // FIX: was @PostMapping("/participant/team/invite/decline") — double prefix → 404
    // ================================

    @PostMapping("/team/invite/decline")
    public String declineInvite(HttpSession session,
            @RequestParam("inviteId") Integer inviteId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        hackathonTeamInviteRepository.findById(inviteId).ifPresent(invite -> {
            invite.setInviteStatus("DECLINED");
            hackathonTeamInviteRepository.save(invite);
        });

        return "redirect:/participant/team?success=inviteDeclined";
    }

    // ================================
    // REMOVE MEMBER  →  /participant/team/remove
    // FIX: was @PostMapping("/participant/team/remove") — double prefix → 404
    // ================================

    @PostMapping("/team/remove")
    @Transactional
    public String removeMember(HttpSession session,
            @RequestParam("memberId") Integer memberId,
            @RequestParam("teamId")   Integer teamId) {

        UserEntity leader = (UserEntity) session.getAttribute("user");
        if (leader == null) return "redirect:/login";

        Optional<HackathonTeamEntity> opTeam = hackathonTeamRepository.findById(teamId);
        if (opTeam.isEmpty() || !opTeam.get().getTeamLeaderId().equals(leader.getUserId())) {
            return "redirect:/participant/team?error=unauthorized";
        }

        if (memberId.equals(leader.getUserId())) {
            return "redirect:/participant/team?error=cannotRemoveSelf";
        }

        hackathonTeamMemberRepository
                .findFirstByTeamIdAndMemberId(teamId, memberId)
                .ifPresent(m -> hackathonTeamMemberRepository
                        .deleteById(m.getHackathonTeamMemberId()));

        return "redirect:/participant/team?success=memberRemoved";
    }

    // ================================
    // DELETE TEAM  →  /participant/team/delete
    // FIX: was @PostMapping("/participant/team/delete") — double prefix → 404
    // ================================

    @PostMapping("/team/delete")
    @Transactional
    public String deleteTeam(HttpSession session,
            @RequestParam("teamId") Integer teamId) {

        UserEntity user = (UserEntity) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Optional<HackathonTeamEntity> opTeam = hackathonTeamRepository.findById(teamId);
        if (opTeam.isEmpty() || !opTeam.get().getTeamLeaderId().equals(user.getUserId())) {
            return "redirect:/participant/team?error=unauthorized";
        }

        hackathonTeamMemberRepository.deleteAll(
                hackathonTeamMemberRepository
                        .findByTeamIdOrderByHackathonTeamMemberIdAsc(teamId));
        hackathonTeamRepository.deleteById(teamId);

        return "redirect:/participant/team?success=deleted";
    }

    // ================================
    // HELPER
    // ================================

    private HackathonTeamEntity findTeamForUser(Integer userId) {
        List<HackathonTeamEntity> asLeader =
                hackathonTeamRepository.findByTeamLeaderId(userId);
        if (!asLeader.isEmpty()) return asLeader.get(0);

        List<HackathonTeamMemberEntity> asMember =
                hackathonTeamMemberRepository.findByMemberId(userId);
        if (!asMember.isEmpty()) {
            return hackathonTeamRepository
                    .findById(asMember.get(0).getTeamId())
                    .orElse(null);
        }

        return null;
    }
}

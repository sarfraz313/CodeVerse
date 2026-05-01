package com.grownited.repository;

import com.grownited.entity.HackathonTeamInviteEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface HackathonTeamInviteRepository
        extends JpaRepository<HackathonTeamInviteEntity, Integer> {

    List<HackathonTeamInviteEntity> findByTeamIdOrderByHackathonTeamInviteIdDesc(Integer teamId);

    boolean existsByTeamIdAndInvitedEmailAndInviteStatus(
            Integer teamId, String invitedEmail, String inviteStatus);

    boolean existsByTeamIdAndInvitedUserIdAndInviteStatus(
            Integer teamId, Integer invitedUserId, String inviteStatus);

    Optional<HackathonTeamInviteEntity> findFirstByHackathonIdAndInvitedUserIdAndInviteStatus(
            Integer hackathonId, Integer invitedUserId, String inviteStatus);

    // NEW
    List<HackathonTeamInviteEntity> findByInvitedUserIdAndInviteStatus(
            Integer invitedUserId, String inviteStatus);

    // NEW
    List<HackathonTeamInviteEntity> findByInvitedEmailAndInviteStatus(
            String invitedEmail, String inviteStatus);
}
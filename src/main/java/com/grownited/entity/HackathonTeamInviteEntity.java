package com.grownited.entity;

import java.time.LocalDate;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "hackathon_team_invites")
public class HackathonTeamInviteEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer hackathonTeamInviteId;

    private Integer teamId;
    private Integer hackathonId;
    private Integer invitedBy;
    private String  inviteType;
    private Integer invitedUserId;
    private String  invitedEmail;
    private String  roleTitle;
    private String  inviteStatus;
    private LocalDate createdAt;

    public Integer   getHackathonTeamInviteId()              { return hackathonTeamInviteId; }
    public void      setHackathonTeamInviteId(Integer v)     { this.hackathonTeamInviteId = v; }

    public Integer   getTeamId()                             { return teamId; }
    public void      setTeamId(Integer v)                    { this.teamId = v; }

    public Integer   getHackathonId()                        { return hackathonId; }
    public void      setHackathonId(Integer v)               { this.hackathonId = v; }

    public Integer   getInvitedBy()                          { return invitedBy; }
    public void      setInvitedBy(Integer v)                 { this.invitedBy = v; }

    public String    getInviteType()                         { return inviteType; }
    public void      setInviteType(String v)                 { this.inviteType = v; }

    public Integer   getInvitedUserId()                      { return invitedUserId; }
    public void      setInvitedUserId(Integer v)             { this.invitedUserId = v; }

    public String    getInvitedEmail()                       { return invitedEmail; }
    public void      setInvitedEmail(String v)               { this.invitedEmail = v; }

    public String    getRoleTitle()                          { return roleTitle; }
    public void      setRoleTitle(String v)                  { this.roleTitle = v; }

    public String    getInviteStatus()                       { return inviteStatus; }
    public void      setInviteStatus(String v)               { this.inviteStatus = v; }

    public LocalDate getCreatedAt()                          { return createdAt; }
    public void      setCreatedAt(LocalDate v)               { this.createdAt = v; }
}

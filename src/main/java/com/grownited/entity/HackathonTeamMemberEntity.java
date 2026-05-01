package com.grownited.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "hackathon_team_members")
public class HackathonTeamMemberEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer hackathonTeamMemberId;

    private Integer teamId;
    private Integer hackathonId;
    private Integer memberId;
    private String roleTitle;

    public Integer getHackathonTeamMemberId()            { return hackathonTeamMemberId; }
    public void    setHackathonTeamMemberId(Integer v)   { this.hackathonTeamMemberId = v; }

    public Integer getTeamId()                           { return teamId; }
    public void    setTeamId(Integer v)                  { this.teamId = v; }

    public Integer getHackathonId()                      { return hackathonId; }
    public void    setHackathonId(Integer v)             { this.hackathonId = v; }

    public Integer getMemberId()                         { return memberId; }
    public void    setMemberId(Integer v)                { this.memberId = v; }

    public String  getRoleTitle()                        { return roleTitle; }
    public void    setRoleTitle(String v)                { this.roleTitle = v; }
}

package com.grownited.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "hackathon_team")
public class HackathonTeamEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer hackathonTeamId;

    private Integer hackathonId;
    private Integer teamLeaderId;
    private String teamName;
    private String teamStatus;

    public Integer getHackathonTeamId()                  { return hackathonTeamId; }
    public void    setHackathonTeamId(Integer v)         { this.hackathonTeamId = v; }

    public Integer getHackathonId()                      { return hackathonId; }
    public void    setHackathonId(Integer v)             { this.hackathonId = v; }

    public Integer getTeamLeaderId()                     { return teamLeaderId; }
    public void    setTeamLeaderId(Integer v)            { this.teamLeaderId = v; }

    public String  getTeamName()                         { return teamName; }
    public void    setTeamName(String v)                 { this.teamName = v; }

    public String  getTeamStatus()                       { return teamStatus; }
    public void    setTeamStatus(String v)               { this.teamStatus = v; }
}

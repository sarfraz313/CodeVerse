package com.grownited.entity;

import java.time.LocalDate;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;

@Entity
@Table(name = "hackathon_judge")
public class HackathonJudgeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer hackathonJudgeId;

    private Integer hackathonId;
    private Integer userId;   // references users.userId where role = 'judge'
    private LocalDate assignedAt;

    @PrePersist
    public void prePersist() {
        if (this.assignedAt == null) {
            this.assignedAt = LocalDate.now();
        }
    }

    public Integer getHackathonJudgeId() { return hackathonJudgeId; }
    public void setHackathonJudgeId(Integer hackathonJudgeId) { this.hackathonJudgeId = hackathonJudgeId; }

    public Integer getHackathonId() { return hackathonId; }
    public void setHackathonId(Integer hackathonId) { this.hackathonId = hackathonId; }

    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }

    public LocalDate getAssignedAt() { return assignedAt; }
    public void setAssignedAt(LocalDate assignedAt) { this.assignedAt = assignedAt; }
}

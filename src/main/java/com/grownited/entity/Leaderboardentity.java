package com.grownited.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "leaderboard")
public class Leaderboardentity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "leaderboard_id")
    private Integer leaderboardId;

    @Column(name = "hackathon_id", nullable = false)
    private Integer hackathonId;

    @Column(name = "participant_id", nullable = false)
    private Integer participantId;

    /** Participant's full name – denormalized for quick display */
    @Column(name = "participant_name")
    private String participantName;

    /** Hackathon title – denormalized for quick display */
    @Column(name = "hackathon_title")
    private String hackathonTitle;

    @Column(name = "score")
    private Double score;

    @Column(name = "rank_position")
    private Integer rankPosition;

    @Column(name = "submitted_at")
    private LocalDateTime submittedAt;

    @Column(name = "evaluated_at")
    private LocalDateTime evaluatedAt;

    @Column(name = "evaluator_notes", columnDefinition = "TEXT")
    private String evaluatorNotes;

    // ── Constructors ────────────────────────────────────────────────────────

    public Leaderboardentity() {}

    public Leaderboardentity(Integer hackathonId, Integer participantId,
                             String participantName, String hackathonTitle,
                             Double score) {
        this.hackathonId      = hackathonId;
        this.participantId    = participantId;
        this.participantName  = participantName;
        this.hackathonTitle   = hackathonTitle;
        this.score            = score;
        this.submittedAt      = LocalDateTime.now();
    }

    // ── Getters & Setters ────────────────────────────────────────────────────

    public Integer getLeaderboardId()              { return leaderboardId; }
    public void    setLeaderboardId(Integer v)     { this.leaderboardId = v; }

    public Integer getHackathonId()                { return hackathonId; }
    public void    setHackathonId(Integer v)       { this.hackathonId = v; }

    public Integer getParticipantId()              { return participantId; }
    public void    setParticipantId(Integer v)     { this.participantId = v; }

    public String  getParticipantName()            { return participantName; }
    public void    setParticipantName(String v)    { this.participantName = v; }

    public String  getHackathonTitle()             { return hackathonTitle; }
    public void    setHackathonTitle(String v)     { this.hackathonTitle = v; }

    public Double  getScore()                      { return score; }
    public void    setScore(Double v)              { this.score = v; }

    public Integer getRankPosition()               { return rankPosition; }
    public void    setRankPosition(Integer v)      { this.rankPosition = v; }

    public LocalDateTime getSubmittedAt()          { return submittedAt; }
    public void          setSubmittedAt(LocalDateTime v) { this.submittedAt = v; }

    public LocalDateTime getEvaluatedAt()          { return evaluatedAt; }
    public void          setEvaluatedAt(LocalDateTime v) { this.evaluatedAt = v; }

    public String  getEvaluatorNotes()             { return evaluatorNotes; }
    public void    setEvaluatorNotes(String v)     { this.evaluatorNotes = v; }
}
package com.grownited.repository;

import com.grownited.entity.Leaderboardentity;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface LeaderboardRepository extends JpaRepository<Leaderboardentity, Integer> {

    List<Leaderboardentity> findByHackathonIdOrderByScoreDesc(Integer hackathonId);

    List<Leaderboardentity> findAllByOrderByScoreDesc();

    Optional<Leaderboardentity> findByHackathonIdAndParticipantId(Integer hackathonId, Integer participantId);

    List<Leaderboardentity> findByParticipantIdOrderByScoreDesc(Integer participantId);

    @Query("SELECT l FROM Leaderboardentity l WHERE l.hackathonId = :hackathonId ORDER BY l.score DESC")
    List<Leaderboardentity> findTopByHackathonId(@Param("hackathonId") Integer hackathonId, Pageable pageable);

    @Query("SELECT MIN(l.rankPosition) FROM Leaderboardentity l WHERE l.participantId = :participantId")
    Integer findBestRankByParticipantId(@Param("participantId") Integer participantId);

    long countByParticipantId(Integer participantId);

    void deleteByHackathonId(Integer hackathonId);
}

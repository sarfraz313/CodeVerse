package com.grownited.repository;

import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.grownited.entity.HackathonResultEntity;

@Repository
public interface HackathonResultRepository extends JpaRepository<HackathonResultEntity, Integer> {

    List<HackathonResultEntity> findByHackathonId(Integer hackathonId);

    List<HackathonResultEntity> findByJudgeId(Integer judgeId);

    List<HackathonResultEntity> findByHackathonIdAndJudgeId(Integer hackathonId, Integer judgeId);

    Optional<HackathonResultEntity> findByHackathonIdAndTeamId(Integer hackathonId, Integer teamId);

    long countByJudgeId(Integer judgeId);

    long countByHackathonId(Integer hackathonId);
}

package com.grownited.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.grownited.entity.HackathonJudgeEntity;

@Repository
public interface HackathonJudgeRepository extends JpaRepository<HackathonJudgeEntity, Integer> {

    // Find all hackathons assigned to a judge
    List<HackathonJudgeEntity> findByUserId(Integer userId);

    // Find all judges assigned to a hackathon
    List<HackathonJudgeEntity> findByHackathonId(Integer hackathonId);

    // Check if a judge is already assigned — used in HackathonExtraController.assignJudge()
    boolean existsByHackathonIdAndUserId(Integer hackathonId, Integer userId);
}

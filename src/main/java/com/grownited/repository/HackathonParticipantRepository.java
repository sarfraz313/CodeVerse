package com.grownited.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.grownited.entity.HackathonParticipantEntity;

@Repository
public interface HackathonParticipantRepository extends JpaRepository<HackathonParticipantEntity, Integer> {

	List<HackathonParticipantEntity> findByParticipantId(Integer participantId);
	
	List<HackathonParticipantEntity> findByHackathonId(Integer hackathonId);

	boolean existsByHackathonIdAndParticipantId(Integer hackathonId, Integer participantId);
}
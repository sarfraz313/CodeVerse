package com.grownited.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.grownited.entity.HackathonEntity;

@Repository
public interface HackathonRepository extends JpaRepository<HackathonEntity, Integer> {

    // ================================
    // 1. FILTER BY STATUS
    // ================================
    List<HackathonEntity> findByStatus(String status);

    // ================================
    // 2. FILTER BY PAYMENT TYPE
    // ================================
    List<HackathonEntity> findByPayment(String payment);

    // ================================
    // 3. FILTER BY EVENT TYPE
    // ================================
    List<HackathonEntity> findByEventType(String eventType);

    // ================================
    // 4. GET USER CREATED HACKATHONS
    // ================================
    List<HackathonEntity> findByUserId(Integer userId);

    // ================================
    // 5. GET ONLY PUBLISHED LEADERBOARD
    // ================================
    List<HackathonEntity> findByLeaderboardPublishedTrue();

    // ================================
    // 6. SORT BY LATEST (CREATED DATE)
    // ================================
    List<HackathonEntity> findAllByOrderByCreatedAtDesc();
    
    

}
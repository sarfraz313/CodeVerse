package com.grownited.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.grownited.entity.UserEntity;

@Repository
public interface UserRepository extends JpaRepository<UserEntity, Integer> {

    // 🔐 Login
    Optional<UserEntity> findByEmailAndPassword(String email, String password);

    // 📧 Find by email (for forgot password / validation)
    Optional<UserEntity> findByEmail(String email);

    // 👥 Get users by role (IMPORTANT for your judge error)
    List<UserEntity> findByRole(String role);

    // 📱 Optional - find by contact number
    Optional<UserEntity> findByContactNum(String contactNum);

    // 📊 Optional - active users
    List<UserEntity> findByActive(Boolean active);

}
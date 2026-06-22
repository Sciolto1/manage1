package com.hrms.repository;

import com.hrms.entity.Position;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PositionRepository extends JpaRepository<Position, Integer> {

    List<Position> findByStatus(Integer status);

    boolean existsByPositionName(String positionName);
}
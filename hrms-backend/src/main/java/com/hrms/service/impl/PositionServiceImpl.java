package com.hrms.service.impl;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Position;
import com.hrms.repository.PositionRepository;
import com.hrms.service.PositionService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class PositionServiceImpl implements PositionService {

    private final PositionRepository positionRepository;

    public PositionServiceImpl(PositionRepository positionRepository) {
        this.positionRepository = positionRepository;
    }

    @Override
    public ResponseDTO<List<Position>> list() {
        List<Position> positions = positionRepository.findByStatus(1);
        return ResponseDTO.success(positions);
    }

    @Override
    public ResponseDTO<Position> getById(Integer id) {
        Optional<Position> posOpt = positionRepository.findById(id);
        if (posOpt.isEmpty()) {
            return ResponseDTO.error(404, "Position not found");
        }
        return ResponseDTO.success(posOpt.get());
    }

    @Override
    @Transactional
    public ResponseDTO<?> create(Position position) {
        if (positionRepository.existsByPositionName(position.getPositionName())) {
            return ResponseDTO.error(400, "Position name already exists");
        }
        positionRepository.save(position);
        return ResponseDTO.success("Position created successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> update(Integer id, Position position) {
        Optional<Position> posOpt = positionRepository.findById(id);
        if (posOpt.isEmpty()) {
            return ResponseDTO.error(404, "Position not found");
        }

        Position existing = posOpt.get();
        if (!existing.getPositionName().equals(position.getPositionName()) &&
            positionRepository.existsByPositionName(position.getPositionName())) {
            return ResponseDTO.error(400, "Position name already exists");
        }

        existing.setPositionName(position.getPositionName());
        existing.setDescription(position.getDescription());
        existing.setLevel(position.getLevel());
        positionRepository.save(existing);

        return ResponseDTO.success("Position updated successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> delete(Integer id) {
        Optional<Position> posOpt = positionRepository.findById(id);
        if (posOpt.isEmpty()) {
            return ResponseDTO.error(404, "Position not found");
        }
        Position position = posOpt.get();
        position.setStatus(0);
        positionRepository.save(position);
        return ResponseDTO.success("Position deleted successfully");
    }
}
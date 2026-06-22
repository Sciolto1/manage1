package com.hrms.controller;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Position;
import com.hrms.service.PositionService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/positions")
public class PositionController {

    private final PositionService positionService;

    public PositionController(PositionService positionService) {
        this.positionService = positionService;
    }

    @GetMapping
    public ResponseDTO<List<Position>> list() {
        return positionService.list();
    }

    @GetMapping("/{id}")
    public ResponseDTO<Position> getById(@PathVariable Integer id) {
        return positionService.getById(id);
    }

    @PostMapping
    public ResponseDTO<?> create(@RequestBody Position position) {
        return positionService.create(position);
    }

    @PutMapping("/{id}")
    public ResponseDTO<?> update(@PathVariable Integer id, @RequestBody Position position) {
        return positionService.update(id, position);
    }

    @DeleteMapping("/{id}")
    public ResponseDTO<?> delete(@PathVariable Integer id) {
        return positionService.delete(id);
    }
}
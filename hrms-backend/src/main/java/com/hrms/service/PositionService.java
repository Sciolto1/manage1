package com.hrms.service;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Position;

import java.util.List;

public interface PositionService {

    ResponseDTO<List<Position>> list();

    ResponseDTO<Position> getById(Integer id);

    ResponseDTO<?> create(Position position);

    ResponseDTO<?> update(Integer id, Position position);

    ResponseDTO<?> delete(Integer id);
}
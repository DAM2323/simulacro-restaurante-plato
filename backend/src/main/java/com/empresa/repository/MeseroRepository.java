package com.empresa.repository;

import com.empresa.entity.Mesero;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MeseroRepository extends JpaRepository<Mesero, Integer> {
}
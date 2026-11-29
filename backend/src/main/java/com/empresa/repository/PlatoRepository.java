package com.empresa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.empresa.dto.PlatoReporteDto;
import com.empresa.entity.Plato;

public interface PlatoRepository extends JpaRepository<Plato, Integer> {

	// Consulta por 2 campos: nombre (LIKE) y categoria (-1 = todas)
	@Query("SELECT p FROM Plato p JOIN FETCH p.categoria c "
			+ "WHERE LOWER(p.nombre) LIKE LOWER(:nombre) "
			+ "AND (:idCategoria = -1 OR c.idDataCatalogo = :idCategoria) "
			+ "ORDER BY p.idPlato")
	List<Plato> consultaPorNombreYCategoria(@Param("nombre") String nombre, @Param("idCategoria") int idCategoria);

	// Reporte: cantidad de platos por categoria
	@Query("SELECT new com.empresa.dto.PlatoReporteDto(c.descripcion, COUNT(p)) "
			+ "FROM Plato p JOIN p.categoria c "
			+ "GROUP BY c.descripcion ORDER BY c.descripcion")
	List<PlatoReporteDto> reportePlatosPorCategoria();
}

package com.alondra_vasquez.canciones.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.alondra_vasquez.canciones.models.Cancion;

@Repository
public interface RepositorioCanciones extends CrudRepository<Cancion, Long>{
    List<Cancion> findAll();

    void deleteById(Long id);
}

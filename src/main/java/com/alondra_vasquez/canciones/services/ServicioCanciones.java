package com.alondra_vasquez.canciones.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.alondra_vasquez.canciones.models.Cancion;
import com.alondra_vasquez.canciones.repositories.RepositorioCanciones;

@Service
public class ServicioCanciones {
    
    @Autowired
    private RepositorioCanciones repositorioCanciones;

    public List<Cancion> obtenerTodasLasCanciones(){
        return (List<Cancion>) this.repositorioCanciones.findAll();
    }

    public Cancion obtenerCancionPorId(Long id){
        return this.repositorioCanciones.findById(id).orElse(null);
    }

    public Cancion agregarCancion(Cancion cancion){
        return this.repositorioCanciones.save(cancion);
    }

    public Cancion actualizaCancion(Cancion cancion){
        return this.repositorioCanciones.save(cancion);
    }

    public void eliminarCancion(Long id){
        this.repositorioCanciones.deleteById(id);
    }

}

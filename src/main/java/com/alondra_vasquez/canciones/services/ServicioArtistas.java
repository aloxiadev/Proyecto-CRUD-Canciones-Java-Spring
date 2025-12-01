package com.alondra_vasquez.canciones.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.alondra_vasquez.canciones.models.Artista;
import com.alondra_vasquez.canciones.repositories.RepositorioArtistas;

@Service
public class ServicioArtistas {
    
    @Autowired
    private RepositorioArtistas repositorioArtistas;

    public List<Artista> obtenerTodosLosArtistas(){
        return (List<Artista>) this.repositorioArtistas.findAll(); 
    }

    public Artista obtenerArtistaPorId(Long id){
        return this.repositorioArtistas.findById(id).orElse(null);
    }

    public Artista agregarArtista(Artista artista){
        return this.repositorioArtistas.save(artista);
    }
}

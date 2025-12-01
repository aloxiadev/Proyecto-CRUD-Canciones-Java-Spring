package com.alondra_vasquez.canciones.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import com.alondra_vasquez.canciones.models.Artista;

import com.alondra_vasquez.canciones.services.ServicioArtistas;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.PostMapping;





@Controller
public class ControladorArtistas {
    
    @Autowired ServicioArtistas servicioArtistas;

    @GetMapping("/artistas")
    public String desplegarArtistas(Model modelo) {
        List<Artista> listaArtistas = this.servicioArtistas.obtenerTodosLosArtistas();
        modelo.addAttribute("listaArtistas", listaArtistas);
        return "artistas.jsp";
    }

    @GetMapping("/artistas/detalle/{idArtista}")
    public String desplegarDetalleArtista(@PathVariable("idArtista") Long idArtista, Model modelo) {
        Artista artista = this.servicioArtistas.obtenerArtistaPorId(idArtista);
        modelo.addAttribute("artista", artista);
        return "detalleArtista.jsp";
    }

    @GetMapping("/artistas/formulario/agregar")
    public String formularioAgregarArtista(Model modelo) {
        modelo.addAttribute("artista", new Artista());
        return "agregarArtista.jsp";
    }

    @PostMapping("/artistas/procesa/agregar")
    public String procesarAgregarArtista(@Valid @ModelAttribute("artista") Artista artista, 
                                        BindingResult validaciones) {
        if(validaciones.hasErrors()){
            return "agregarArtista.jsp";
        }

        this.servicioArtistas.agregarArtista(artista);
        return "redirect:/artistas";
    }
    
    
}

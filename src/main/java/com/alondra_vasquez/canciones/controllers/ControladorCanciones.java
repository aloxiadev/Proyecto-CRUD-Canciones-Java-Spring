package com.alondra_vasquez.canciones.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;

import com.alondra_vasquez.canciones.models.Artista;
import com.alondra_vasquez.canciones.models.Cancion;
import com.alondra_vasquez.canciones.services.ServicioArtistas;
import com.alondra_vasquez.canciones.services.ServicioCanciones;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestParam;


@Controller
public class ControladorCanciones {
    
    @Autowired ServicioCanciones servicioCanciones;
    @Autowired ServicioArtistas servicioArtistas;

    @GetMapping("/canciones")
    public String desplegarCanciones(Model modelo) {
        List<Cancion> listaCanciones = this.servicioCanciones.obtenerTodasLasCanciones();
        modelo.addAttribute("listaCanciones", listaCanciones);
        return "canciones.jsp";
    }
    
    @GetMapping("/canciones/detalle/{id}")
    public String desplegarDetalleCancion(@PathVariable Long id, Model modelo) {
        Cancion cancion = this.servicioCanciones.obtenerCancionPorId(id);
        modelo.addAttribute("cancion", cancion);
        return "detalleCancion.jsp";
    }

    @GetMapping("/canciones/formulario/agregar")
    public String formularioAgregarCancion(Model modelo) {
        modelo.addAttribute("cancion", new Cancion());
        List<Artista> listaArtistas = servicioArtistas.obtenerTodosLosArtistas();
        modelo.addAttribute("listaArtistas", listaArtistas);
        return "agregarCancion.jsp";
    }

    @PostMapping("/canciones/procesa/agregar")
    public String procesarAgregarCancion(@Valid @ModelAttribute("cancion") Cancion cancion, 
                                        BindingResult validaciones,
                                        @RequestParam("idArtista") Long idArtista, Model modelo) {
        
        if (idArtista == null) {
            validaciones.rejectValue("artista", "error.cancion", "Debe seleccionar un artista.");
        }
        if(validaciones.hasErrors()){
            List<Artista> listaArtistas = servicioArtistas.obtenerTodosLosArtistas();
            modelo.addAttribute("listaArtistas", listaArtistas);
            return "agregarCancion.jsp";
        }

        
        Artista artista = servicioArtistas.obtenerArtistaPorId(idArtista);
        cancion.setArtista(artista);

        this.servicioCanciones.agregarCancion(cancion);
        return "redirect:/canciones";
    }

    @GetMapping("/canciones/formulario/editar/{id}")
    public String formularioEditarCancion(@PathVariable Long id, Model modelo){ 
        Cancion cancionActual = servicioCanciones.obtenerCancionPorId(id);
        modelo.addAttribute("cancion", cancionActual);

        List<Artista> listaArtistas = servicioArtistas.obtenerTodosLosArtistas();
        modelo.addAttribute("listaArtistas", listaArtistas);

        return "editarCancion.jsp";
    }

    @PutMapping("/canciones/procesa/editar/{id}")
    public String procesarEditarCancion(@Valid @ModelAttribute("cancion") Cancion cancion, 
                                        BindingResult validaciones,
                                        @PathVariable("id") Long id,
                                        @RequestParam("idArtista") Long idArtista) {
        if(validaciones.hasErrors()){
            return "editarCancion.jsp";
        }

        Artista artista = servicioArtistas.obtenerArtistaPorId(idArtista);
        cancion.setArtista(artista);
        
        cancion.setId(id);
        this.servicioCanciones.actualizaCancion(cancion);
        return "redirect:/canciones";
    }

    @DeleteMapping("/canciones/eliminar/{id}")
    public String procesarEliminarCancion(@PathVariable("id") Long id){
        this.servicioCanciones.eliminarCancion(id);
        return "redirect:/canciones";
    }

    
}

package com.alondra_vasquez.canciones.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;

import com.alondra_vasquez.canciones.models.Cancion;
import com.alondra_vasquez.canciones.services.ServicioCanciones;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;


@Controller
public class ControladorCanciones {
    
    @Autowired ServicioCanciones servicioCanciones;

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
        return "agregarCancion.jsp";
    }

    @PostMapping("/canciones/procesa/agregar")
    public String procesarAgregarCancion(@Valid @ModelAttribute("cancion") Cancion cancion, 
                                        BindingResult validaciones) {
        if(validaciones.hasErrors()){
            return "agregarCancion.jsp";
        }

        this.servicioCanciones.agregarCancion(cancion);
        return "redirect:/canciones";
    }

    @GetMapping("/canciones/formulario/editar/{id}")
    public String formularioEditarCancion(@ModelAttribute("cancion") Cancion cancion,
                                        @PathVariable("id") Long id,
                                        Model modelo){ 
        Cancion cancionActual = this.servicioCanciones.obtenerCancionPorId(id);
        modelo.addAttribute("cancion", cancionActual);
        return "editarCancion.jsp";
    }

    @PutMapping("/canciones/procesa/editar/{id}")
    public String procesarEditarCancion(@Valid @ModelAttribute("cancion") Cancion cancion, 
                                        BindingResult validaciones,
                                        @PathVariable("id") Long id) {
        if(validaciones.hasErrors()){
            return "editarCancion.jsp";
        }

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

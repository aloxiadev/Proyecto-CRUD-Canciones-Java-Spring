<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Artistas</title>
        <link rel="stylesheet" href="/css/stylesCanciones.css">
    </head>
    <body>
	    <nav class="nav_principal">
            <h1 class="titulo_principal">Musicfy</h1>
            <a href="/canciones/formulario/agregar">
                <button>Agregar Canción</button>
            </a>
            <a href="/artistas/formulario/agregar">
                <button>Agregar Artista</button>
            </a>
        </nav>
	    <div class="container">
            <h2 class="titulo_secundario">Agregar Artistas:</h1>

        <form:form class="form_general" action="/artistas/procesa/agregar" method="POST" modelAttribute="artista">
            
            <div class="form_position">
                <form:label path="nombre">Nombre:</form:label>
                <form:input type="text" path="nombre"/>
            </div>
                <form:errors path="nombre" cssClass="error-msg"/>

                <div class="form_position">
                <form:label path="apellido">Apellido:</form:label>
                <form:input type="text" path="apellido"/>
            </div>
                <form:errors path="apellido" cssClass="error-msg"/>

                <div class="form_position">
                <form:label path="biografia">Biografia:</form:label>
                <form:input type="text" path="biografia"/>
            </div>
                <form:errors path="biografia" cssClass="error-msg"/>
    
            
            <input class="btn detalles" type="submit" value="Agregar"/>
        </form:form>    

        <a class="btn volver" href="/artistas">Volver a la lista de artistas</a>
    </body>
</html>
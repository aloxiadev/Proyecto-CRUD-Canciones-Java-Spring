<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="ISO-8859-1">
        <title>Canciones</title>
        <link rel="stylesheet" href="/css/stylesCanciones.css">
    </head>
    <body>
	    <nav class="nav_principal">
            <h1 class="titulo_principal">Musicfy</h1>
            <a href="/canciones/formulario/agregar">
                <button>Agregar Canción</button>
            </a>
        </nav>
	    <div class="container">
            <h2 class="titulo_secundario">Agregar Canción:</h1>

        <form:form class="form_general" action="/canciones/procesa/agregar" method="POST" modelAttribute="cancion">
            <div class="form_position">
                <form:label path="titulo">Titulo:</form:label>
                <form:input type="text" path="titulo"/>
            </div>
                <form:errors path="titulo" cssClass="error-msg"/>
            
            <div class="form_position">
                <form:label path="artista">Artista:</form:label>
                <form:input type="text" path="artista"/>
            </div>
                <form:errors path="artista" cssClass="error-msg"/>
            
            <div class="form_position">
                <form:label path="album">Album:</form:label>
                <form:input type="text" path="album"/>
            </div>
                <form:errors path="album" cssClass="error-msg"/>
            
            <div class="form_position">
                <form:label path="genero">Genero:</form:label>
                <form:input type="text" path="genero"/>
            </div>
                <form:errors path="genero" cssClass="error-msg"/>
            
            <div class="form_position">
                <form:label path="idioma">Idioma:</form:label>
                <form:input type="text" path="idioma"/>
            </div>
                <form:errors path="idioma" cssClass="error-msg"/>
            <input class="btn detalles" type="submit" value="Agregar"/>
        </form:form>    

        <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
    </body>
</html>
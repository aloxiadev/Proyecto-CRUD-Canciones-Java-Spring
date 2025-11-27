<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="ISO-8859-1">
        <title>Editar Canción</title>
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
            <h2 class="titulo_secundario">Editar Canción:</h1>

            <form:form class="form_general" action="/canciones/procesa/editar/${cancion.id}" method="POST" modelAttribute="cancion">
                    <input type="hidden" name="_method" value="PUT"/>
                <div class="form_position">
                    <form:label path="titulo">Titulo:</form:label>
                    <form:input type="text" path="titulo" id="titulo" name="titulo" value="${cancion.titulo}"/>
                </div>
                    <form:errors path="titulo" cssClass="error-msg"/>               
                <div class="form_position">
                    <form:label path="artista">Artista:</form:label>
                    <form:input type="text" path="artista" id="artista" name="artista" value="${cancion.artista}"/>
                </div>
                    <form:errors path="artista" cssClass="error-msg"/>
                <div class="form_position">
                    <form:label path="album">Album:</form:label>
                    <form:input type="text" path="album" id="album" name="album" value="${cancion.album}"/>
                </div>
                    <form:errors path="album" cssClass="error-msg"/>
                <div class="form_position">
                    <form:label path="genero">Genero:</form:label>
                    <form:input type="text" path="genero" id="genero" name="genero" value="${cancion.genero}"/>
                    
                </div>
                    <form:errors path="genero" cssClass="error-msg"/>
                <div class="form_position">
                    <form:label path="idioma">Idioma:</form:label>
                    <form:input type="text" path="idioma" id="idioma" name="idioma" value="${cancion.idioma}"/>
                </div>
                <form:errors path="idioma" cssClass="error-msg"/>
                <input type="hidden" name="id" value="${cancion.id}"/>
               
                <input class="btn editar" type="submit" value="Editar"/>
               
            </form:form>    

            <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
        </div>
    </body>
</html>
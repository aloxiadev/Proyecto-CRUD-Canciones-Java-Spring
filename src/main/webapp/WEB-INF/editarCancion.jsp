<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Editar Canción</title>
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
            <h2 class="titulo_secundario">Editar Canción:</h1>

            <form:form class="form_general" action="/canciones/procesa/editar/${cancion.id}" method="POST" modelAttribute="cancion">
                    <input type="hidden" name="_method" value="PUT"/>
                <div class="form_position">
                    <form:label path="titulo">Titulo:</form:label>
                    <form:input type="text" path="titulo" id="titulo" name="titulo" value="${cancion.titulo}"/>
                </div>
                    <form:errors path="titulo" cssClass="error-msg"/>               
                
                <div class="form_position">
                    <label for="idArtista">Artista:</label>
                    <select name="idArtista" class="form-control" required>
                        <option value="0" disabled ${cancion.artista == null ? "selected" : ""}>-- Seleccionar Artista --</option>
                        <c:forEach var="artista" items="${listaArtistas}">
                            <option value="${artista.id}" 
                                ${cancion.artista != null && cancion.artista.id == artista.id ? "selected" : ""}>
                                ${artista.nombre} ${artista.apellido}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                    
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
               <input type="hidden" name="idArtista" value="${artista.id}"/>
                <input class="btn editar" type="submit" value="Editar"/>
               
            </form:form>    

            <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
        </div>
    </body>
</html>
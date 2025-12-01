<%@ page contentType="text/html;charset=UTF-8" language="java"%>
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
	    <h2 class="titulo_secundario">Lista de Artistas</h2>
		<table class="tabla-canciones">
        <thead>
            <tr>
                <th>Nombre Artista</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="artista" items="${listaArtistas}">
                <tr>
                    <td>${artista.nombre} ${artista.apellido}</td>
                    <td class="acciones">
                        <a class="btn detalles" href="/artistas/detalle/${artista.id}">Detalles</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
    </div>
       <script src="/js/script.js"></script>  
    </body>
</html>
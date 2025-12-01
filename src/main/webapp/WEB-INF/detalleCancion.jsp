<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="ISO-8859-1">
        <title>Detalle Canciones</title>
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
            <h2 class="titulo_secundario">Detalle de Canción</h1>
            <table class="tabla-detalle">
                <tr>
                    <th>Nombre</th>
                    <td>${cancion.titulo}</td>
                </tr>
                <tr>
                    <th>Artista</th>
                    <td>${cancion.artista.nombre} ${cancion.artista.apellido}</td>
                </tr>
                <tr>
                    <th>Álbum</th>
                    <td>${cancion.album}</td>
                </tr>
                <tr>
                    <th>Género</th>
                    <td>${cancion.genero}</td>
                </tr>
                <tr>
                    <th>Idioma</th>
                    <td>${cancion.idioma}</td>
                </tr>
                <tr>
                    <th>Fecha Creación</th>
                    <td>${cancion.fechaCreacion}</td>
                </tr>
                <tr>
                    <th>Fecha Actualización</th>
                    <td>${cancion.fechaActualizacion}</td>
                </tr>
            </table>
            <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
        </div>
    </body>
</html>
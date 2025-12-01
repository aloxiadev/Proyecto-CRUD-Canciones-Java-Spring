<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="ISO-8859-1">
        <title>Detalle Artista</title>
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
            <h2 class="titulo_secundario">Detalle de Artista</h1>
            <table class="tabla-detalle">

                <tr>
                    <th>Artista</th>
                    <td>${artista.nombre} ${artista.apellido}</td>
                </tr>
                <tr>
                    <th>Biografía</th>
                    <td>${artista.biografia}</td>
                </tr>
                <tr>
                    <th>Fecha Creación</th>
                    <td>${artista.fechaCreacion}</td>
                </tr>
                <tr>
                    <th>Fecha Actualización</th>
                    <td>${artista.fechaActualizacion}</td>
                </tr>
            </table>

            <h3>Canciones del artista</h3>
            <c:if test="${not empty artista.listaCanciones}">
                <table class="tabla-canciones">
                    <thead>
                        <tr>
                            <th>Título</th>
                            <th>Álbum</th>
                            <th>Género</th>
                            <th>Idioma</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cancion" items="${artista.listaCanciones}">
                            <tr>
                                <td>${cancion.titulo}</td>
                                <td>${cancion.album}</td>
                                <td>${cancion.genero}</td>
                                <td>${cancion.idioma}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${empty artista.listaCanciones}">
                <p>Este artista no tiene canciones registradas.</p>
            </c:if>

            <a class="btn volver" href="/canciones">Volver a la lista de canciones</a>
        
        </div>
    </body>
</html>
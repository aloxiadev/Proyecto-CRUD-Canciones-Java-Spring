<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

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
            <a href="/artistas/formulario/agregar">
                <button>Agregar Artista</button>
            </a>
        </nav>

    <div class="container">    
	    <h2 class="titulo_secundario">Lista de Canciones</h2>
		<table class="tabla-canciones">
        <thead>
            <tr>
                <th>Título</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="cancion" items="${listaCanciones}">
                <tr>
                    <td>${cancion.titulo}</td>
                    <td class="acciones">
                        <a class="btn detalles" href="/canciones/detalle/${cancion.id}">Detalles</a>
                        <a class="btn editar" href="/canciones/formulario/editar/${cancion.id}">Editar</a>

                        <form action="/canciones/eliminar/${cancion.id}" method="POST" class="form-eliminar">
                            <input type="hidden" name="_method" value="DELETE"/>
                            <button class="btn eliminar">Eliminar</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    </div>
       <script src="/js/script.js"></script>  
    </body>
</html>
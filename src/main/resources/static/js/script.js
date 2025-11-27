document.addEventListener("DOMContentLoaded", function() {
    const formsEliminar = document.querySelectorAll(".form-eliminar");

    formsEliminar.forEach(form => {
        form.addEventListener("submit", function(event) {
            const confirmado = confirm("¿Estás seguro de que deseas eliminar esta canción?");
            if (!confirmado) {
                event.preventDefault(); 
            }
        });
    });
});
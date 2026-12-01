document.addEventListener('DOMContentLoaded', function () {
    const form = document.getElementById('formSucursal');
    if (!form) {
        return;
    }

    const dni = document.getElementById('dniGerente');
    if (dni) {
        dni.addEventListener('input', function () {
            dni.value = dni.value.replace(/\D/g, '').slice(0, 8);
        });
    }

    form.addEventListener('submit', function (event) {
        if (!form.checkValidity()) {
            event.preventDefault();
            event.stopPropagation();
        }
        form.classList.add('was-validated');
    });
});

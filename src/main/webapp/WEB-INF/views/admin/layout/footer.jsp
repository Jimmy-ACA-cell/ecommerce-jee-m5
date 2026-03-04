</main>

<footer class="text-center text-muted py-3 mt-5">
    <div class="container">
        <p class="mb-0">
            <small>&copy; 2025 Sello de Autor, Panel de Administración.</small>
        </p>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<!-- Script para ocultar las alertas automáticamente después de 4 segundos -->
<script>
    document.addEventListener('DOMContentLoaded', function () {
        setTimeout(function () {
            let alert = document.querySelector('.alert-dismissible');
            if (alert && typeof bootstrap !== 'undefined') {
                let bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }
        }, 4000);
    });
</script>
</body>

</html>
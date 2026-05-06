document.addEventListener('DOMContentLoaded', () => {
    const newCheckbox = document.querySelector('#modalCatalogNew .toggle__input');
    if (newCheckbox) {
        // Инициализация чекбокса на основе URL
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('new') === '1') {
            newCheckbox.checked = true;
        }

        // Обработчик изменения чекбокса
        newCheckbox.addEventListener('change', function() {
            const url = new URL(window.location.href);
            const params = new URLSearchParams(url.search);

            if (this.checked) {
                params.set('new', '1');
            } else {
                params.delete('new');
            }

            url.search = params.toString();
            window.location.href = url.toString();
        });
    }
});
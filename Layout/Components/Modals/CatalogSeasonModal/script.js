document.addEventListener('DOMContentLoaded', () => {
    const seasonCheckbox = document.querySelector('#modalCatalogSeason .toggle__input');
    if (seasonCheckbox) {
        // Инициализация чекбокса на основе URL
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('season') === '1') {
            seasonCheckbox.checked = true;
        }

        // Обработчик изменения чекбокса
        seasonCheckbox.addEventListener('change', function() {
            const url = new URL(window.location.href);
            const params = new URLSearchParams(url.search);

            if (this.checked) {
                params.set('season', '1');
            } else {
                params.delete('season');
            }

            url.search = params.toString();
            window.location.href = url.toString();
        });
    }
});
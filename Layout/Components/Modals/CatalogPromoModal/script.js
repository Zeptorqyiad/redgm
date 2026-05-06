document.addEventListener('DOMContentLoaded', () => {
    const promoCheckbox = document.querySelector('#modalCatalogPromo .toggle__input');
    if (promoCheckbox) {
        // Инициализация чекбокса на основе URL
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('promo') === '1') {
            promoCheckbox.checked = true;
        }

        // Обработчик изменения чекбокса
        promoCheckbox.addEventListener('change', function() {
            const url = new URL(window.location.href);
            const params = new URLSearchParams(url.search);

            if (this.checked) {
                params.set('promo', '1');
            } else {
                params.delete('promo');
            }

            url.search = params.toString();
            window.location.href = url.toString();
        });
    }
});
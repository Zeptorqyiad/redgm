document.addEventListener('DOMContentLoaded', () => {
    const button = document.querySelector('.fast-filter__button--sort')
    const modal = document.getElementById('modalCatalogSort')

    // Функция для синхронизации класса modal-open
    const syncModalBackdrop = () => {
        if (modal.classList.contains('open') && window.innerWidth < 992) {
            document.body.classList.add('modal-open')
        } else {
            document.body.classList.remove('modal-open')
        }
    }

    // Обработчик клика по кнопке
    button.addEventListener('click', () => {
        syncModalBackdrop()
    })

    // Обработчик изменения размера окна
    window.addEventListener('resize', syncModalBackdrop)

    // Обработка кликов на кнопки сортировки
    const sortButtons = document.querySelectorAll('.modalCatalog-sort__wrap--link');
    sortButtons.forEach(button => {
        button.addEventListener('click', function(event) {
            event.preventDefault();
            const sortValue = this.getAttribute('data-sort');
            const url = new URL(window.location.href);
            const params = new URLSearchParams(url.search);
            if (sortValue === 'default') {
                params.delete('s');
                if (params.toString() === '') {
                    window.location.href = url.pathname;
                } else {
                    window.location.search = params.toString();
                }
            } else {
                params.set('s', sortValue);
                window.location.search = params.toString();
            }
        });
    });

    const sortTexts = {
        'default': 'По умолчанию',
        'price_asc': 'По возрастанию цены',
        'price_desc': 'По убыванию цены'
    };

    const urlParams = new URLSearchParams(window.location.search);
    let currentSort = urlParams.get('s');

    if (!sortTexts.hasOwnProperty(currentSort)) {
        currentSort = 'default';
    }

    const sortButton = document.querySelector('.fast-filter__button--sort .btn__text');
    if (sortButton) {
        let textElement = sortButton.querySelector('span');
        if (textElement) {
            textElement.textContent = sortTexts[currentSort];
        } else {
            for (let node of sortButton.childNodes) {
                if (node.nodeType === 3) {
                    node.nodeValue = sortTexts[currentSort];
                    break;
                }
            }
        }
    }
})
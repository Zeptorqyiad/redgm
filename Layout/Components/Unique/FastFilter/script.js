document.addEventListener('DOMContentLoaded', () => {
    const buttons = document.querySelectorAll('.js--fast-filter__button[data-modal-target]');
    let activeButton = null;
    let activeModal = null;

    buttons.forEach(button => {
        const modalId = button.getAttribute('data-modal-target');
        const modal = document.getElementById(modalId);

        button.addEventListener('click', () => {
            // Закрываем предыдущую активную модалку
            if (activeModal && activeModal !== modal) {
                activeModal.classList.remove('open');
                activeButton.classList.remove('open');
            }

            // Переключаем текущую модалку
            if (modal.classList.contains('open')) {
                modal.classList.remove('open');
                button.classList.remove('open');
                activeButton = null;
                activeModal = null;
            } else {
                modal.classList.add('open');
                button.classList.add('open');
                activeButton = button;
                activeModal = modal;
            }
        });
    });

    // Закрытие по клику вне модалки
    document.addEventListener('click', (e) => {
        if (activeModal &&
            !activeModal.contains(e.target) &&
            !activeButton.contains(e.target) &&
            !e.target.closest('.js--fast-filter__button'))
        {
            activeModal.classList.remove('open');
            activeButton.classList.remove('open');
            activeButton = null;
            activeModal = null;
        }
    });

    const tagReset = document.querySelector('.fast-filter__tag-reset');
    if (tagReset) {
        tagReset.addEventListener('click', () => {
            const url = new URL(window.location.href);
            url.search = '';
            window.location.href = url.toString();
        });
    }

    const tags = document.querySelectorAll('.fast-filter__tags .tag');
    tags.forEach(tag => {
        tag.addEventListener('click', () => {
            const param = tag.dataset.param;
            const value = tag.dataset.value;
            if (param && value) {
                // Для параметров-массивов (например, weight[])
                const sp = new URLSearchParams(location.search);
                const newSp = new URLSearchParams();
                sp.forEach((v, k) => {
                    if (!(k === param + '[]' && v === value)) {
                        newSp.append(k, v);
                    }
                });
                location.search = newSp.toString();
            } else if (param) {
                // Для одиночных параметров (например, promo, season)
                const sp = new URLSearchParams(location.search);
                sp.delete(param);
                location.search = sp.toString();
            }
        });
    });
});
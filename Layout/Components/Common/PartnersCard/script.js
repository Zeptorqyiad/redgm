document.addEventListener('DOMContentLoaded', function() {
    const cards = document.querySelectorAll('.partners-item');

    const cardClick = (event) => {
        if (window.innerWidth <= 768) {
            const clickedCard = event.currentTarget;
            const info = clickedCard.querySelector('.partners-item__info');

            // Удаляем класс 'visible' у всех карточек, кроме текущей
            cards.forEach(card => {
                const otherInfo = card.querySelector('.partners-item__info');
                if (card !== clickedCard) {
                    otherInfo.classList.remove('visible');
                }
            });

            // Переключаем класс 'visible' у текущей карточки
            info.classList.toggle('visible');
        }
    };

    const closeInfos = () => {
        cards.forEach(card => {
            const info = card.querySelector('.partners-item__info');
            info.classList.remove('visible');
        });
    }

    function toggleEventListeners() {
        if (window.innerWidth <= 768) {
            cards.forEach(card => card.addEventListener('click', cardClick));
            document.addEventListener('click', documentClick);
        }
        else {
            cards.forEach(card => card.removeEventListener('click', cardClick));
            document.removeEventListener('click', documentClick);
        }
    }

    const documentClick = (event) => {
        // Проверяем, клик был вне зоны карточек
        if (!event.target.closest('.partners-item')) {
            closeInfos();
        }
    }

    // Изначально проверяем ширину экрана при загрузке
    toggleEventListeners();

    // Обновляем обработчики при изменении размера окна
    window.addEventListener('resize', toggleEventListeners);
});

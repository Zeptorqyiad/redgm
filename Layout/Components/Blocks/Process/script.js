const processSliderDesktop = new Swiper('.process__slider-desktop', {
    speed: 400,
    loop: true,
    slidesPerView: 1,
    spaceBetween: 12,
    navigation: {
        nextEl: '.process__slider-desktop-button-next',
        prevEl: '.process__slider-desktop-button-prev',
    },
    breakpoints: {
        0: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        577: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        769: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        1367: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
    },
});

const processSliderMobile = new Swiper('.process__slider-mobile', {
    speed: 400,
    loop: true,
    slidesPerView: 1,
    spaceBetween: 12,
    navigation: {
        nextEl: '.process__slider-mobile-button-next',
        prevEl: '.process__slider-mobile-button-prev',
    },
    breakpoints: {
        0: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        577: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        769: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
        1367: {
            spaceBetween: 12,
            slidesPerView: 1,
        },
    },
});

document.addEventListener('DOMContentLoaded', function() {
    const items = document.querySelectorAll('.process-tab');

    function updateMaxHeight(item, body) {
        if (item.classList.contains('process-tab_active')) {
            body.style.maxHeight = `${body.scrollHeight}px`;
            body.style.opacity = 1;
            body.style.paddingBottom = '20px';
            body.style.marginTop = '8px';
        } else {
            body.style.maxHeight = '0px';
            body.style.opacity = '0';
            body.style.paddingBottom = '0';
            body.style.marginTop = '0';
        }
    }

    items.forEach((item, index) => {
        const body = item.querySelector('.process-tab__body');

        // Открываем первый блок по умолчанию
        if (index === 0) {
            item.classList.add('process-tab_active');
            updateMaxHeight(item, body);
        }

        window.addEventListener('resize', function() {
            if (item.classList.contains('process-tab_active')) {
                updateMaxHeight(item, body);
            }
        });

        item.addEventListener('click', () => {
            item.classList.toggle('process-tab_active');
            updateMaxHeight(item, body);
        });
    });
});



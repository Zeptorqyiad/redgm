const swiper = new Swiper('.types__slider', {
    speed: 400,
    loop: true,
    slidesPerView: 1,
    spaceBetween: 12,
    navigation: {
        nextEl: '.types__slider-button-next',
        prevEl: '.types__slider-button-prev',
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

function updateSliderSettings() {
    const nextButton = document.querySelector('.types__slider-button-next');
    const prevButton = document.querySelector('.types__slider-button-prev');

    if (slidesCount <= 2) {
        nextButton.style.display = 'none';
        prevButton.style.display = 'none';
    }
}

updateSliderSettings();

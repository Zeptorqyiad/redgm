document.addEventListener('DOMContentLoaded', () => {
    const promoSlider = document.querySelector('.promo-slider__slider');

    if (!promoSlider) {
        return;
    }


    const swiper = new Swiper(promoSlider, {
        loop: true,
        allowTouchMove: true,
        slidesPerView: 4,
        spaceBetween: 12,
        navigation: {
            prevEl: '.promo__button-prev',
            nextEl: '.promo__button-next',
        },
        breakpoints: {
            0: {
                spaceBetween: 12,
                slidesPerView: 2,
            },
            577: {
                spaceBetween: 12,
                slidesPerView: 4,
            },
            991: {
                spaceBetween: 12,
                slidesPerView: 6,
            },
            1500: {
                spaceBetween: 12,
                slidesPerView: 6,
            },
        },
    });
});

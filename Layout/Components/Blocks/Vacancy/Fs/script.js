document.addEventListener('DOMContentLoaded', () => {
    const slider = document.querySelector('.vacancy-fs__slider.swiper');

    if(!slider) return;

    const items = slider.querySelectorAll('.swiper-slide');
    const params = {
        loop: true,
        allowTouchMove: true,
        slidesPerView: 1,
        spaceBetween: 12,
    };

    if (items.length > 1) {
        params.navigation = {};
        params.navigation.prevEl = '.vacancy-fs__slider_prev';
        params.navigation.nextEl = '.vacancy-fs__slider_next';

        params.pagination = {};
        params.pagination.el = '.vacancy-fs__slider-pagination';
        params.pagination.type = 'bullets';
    }

    new Swiper(slider, params);
})
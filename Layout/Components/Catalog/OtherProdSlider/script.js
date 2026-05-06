const prodSlider = () => {
    const prodSlider = document.querySelector('.prod-slider__slider');

    if (!prodSlider) {
        return;
    }

    const swiper = new Swiper(prodSlider, {
        loop: true,
        allowTouchMove: true,
        slidesPerView: 6,
        spaceBetween: 12,
        navigation: {
            prevEl: '.prod__button-prev',
            nextEl: '.prod__button-next',
        },
        breakpoints: {
            0: {
                spaceBetween: 12,
                slidesPerView: 1.5,
            },
            577: {
                spaceBetween: 12,
                slidesPerView: 3.5,
            },
            991: {
                spaceBetween: 12,
                slidesPerView: 5,
            },
            1500: {
                spaceBetween: 12,
                slidesPerView: 6,
            },
        },
    });

    swiper.on('init', () => {
        updateNavigationVisibility(swiper);
    });

    swiper.on('slideChange', () => {
        updateNavigationVisibility(swiper);
    });

    function updateNavigationVisibility(swiperInstance) {
        const slidesCount = swiperInstance.slides.length;
        const prevButton = document.querySelector('.prod__button-prev');
        const nextButton = document.querySelector('.prod__button-next');

        if (slidesCount <= 3) {
            prevButton.style.display = 'none';
            nextButton.style.display = 'none';
        } else {
            prevButton.style.display = 'flex';
            nextButton.style.display = 'flex';
        }
    }
};

document.addEventListener('DOMContentLoaded', prodSlider);

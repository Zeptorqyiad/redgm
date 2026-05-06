const qtySwiper = () => {
    const qtySlider = document.querySelector('.quality-slider__slider');

    if (!qtySlider) {
        return;
    }

    const swiper = new Swiper(qtySlider, {
        loop: true,
        navigation: {
            prevEl: '.quality-slider__button-prev',
            nextEl: '.quality-slider__button-next',
        },
        breakpoints: {
            0: {
                spaceBetween: 12,
                slidesPerView: 2,
            },
            577: {
                spaceBetween: 12,
                slidesPerView: 2,
            },
            991: {
                spaceBetween: 12,
                slidesPerView: 2,
            },
            1500: {
                spaceBetween: 12,
                slidesPerView: 2,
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

        const prevButton = document.querySelector(
            '.quality-slider__button-prev');
        const nextButton = document.querySelector(
            '.quality-slider__button-next');

        if (slidesCount < 3) {
            prevButton.style.display = 'none';
            nextButton.style.display = 'none';
        }
        else {
            prevButton.style.display = '';
            nextButton.style.display = '';
        }
    }
};

document.addEventListener('DOMContentLoaded', qtySwiper);

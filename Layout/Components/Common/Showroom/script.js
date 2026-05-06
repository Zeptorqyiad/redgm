const srSwiper = () => {
    const srSlider = document.querySelector('.delivery-sr-slider__slider');

    if (!srSlider) {
        return;
    }

    const swiper = new Swiper(srSlider, {
        loop: true,
        navigation: {
            prevEl: '.delivery-sr-slider__button-prev',
            nextEl: '.delivery-sr-slider__button-next',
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
            '.delivery-sr-slider__button-prev');
        const nextButton = document.querySelector(
            '.delivery-sr-slider__button-next');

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

document.addEventListener("DOMContentLoaded", srSwiper);

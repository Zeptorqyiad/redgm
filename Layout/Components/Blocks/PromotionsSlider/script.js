const promoSlider = () => {
    const promoSlider = document.querySelector('.promotions-slider__slider');

    if (!promoSlider) {
        return;
    }


    const swiper = new Swiper(promoSlider, {
        loop: true,
        allowTouchMove: true,
        slidesPerView: 4,
        spaceBetween: 12,
        navigation: {
            prevEl: '.promotions__button-prev',
            nextEl: '.promotions__button-next',
        },
        breakpoints: {
            0: {
                spaceBetween: 12,
                slidesPerView: 1,
            },
            577: {
                spaceBetween: 12,
                slidesPerView: 2,
            },
            991: {
                spaceBetween: 12,
                slidesPerView: 4,
            },
            1500: {
                spaceBetween: 12,
                slidesPerView: 4,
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
        const prevButton = document.querySelector('.main-blog-slider__button-prev');
        const nextButton = document.querySelector('.main-blog-slider__button-next');

        if (slidesCount <= 3) {
            prevButton.style.display = 'none';
            nextButton.style.display = 'none';
        } else {
            prevButton.style.display = 'flex';
            nextButton.style.display = 'flex';
        }
    }
};

document.addEventListener('DOMContentLoaded', promoSlider);

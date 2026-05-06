const qtySwiper = () => {
    const mainSlider = document.querySelector('.main-blog-slider__slider');

    if (!mainSlider) {
        return;
    }

    const slides = mainSlider.querySelectorAll('.swiper-slide');

    // Проверяем количество слайдов, если их меньше 4, клонируем существующие слайды
    if (slides.length < 4) {
        slides.forEach(slide => {
            const clone = slide.cloneNode(true);
            mainSlider.appendChild(clone);
        });
    }

    const swiper = new Swiper(mainSlider, {
        loop: true,  // Теперь loop может работать корректно
        allowTouchMove: true,
        navigation: {
            prevEl: '.main-blog-slider__button-prev',
            nextEl: '.main-blog-slider__button-next',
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
                slidesPerView: 3,
            },
            1500: {
                spaceBetween: 12,
                slidesPerView: 3,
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

document.addEventListener('DOMContentLoaded', qtySwiper);

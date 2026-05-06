document.addEventListener('DOMContentLoaded', () => {
    const sliderSections = document.querySelectorAll('.products-slider');

    sliderSections.forEach((sliderSection) => {
        const slider = sliderSection.querySelector('.products-slider__slider');
        const prevButton = sliderSection.querySelector('.products-slider__button-prev');
        const nextButton = sliderSection.querySelector('.products-slider__button-next');

        if (!slider || !prevButton || !nextButton) {
            return;
        }

        const swiper = new Swiper(slider, {
            loop: true,
            allowTouchMove: true,
            slidesPerView: 4,
            spaceBetween: 12,
            navigation: {
                prevEl: prevButton,
                nextEl: nextButton,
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

        function updateNavigationVisibility(swiperInstance) {
            const slidesCount = swiperInstance.slides.length;
            if (slidesCount <= 3) {
                prevButton.style.display = 'none';
                nextButton.style.display = 'none';
            } else {
                prevButton.style.display = 'flex';
                nextButton.style.display = 'flex';
            }
        }

        swiper.on('init', () => {
            updateNavigationVisibility(swiper);
        });

        swiper.on('slideChange', () => {
            updateNavigationVisibility(swiper);
        });
    });
});
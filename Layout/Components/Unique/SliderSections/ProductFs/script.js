(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', function () {
        document.querySelectorAll('.product-fs').forEach(container => {
            const sliderMain = container.querySelector('.product-fs__main-slider');
            const sliderAsideThumbs = container.querySelector('.product-fs__images-aside');
            const sliderMainMobile = container.querySelector('.product-fs__slider-wrap');

            if (!sliderMain || !sliderAsideThumbs) return;

            const thumbsSwiper = swiperManager.create(sliderAsideThumbs, {
                loop: true,
                mousewheel: true,
                direction: 'vertical',
                spaceBetween: 4,
                slidesPerView: 3.5,
                watchSlidesProgress: true
            });

            const mainSwiper = swiperManager.create(sliderMain, {
                loop: true,
                effect: 'fade',
                fadeEffect: {
                    crossFade: true
                },
                slidesPerView: 1,
                navigation: {
                    prevEl: container.querySelector('.product-fs__slider-button-prev'),
                    nextEl: container.querySelector('.product-fs__slider-button-next'),
                },
                thumbs: {
                    swiper: thumbsSwiper
                }
            });

            if (sliderMainMobile) {
                const mobileSwiper = swiperManager.create(sliderMainMobile, {
                    loop: true,
                    pagination: {
                        el: container.querySelector('.product-fs__slider-pagination'),
                        clickable: true
                    },
                    spaceBetween: 20,
                    slidesPerView: 1
                });
            }
        });
    });
})();

document.addEventListener('DOMContentLoaded', function() {
    Fancybox.bind('[data-fancybox="prod-gallery-desktop"], [data-fancybox="prod-gallery-mobile"]', {
        Thumbs: {
            autoStart: true,
        },
        Toolbar: {
            display: {
                left: ['infobar'],
                middle: ['zoomIn', 'zoomOut', 'toggle1to1', 'rotateCCW', 'rotateCW', 'flipX', 'flipY'],
                right: ['slideshow', 'thumbs', 'close'],
            },
        },
        Images: {
            zoom: true,
        },
        Video: {
            autoStart: true,
        },
    });
});
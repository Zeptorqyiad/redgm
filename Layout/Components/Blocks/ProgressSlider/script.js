const progressSlider = new Swiper('.progress-slider__slider', {
    speed: 400,
    loop: true,
    spaceBetween: 32,
    slidesPerView: 3,
    lazy: true,
    watchSlidesProgress: true,
    navigation: {
        nextEl: '.progress-slider__button-next',
        prevEl: '.progress-slider__button-prev',
    },
    breakpoints: {
        0: {
            centeredSlides: false,
            spaceBetween: 12,
            slidesPerView: 1.1,
        },
        577: {
            centeredSlides: true,
            spaceBetween: 55,
            slidesPerView: 3,
        },
        769: {
            centeredSlides: true,
            spaceBetween: 131,
            slidesPerView: 3,
        },
        1367: {
            centeredSlides: true,
            spaceBetween: 186.5,
            slidesPerView: 3,
        },
    },

    lazy: {
        loadPrevNext: true,
        loadPrevNextAmount: 3,
    },

    //
    // on: {
    //     click: function(swiper) {
    //         const clickedSlide = swiper.clickedSlide;
    //         if (clickedSlide) {
    //             const clickedIndex = swiper.clickedIndex;
    //             swiper.slideTo(clickedIndex);
    //         }
    //     },
    // },

});


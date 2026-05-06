const showroomSliderElement = document.querySelector(
    '.showroom-slider__slider');
const slidesCount = showroomSliderElement.querySelectorAll(
    '.swiper-slide').length;

function createSwiper(loopSetting) {
    return new Swiper(showroomSliderElement, {
        speed: 400,
        loop: loopSetting,
        spaceBetween: 32,
        slidesPerView: 3,
        navigation: {
            nextEl: '.showroom-slider__button-next',
            prevEl: '.showroom-slider__button-prev',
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
            769: {
                spaceBetween: 12,
                slidesPerView: 3,
            },
            1367: {
                spaceBetween: 12,
                slidesPerView: 3,
            },
        },
    });
}

function updateSliderSettings() {
    const windowWidth = window.innerWidth;
    let loopSetting;

    if (windowWidth < 769) {
        loopSetting = true;
    }
    else {
        loopSetting = slidesCount > 3;
    }

    const showroomSlider = createSwiper(loopSetting);

    if (windowWidth <= 769 || (slidesCount < 3 && windowWidth > 769)) {
        showroomSlider.navigation.nextEl.style.display = 'block';
        showroomSlider.navigation.prevEl.style.display = 'block';
    }
}

updateSliderSettings();

window.addEventListener('resize', updateSliderSettings);

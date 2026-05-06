const swiper = new Swiper('.promo-swiper', {
    direction: 'horizontal',
    loop: true,
    pagination: {
        el: '.promo-pagination',
    },
    navigation: {
        nextEl: '.promo-button-next',
        prevEl: '.promo-button-prev',
    },
});

document.querySelectorAll('.promo-slide').forEach(slide => {
    slide.addEventListener('click', (e) => {
        if (!e.target.closest('.promo-box__links')) {
            window.location.href = slide.dataset.link;
        }
    });
});
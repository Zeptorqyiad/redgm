const badges = new Swiper('.firstscreen-img__slider', {
    speed: 400,
    spaceBetween: 12,
    freeMode: true,
    slidesPerView: 'auto',
    freeModeSticky: true,
    loop: false,
});

lottie.loadAnimation({
  container:  document.getElementById('lottie-animation-fs'),
  renderer: 'svg',
  loop: true,
  autoplay: true,
  path: '/assets/anim-s/data.json'
});

document.addEventListener('DOMContentLoaded', function () {
    const tapbar = document.querySelector('.tapbar');
    const show = 20;  // Пиксели, при которых показываем тапбар
    const hide = 50;   // Пиксели, при которых скрываем тапбар

    window.addEventListener('scroll', function () {
        const currentScrollY = window.scrollY;

        if (currentScrollY > show) {
            tapbar.classList.add('visible');
        } else if (currentScrollY < hide) {
            tapbar.classList.remove('visible');
        }
    });
});

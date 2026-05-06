document.addEventListener("DOMContentLoaded", () => {
    const upButton = document.querySelector('.footer__up-button');

    upButton.onclick = function() {
        window.scrollTo({
            top: 0
        });
    };
});
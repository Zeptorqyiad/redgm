document.addEventListener('DOMContentLoaded', () => {
    const button = document.querySelector('.modal-hello__submit');
    const closeBtn = document.querySelector('.modal-hello__button-close');
    const modal = document.querySelector('.modal-hello__wrapper');

    const reloadPage = () => {
        location.reload();
    };

    button.addEventListener('click', reloadPage);
    closeBtn.addEventListener('click', reloadPage);
});
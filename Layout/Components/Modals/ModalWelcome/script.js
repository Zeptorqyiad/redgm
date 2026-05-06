document.addEventListener('DOMContentLoaded', () => {
    const welcomeBody = document.querySelector('.modal-welcome');
    const welcomeClose = document.getElementById('modal-close-btn');
    const closeWelcomeBtn = document.getElementById('welcome-btn');
    const body = document.body;

    const popupClosedTime = localStorage.getItem('popupClosedTime');
    const shouldShowPopup = !popupClosedTime || (Date.now() - parseInt(popupClosedTime)) > 24 * 60 * 60 * 1000;

    if (shouldShowPopup) {
        setTimeout(() => {
            welcomeBody.style.display = 'block';
            setTimeout(() => {
                welcomeBody.classList.add('open');
            }, 0);
        }, 0);
    }

    const closePopup = (shouldSaveTime) => {
        welcomeBody.classList.remove('open');

        if (shouldSaveTime) {
            localStorage.setItem('popupClosedTime', Date.now().toString());
        }
    };

    welcomeClose.addEventListener('click', () => closePopup(true));
    closeWelcomeBtn.addEventListener('click', () => closePopup(true));
})
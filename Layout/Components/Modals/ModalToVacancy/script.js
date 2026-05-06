document.addEventListener('DOMContentLoaded', () => {
    const SHOW_AFTER = 24 * 60 * 60 * 1000;

    const shouldShowPopup = (popupKey) => {
        const lastClosed = localStorage.getItem(popupKey);
        return !lastClosed || (Date.now() - lastClosed) > SHOW_AFTER;
    };

    const showPopup = (element, delay = 100) => {
        setTimeout(() => {
            element.style.display = 'block';
            setTimeout(() => element.classList.add('show'), 10);
        }, delay);
    };

    const closePopup = (element, popupKey) => {
        element.classList.remove('show');
        setTimeout(() => {
            element.style.display = 'none';
            localStorage.setItem(popupKey, Date.now().toString());
        }, 500);
    };

    const popupBot = document.getElementById('popupToVacancy');
    const closePopupBot = document.getElementById('vacancy-popup-close');

    if (popupBot && shouldShowPopup('vacancyModalLastClosed')) {
        showPopup(popupBot, 10000);
    }

    if (closePopupBot) {
        closePopupBot.addEventListener('click', () => closePopup(popupBot, 'vacancyModalLastClosed'));
    }
});
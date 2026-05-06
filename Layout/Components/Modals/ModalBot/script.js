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

    const popupBot = document.getElementById('popupBot');
    const closePopupBot = document.querySelectorAll('#bot-popup-close');
    const botPopupKey = 'botPopupLastClosed';

    const popupToVacancy = document.getElementById('popupToVacancy');
    const closePopupVacancy = document.getElementById('vacancy-popup-close');
    const vacancyPopupKey = 'vacancyModalLastClosed';

    const updateVacancyPosition = (isBotVisible) => {
        if (popupToVacancy) {
            if (isBotVisible) {
                popupToVacancy.classList.add('over-cookies');
                popupToVacancy.classList.remove('over-bot');
            } else {
                popupToVacancy.classList.remove('over-cookies');
                popupToVacancy.classList.add('over-bot');
            }
        }
    };

    const isBotVisible = shouldShowPopup(botPopupKey);
    if (popupBot && isBotVisible) {
        showPopup(popupBot, 10000);
    }

    closePopupBot.forEach(button => {
        button.addEventListener('click', () => {
            closePopup(popupBot, botPopupKey);
            updateVacancyPosition(false);
        });
    });

    if (popupToVacancy && shouldShowPopup(vacancyPopupKey)) {
        updateVacancyPosition(isBotVisible);
        showPopup(popupToVacancy, 10000);
    }

    if (closePopupVacancy) {
        closePopupVacancy.addEventListener('click', () => closePopup(popupToVacancy, vacancyPopupKey));
    }

    const welcomeBody = document.querySelector('.modal-welcome');
    const welcomeClose = document.getElementById('modal-close-btn');
    const closeWelcomeBtn = document.getElementById('welcome-btn');
    const welcomePopupKey = 'welcomePopupLastClosed';

    if (welcomeBody && shouldShowPopup(welcomePopupKey)) {
        showPopup(welcomeBody);
    }

    if (welcomeClose) {
        welcomeClose.addEventListener('click', () => closePopup(welcomeBody, welcomePopupKey));
    }

    if (closeWelcomeBtn) {
        closeWelcomeBtn.addEventListener('click', () => closePopup(welcomeBody, welcomePopupKey));
    }

    // =========================================== //

    const swiper = new Swiper('.modal-bot__swiper', {
        direction: 'horizontal',
        loop: true,
        pagination: {
            el: '.modal-bot__pagination',
        },
    });
});
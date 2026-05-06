document.addEventListener('DOMContentLoaded', () => {
    const cookie = document.querySelector('.cookie');
    const submitButton = document.querySelector('.cookie__submit');
    const popupBot = document.getElementById('popupBot');
    const popupToVacancy = document.getElementById('popupToVacancy');

    // Проверяем, было ли уже дано согласие на использование cookies
    if (!localStorage.getItem('cookieConsent')) {
        setTimeout(() => {
            if (cookie) {
                cookie.setAttribute('open', 'true');
                cookie.classList.add('active');
            }
        }, 2000);
    } else if (popupBot) {
        popupBot.classList.remove('over-cookies');
        popupToVacancy.classList.remove('over-cookies');
    }

    // Обработчик клика по кнопке подтверждения
    if (submitButton) {
        submitButton.addEventListener('click', () => {
            if (cookie) {
                cookie.removeAttribute('open');
                cookie.classList.remove('active');
            }
            localStorage.setItem('cookieConsent', 'true');

            if (popupBot && popupBot.classList.contains('over-cookies')) {
                popupBot.classList.remove('over-cookies');
            }
            if (popupToVacancy && popupToVacancy.classList.contains('over-cookies')) {
                popupToVacancy.classList.remove('over-cookies');
            }

            window.dispatchEvent(new Event('storage'));
        });
    }

    // Наблюдаем за изменениями в элементе cookie
    if (cookie) {
        const observer = new MutationObserver((mutationsList) => {
            mutationsList.forEach((mutation) => {
                if (mutation.type === 'attributes' && mutation.attributeName === 'class') {
                    if (!cookie.classList.contains('active')) {
                        if (popupBot && popupBot.classList.contains('over-cookies')) {
                            popupBot.classList.remove('over-cookies');
                        }
                        if (popupToVacancy && popupToVacancy.classList.contains('over-cookies')) {
                            popupToVacancy.classList.remove('over-cookies');
                        }

                        observer.disconnect();
                    }
                }
            });
        });

        observer.observe(cookie, {
            attributes: true
        });
    }
});
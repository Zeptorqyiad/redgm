const SMSTimer = (() => {
    let timerInterval;

    return {
        start: (retryButton, duration = 60) => {
            let timeLeft = duration;

            if (timerInterval) {
                clearInterval(timerInterval);
            }

            retryButton.disabled = true;
            retryButton.innerHTML = `<span class="btn__text">Отправить код повторно через ${timeLeft} сек</span>`;

            timerInterval = setInterval(() => {
                timeLeft--;
                retryButton.innerHTML = `<span class="btn__text">Отправить код повторно через ${timeLeft} сек</span>`;

                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    retryButton.disabled = false;
                    retryButton.innerHTML = `<span class="btn__text">Отправить код повторно</span>`;
                }
            }, 1000);
        },

        stop: () => {
            if (timerInterval) {
                clearInterval(timerInterval);
            }
        }
    };
})();

document.addEventListener('DOMContentLoaded', () => {
    const mdl = document.querySelector('.modal-sms__content');
    const form = mdl.querySelector('.modal-sms__form');
    const submitBtn = form.querySelector('.modal-sms__button-submit');
    const retryBtn = form.querySelector('.modal-sms__button-retry');
    const modalNotification = form.querySelector('.modal-sms__notification');
    const code = form.querySelector('input[name="code"]');

    const tooltip = document.querySelector('.modal-sms__inputs--tooltip')

    code.addEventListener('click', (e) => {
        if (e.target && !tooltip.classList.contains('hidden')) {
            tooltip.classList.add('hidden')
        }
    })

    form.addEventListener('submit', e => {
        e.preventDefault();
        submitBtn.classList.add('loading');
        submitBtn.disabled = true;

        fetch('/auth/?action=verifyCode', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: new URLSearchParams({
                code: code.value,
                phone: window.loginRequestPhone
            })
        })
            .then(response => response.json())
            .then(data => {
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;

                if (!data.success) {
                    if (data.error === 'not_correct_code') {
                        tooltip.classList.remove('hidden')
                        setTimeout(() => {
                            tooltip.classList.add('hidden')
                        }, 5000)
                    } else {
                        alert(data.error || 'Неверный код');
                    }
                    return;
                }


                const title = document.querySelector('.modal-hello__top--title');
                if (title && data.name) {
                    title.innerText = `Здравствуйте, ${data.name}!`;
                }

                modalManager.open('modal-hello');
            })
            .catch(err => {
                console.error(err);
                alert('Ошибка сервера');
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            });
    });

    retryBtn.addEventListener('click', () => {
        fetch('/auth/?action=register', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: new URLSearchParams({
                phone: window.loginRequestPhone,
            })
        }).then(() => {
            modalNotification.classList.remove('visually-hidden');
            SMSTimer.start(retryBtn, 60);
        });
    });
});

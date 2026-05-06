document.addEventListener('DOMContentLoaded', () => {
    const loginInputValidator = new ContactInputValidator('.modal-login__inputs .text-input__field');

    const mdl = document.querySelector('.modal-login__content')
    const form = mdl.querySelector('.modal-login__form')
    const submitBtn = form.querySelector('.modal-login__submit')
    const retryBtn = document.querySelector('.modal-sms__button-retry')
    const tooltip = document.querySelector('.js--modal-login__inputs--tooltip')
    const checkboxTooltip = document.querySelector('.js--checkbox-tooltip')

    const phoneInput = form.querySelector('input[name="phone"]');
    const checkbox = form.querySelector('input[type="checkbox"]');

    phoneInput.addEventListener('focus', () => {
        if (!phoneInput.value || phoneInput.value.length < 1) {
            phoneInput.value = '8'
            loginInputValidator.validateOnSubmit()
        }
    })

    phoneInput.addEventListener('click', (e) => {
        if (e.target && !tooltip.classList.contains('hidden')) {
            tooltip.classList.add('hidden')
        }
    })

    checkbox.addEventListener('click', (e) => {
        if (e.target && !checkboxTooltip.classList.contains('hidden')) {
            checkboxTooltip.classList.add('hidden')
        }
    })

    form.addEventListener('submit', e => {
        e.preventDefault();

        submitBtn.classList.add('loading');
        submitBtn.disabled = true;

        if (!checkbox.checked) {
            checkboxTooltip.classList.remove('hidden');
            setTimeout(() => {
                checkboxTooltip.classList.add('hidden');
            }, 2000);

            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;
            return;
        }

        if (!loginInputValidator.areAllInputsValid()) {
            e.preventDefault();
            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;
            return false;
        }

        function normalizePhone(phone) {
            let cleaned = phone.replace(/\D/g, '');

            if (cleaned.length === 11 && cleaned[0] === '8') {
                cleaned = '7' + cleaned.substring(1);
            }
            else if (cleaned.length === 10) {
                cleaned = '7' + cleaned;
            }

            return cleaned;
        }

        const normalizedPhone = normalizePhone(phoneInput.value);

        api.auth.login(normalizedPhone, null, data => {
            if (!data.success) {
                console.error('Вход не успешен', data.error)
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;

                if (data.error === 'user_not_found') {
                    tooltip.classList.remove('hidden')
                    setTimeout(() => {
                        tooltip.classList.add('hidden')
                    }, 5000)
                }  else {
                    alert(data.error);
                }
                return;
            }

            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;

            SMSTimer.start(retryBtn, 60);
            modalManager.open('modal-sms');

            window.loginRequestPhone = normalizedPhone;
        });
    });
});
document.addEventListener('DOMContentLoaded', () => {
    const mdl = document.querySelector('.modal-register__content')
    const form = mdl.querySelector('.modal-register__form')
    const submitBtn = form.querySelector('.modal-register__submit')

    const nameInput = form.querySelector('input[name="name"]')
    const phoneInput = form.querySelector('input[name="phone"]')
    const emailInput = form.querySelector('input[name="email"]')
    const policyCheckbox = form.querySelector('input[name="policy"]')

    const checkboxTooltip = form.querySelector('.js--reg-checkbox-tooltip')
    const phoneTooltip = form.querySelector('.js--phone__tooltip')

    const formatPhone = (input) => {
        let inputNumbersValue = input.value.replace(/\D/g, '');
        let formattedInputValue = '';

        if (!inputNumbersValue) {
            input.value = '';
            return;
        }

        if (inputNumbersValue[0] === '7' || inputNumbersValue[0] === '8') {
            inputNumbersValue = '8' + inputNumbersValue.substring(1);
        } else {
            inputNumbersValue = '8' + inputNumbersValue;
        }

        if (inputNumbersValue.length > 11) {
            inputNumbersValue = inputNumbersValue.substring(0, 11);
        }

        formattedInputValue = '8';

        if (inputNumbersValue.length > 1) {
            formattedInputValue += ' (' + inputNumbersValue.substring(1, 4);
        }
        if (inputNumbersValue.length >= 5) {
            formattedInputValue += ') ' + inputNumbersValue.substring(4, 7);
        }
        if (inputNumbersValue.length >= 8) {
            formattedInputValue += '-' + inputNumbersValue.substring(7, 9);
        }
        if (inputNumbersValue.length >= 10) {
            formattedInputValue += '-' + inputNumbersValue.substring(9, 11);
        }

        input.value = formattedInputValue;
    };

    phoneInput.addEventListener('focus', (e) => {
        if (!phoneInput.value.trim()) {
            phoneInput.value = '8';
        }
        if (!phoneTooltip.classList.contains('hidden')) {
            phoneTooltip.classList.add('hidden');
        }
    });

    phoneInput.addEventListener('input', (e) => {
        formatPhone(phoneInput);
    });

    policyCheckbox.addEventListener('focus', (e) => {
        if (e.target && !checkboxTooltip.classList.contains('hidden')) {
            checkboxTooltip.classList.add('hidden')
        }
    });

    form.addEventListener('submit', e => {
        e.preventDefault();

        let isValid = true;

        if (!nameInput.value.trim()) {
            isValid = false;
        }

        const phoneValue = phoneInput.value.replace(/\D/g, '');
        if (phoneValue.length !== 11 || phoneValue[0] !== '8') {
            isValid = false;
            phoneTooltip.textContent = 'Неверный формат телефона (должен быть 11 цифр, начиная с 8)';
            phoneTooltip.classList.remove('hidden');
            setTimeout(() => {
                phoneTooltip.classList.add('hidden');
            }, 3000);
        }

        if (!policyCheckbox.checked) {
            checkboxTooltip.classList.remove('hidden');
            setTimeout(() => {
                checkboxTooltip.classList.add('hidden');
            }, 2000);
            isValid = false;
        }

        if (!isValid) {
            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;
            return;
        }

        submitBtn.classList.add('loading');
        submitBtn.disabled = true;

        const cleanPhone = phoneInput.value.replace(/\D/g, '');

        api.auth.register(nameInput.value, cleanPhone, emailInput.value, data => {
            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;

            if (data.success) {
                window.loginRequestPhone = cleanPhone;
                modalManager.open('modal-sms');
                return;
            }
            if (data.error === 'user_exists' && data.modal === 'modal-exist') {
                modalManager.open('modal-exist');
            } else {
                console.log(data.error || 'Ошибка регистрации');
            }
        });
    });
});
class CalltouchTracker {
    constructor(config) {
        this.siteId = config.siteId;
        this.modId = config.modId;
        this.apiEndpoint = config.apiEndpoint || 'https://api.calltouch.ru/calls-service/RestAPI/requests/';
    }

    sendData(payload) {
        if (!payload.sessionId && window.ct) {
            try {
                payload.sessionId = window.ct('calltracking_params', this.modId).sessionId;
            } catch (e) {
                console.warn('Failed to get sessionId:', e);
            }
        }

        if (payload.phoneNumber) {
            payload.phoneNumber = payload.phoneNumber.replace(/\D/g, '');
        }

        const formData = new URLSearchParams();
        Object.entries(payload).forEach(([key, value]) => {
            if (value !== undefined && value !== null && value !== '') {
                formData.append(key, value);
            }
        });

        return fetch(`${this.apiEndpoint}${this.siteId}/register/`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: formData
        });
    }
}

const calltouch = new CalltouchTracker({
    siteId: '72910',
    modId: '8dnvkupz'
});

/**
 * A class to interact with Yandex Metrika for tracking events.
 * It automatically detects the Yandex Metrika counter ID from the page
 * or uses a default if not found.
 * @example tracker.track('event_name');
 * @class
 */
class YandexMetrikaTracker {
    /**
     * Private property to store the cached counter ID.
     * @private
     * @type {string|null}
     */
    #counterId = null;

    /**
     * The default counter ID to use if no ID is found on the page.
     * This can be overridden by the user.
     * @public
     * @type {string}
     */
    defaultCounterId = '98669747';

    /**
     * Flag to enable or disable logging.
     * Set to `false` to suppress console logs.
     * @public
     * @type {boolean}
     */
    enableLogging = true;

    /**
     * Internal method to log messages conditionally based on `enableLogging`.
     * @private
     * @param {string} level - The console log level (e.g., 'warn', 'error').
     * @param {string} message - The message to log.
     * @param {...any} args - Additional arguments to log.
     */
    #log(level, message, ...args) {
        if (this.enableLogging) {
            console[level](message, ...args);
        }
    }

    /**
     * Retrieves or finds the Yandex Metrika counter ID.
     * It first checks if the ID is already cached. If not, it attempts to find it
     * from the page's `<noscript>` or `<script>` tags. If still not found, it uses
     * the `defaultCounterId`.
     *
     * @public
     * @returns {string} The Yandex Metrika counter ID.
     */
    findCounterId() {
        if (this.#counterId) {
            return this.#counterId;
        }
        this.#counterId = this.#findIdFromNoscript() || this.#findIdFromScripts();
        if (!this.#counterId) {
            this.#log('warn', `[Yandex Metrika] Counter ID not found. Using default ID ${this.defaultCounterId}.`);
            this.#counterId = this.defaultCounterId;
        }
        return this.#counterId;
    }

    /**
     * Searches for the counter ID in `<noscript>` tags containing Yandex Metrika image URLs.
     * @private
     * @returns {string|null} The counter ID if found, otherwise null.
     */
    #findIdFromNoscript() {
        const noscriptImg = document.querySelector('noscript img[src*="mc.yandex.ru/watch/"]');
        if (noscriptImg) {
            const match = noscriptImg.src.match(/watch\/(\d+)/);
            return match ? match[1] : null;
        }
        return null;
    }

    /**
     * Searches for the counter ID in `<script>` tags that initialize Yandex Metrika.
     * Looks for patterns like `ym(counterId, "init")`.
     * @private
     * @returns {string|null} The counter ID if found, otherwise null.
     */
    #findIdFromScripts() {
        const scripts = document.querySelectorAll('script');
        for (const script of scripts) {
            const content = script.textContent || script.innerText;
            if (content.includes('ym(') && content.includes('"init"')) {
                const match = content.match(/ym\((\d+),\s*"init"/);
                if (match) {
                    return match[1];
                }
            }
        }
        return null;
    }

    /**
     * Tracks an event using Yandex Metrika's `reachGoal` method.
     * It ensures the `ym` function is available and uses the counter ID to track the event.
     *
     * @public
     * @param {string} eventName - The name of the event to track.
     * @returns {boolean} True if the event was successfully tracked, false otherwise.
     */
    track(eventName) {
        try {
            if (typeof window === 'undefined' || typeof window.ym !== 'function') {
                this.#log('error', '[Yandex Metrika] ym function is not available.');
                return false;
            }
            const counterId = this.findCounterId();
            window.ym(counterId, 'reachGoal', eventName);
            this.#log('warn', `Event '${eventName}' tracked with counter ID ${counterId}.`);
            return true;
        } catch (error) {
            this.#log('error', '[Yandex Metrika] Error tracking event:', error);
            return false;
        }
    }
}
const tracker = new YandexMetrikaTracker();

// modals open/close
function openModal(modalId, triggerElement = null) {
    if (!modalId) {
        return;
    }

    const modalOverlays = document.querySelectorAll(
        `[data-modal="${ modalId }"]`);
    modalOverlays.forEach(overlay => {
        overlay.classList.add('open-modal');
    });

    const modals = document.querySelectorAll(
        `[data-modal-content="${ modalId }"]`);
    modals.forEach(modal => {

        const modalTitles = modal.querySelectorAll(
            '.modal-callback__title, .modal-callback-mobile__title');
        const modalTexts = modal.querySelectorAll(
            '.modal-callback__text, .modal-callback-mobile__text');
        const button = modal.querySelector('.modal-callback__submit');
        const modalForm = modal.querySelector('form');

        if (modalTitles.length && modalTexts.length) {
            modalTitles.forEach((title, index) => {
                const text = modalTexts[index];

                modalForm.dataset.isPrice = false;
                modalForm.dataset.isWork = false;

                if (triggerElement &&
                    triggerElement.classList.contains('pricelist')) {
                    title.textContent = 'Получить прайс-лист';
                    text.textContent = 'Хотите получить актуальные цены на икру и морепродукты? Оставьте заявку, и мы отправим вам актуальный прайс-лист.';
                    modalForm.dataset.isPrice = true;
                }
                else if (triggerElement &&
                    triggerElement.classList.contains('download')) {
                    title.textContent = 'Получить прайс-лист';
                    text.textContent = 'После отправки формы прайс-лист придет вам на почту.';
                    modalForm.dataset.isPrice = true;
                }
                else if (triggerElement &&
                    triggerElement.classList.contains('conditions')) {
                    title.textContent = 'Получить индивидуальные условия сотрудничества';
                    text.textContent = '';
                    text.style.margin = '0';
                    button.textContent = 'Отправить';
                    modalForm.dataset.isWork = true;
                }
                else if (triggerElement &&
                    triggerElement.classList.contains('connection')) {
                        title.textContent = 'Свяжитесь с нами:';
                        text.textContent = 'Или оставьте свои контактные данные и мы свяжемся  с вами самостоятельно';
                        button.textContent = 'Отправить заявку';
                }
                else {
                    title.textContent = 'Заявка на обратную связь';
                    text.textContent = 'Оставьте свои контактные данные, и мы свяжемся с вами, чтобы ответить на ваши вопросы';
                    button.textContent = 'Отправить заявку';
                }
            });
        }

        modal.classList.add('opened');

    });
    document.body.classList.add('scroll-lock');
}

function closeModal(modalIds) {
    if (!modalIds) {
        return;
    }

    if (typeof modalIds === 'string') {
        modalIds = [modalIds];
    }

    modalIds.forEach(modalId => {
        const modalOverlays = document.querySelectorAll(
            `[data-modal="${ modalId }"]`);
        modalOverlays.forEach(overlay => {
            overlay.classList.remove('open-modal');
        });

        const modals = document.querySelectorAll(
            `[data-modal-content="${ modalId }"]`);
        modals.forEach(modal => {
            modal.classList.remove('opened');
        });
    });

    document.body.classList.remove('scroll-lock');
}

function modalHandler() {

    function handleOverlayClick(e, modalId) {
        const modalOverlay = document.querySelector(
            `[data-modal="${ modalId }"]`);
        if (e.target === modalOverlay) {
            closeModal(modalId);
        }
    }

    document.querySelectorAll('[data-open]').forEach(button => {
        button.addEventListener('click', (e) => {
            e.preventDefault();
            const modalId = button.getAttribute('data-open');
            openModal(modalId, button);
        });
    });

    document.querySelectorAll('[data-close]').forEach(button => {
        button.addEventListener('click', (e) => {
            e.preventDefault();
            const modalId = button.getAttribute('data-close');
            if (modalId === 'menu') {
                closeModal(['menu', 'mobile-about']);
            }
            else {
                closeModal(modalId);
            }
        });
    });

    document.querySelectorAll('[data-modal]').forEach(modalOverlay => {
        const modalId = modalOverlay.getAttribute('data-modal');
        modalOverlay.addEventListener('click', (e) => {
            handleOverlayClick(e, modalId);
        });
    });
}

const setFormDisabled = (form, disabled) => {
    form.querySelectorAll('input, button').forEach(element => {
        element.disabled = disabled;
    });

    const submitButton = form.querySelector('button[type="submit"]');
    console.log(submitButton);
    if (submitButton) {
        submitButton.classList.toggle('button-disabled', disabled);
    }
};

/**
 * @type {{form: null|HTMLFormElement, formData: null|FormData}}
 */
let formSubmitRequest = {
    form: null,
    formData: null,
};

async function recaptchaCallback(token) {
    const {
        form,
        formData,
    } = formSubmitRequest;

    formData.set('g-recaptcha-response', token);

    const tabsContainers = form.querySelectorAll('.form__budget--tabs');
    let hasErrors = false;

    tabsContainers.forEach(tabsContainer => {
        const selectedValue = getSelectedTabValue(tabsContainer);
        if (selectedValue) {
            formData.append('volume', selectedValue);
        } else {
            hasErrors = true;
        }
    });

    if (hasErrors) {
        openModal('error');
        setFormDisabled(form, false);
        grecaptcha.reset();
        return;
    }

    try {
        const response = await fetch('/form/', {
            method: form.method || 'POST',
            body: formData,
        });

        if (response.ok) {
            openModal('success');
            form.reset();
            closeModal('callback');

            tracker.track('formsuccess')

            const calltouchPromise = calltouch.sendData({
                fio: formData.get('name'),
                phoneNumber: formData.get('phone'),
                email: formData.get('email'),
                subject: 'Форма обратного звонка',
                tags: formData.get('city'),
                comment: `Volume: ${formData.getAll('volume').join(', ')}${
                    form.dataset.isPrice === 'true' ? ' (Price request)' : ''}${
                    form.dataset.isWork === 'true' ? ' (Work request)' : ''}`
            });

            calltouchPromise.then(response => {
                console.log('Calltouch response:', response.status, response);
                return response.json();
            }).then(data => {
                console.log('Calltouch data:', data);
            }).catch(e => console.error('Calltouch error:', e));
        }
        else {
            openModal('error');
        }
    }
    catch (error) {
        openModal('error');
    }
    finally {
        setFormDisabled(form, false);
        grecaptcha.reset();
        tracker.track('form_send')
    }
}
const formHandler = () => {
    const setErrorState = (input, label, resetBtn, message) => {
        input.classList.add('input-error');
        label.textContent = message;
        label.classList.add('input-error');
        if (resetBtn) {
            resetBtn.classList.add('input-error');
        }
    };

    const clearErrorState = (input, label, resetBtn, originalText) => {
        input.classList.remove('input-error');
        label.classList.remove('input-error');
        label.textContent = originalText;  // Возвращаем исходный текст
        if (resetBtn) {
            resetBtn.classList.remove('input-error');
        }
    };

    const validateInput = (
        input, pattern, emptyMessage, invalidMessage, originalText) => {
        const inputWrap = input.closest('.form-fields__input-wrap');
        const label = inputWrap.querySelector('.form-fields__label');
        const resetBtn = inputWrap.querySelector('.form-fields__input-reset');
        const value = input.value.trim();
        if (value === '') {
            setErrorState(input, label, resetBtn, emptyMessage);
            return false;
        }
        else if (pattern && !pattern.test(value)) {
            setErrorState(input, label, resetBtn, invalidMessage);
            return false;
        }
        else {
            clearErrorState(input, label, resetBtn, originalText);
            return true;
        }
    };

    const formatPhone = (input) => {
        const inputNumbersValue = input.value.replace(/\D/g, '');
        let formattedInputValue = '';
        if (!inputNumbersValue) { return input.value = ''; }
        if (inputNumbersValue.length > 0) {
            formattedInputValue += inputNumbersValue.substring(0, 1) === '8'
                ? '8'
                : '+7 ';
        }
        if (inputNumbersValue.length > 1) {
            formattedInputValue += '(' + inputNumbersValue.substring(1, 4);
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

    const handleForm = (form) => {
        const nameInput = form.querySelector('input[name="name"]');
        const phoneInput = form.querySelector('input[name="phone"]');
        const emailInput = form.querySelector('input[name="email"]');
        const namePattern = /^[A-Za-zА-Яа-яЁё\s]+$/;
        const phonePattern = /^(\+7|8)\s?\(?\d{3}\)?\s?\d{3}-\d{2}-\d{2}$/;
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        const originalNameLabel = 'Введите имя'; // Исходный текст для имени
        const originalPhoneLabel = 'Телефон'; // Исходный текст для телефона
        const originalEmailLabel = 'Email'; // Исходный текст для email

        nameInput.addEventListener('input',
            () => validateInput(nameInput, namePattern, 'Заполните это поле',
                'Введите имя', originalNameLabel));

        phoneInput.addEventListener('input', () => {
            formatPhone(phoneInput);
            validateInput(phoneInput, phonePattern, 'Заполните это поле',
                'Телефон введен некорректно', originalPhoneLabel);
        });

        emailInput.addEventListener('input',
            () => validateInput(emailInput, emailPattern, 'Заполните это поле',
                'Почта введена некорректно', originalEmailLabel));

        form.addEventListener('submit', async function(event) {
            event.preventDefault();

            const formData = new FormData(form);
            formData.set('from', window.location.href);
            formData.set('from_title', document.title);

            const isNameValid = validateInput(nameInput, namePattern,
                'Заполните это поле', 'Введите имя', originalNameLabel);
            const isPhoneValid = validateInput(phoneInput, phonePattern,
                'Заполните это поле', 'Телефон введен некорректно',
                originalPhoneLabel);
            const isEmailValid = validateInput(emailInput, emailPattern,
                'Заполните это поле', 'Почта введена некорректно',
                originalEmailLabel);

            // Проверка чекбоксов
            const requiredCheckboxes = form.querySelectorAll('input[type="checkbox"][required]');
            const areCheckboxesChecked = Array.from(requiredCheckboxes).every(cb => cb.checked);
            if (!areCheckboxesChecked) {
                alert('Пожалуйста, согласитесь с условиями');
                return;
            }

            if (form.dataset.isPrice === 'true') {
                formData.set('price', '1');
            }

            if (form.dataset.isWork === 'true') {
                formData.set('work', '1');
            }

            if (isNameValid && isPhoneValid && isEmailValid) {
                formSubmitRequest.form = form;
                formSubmitRequest.formData = formData;
                setFormDisabled(form, true);
                grecaptcha.execute();
            }
        });
    };

    const inputClear = () => {
        const resetButtons = document.querySelectorAll(
            '.form-fields__input-reset');
        resetButtons.forEach(button => {
            button.addEventListener('click', function(e) {
                e.preventDefault();
                const parentDiv = button.closest('.form-fields__input-wrap');
                const inputField = parentDiv.querySelector(
                    '.form-fields__input');
                inputField.value = '';
                inputField.dispatchEvent(new Event('input', {bubbles: true}));
                inputField.dispatchEvent(new Event('change', {bubbles: true}));
            });
        });
    };

    document.querySelectorAll('.form').forEach(handleForm);
    inputClear();
};

document.addEventListener('DOMContentLoaded', () => {
    class EmailValidator {
        constructor(selector) {
            if (typeof selector === 'string') {
                this.inputs = document.querySelectorAll(selector);
            } else if (selector instanceof NodeList || Array.isArray(selector)) {
                this.inputs = selector;
            } else {
                throw new Error('Invalid selector or input elements passed.');
            }
            // Filter out any elements that don't have a value property.
            this.inputs = Array.from(this.inputs).filter(el => el && typeof el.value === 'string');
            this.init();
        }

        init() {
            this.inputs.forEach(input => {
                input.dataset.touched = 'false';

                input.addEventListener('input', (event) => {
                    if (input.dataset.touched === 'false') {
                        input.dataset.touched = 'true';
                    }
                    this.handleInput(event);
                });

                this.handleInput({target: input, isTrusted: false});
            });
        }

        handleInput(event) {
            const input = event.target;
            const value = input.value.trim();

            const isTouched = input.dataset.touched === 'true' || event.isTrusted;

            if (this.validateEmail(value)) {
                this.toggleValidity(input, true);

                if (isTouched) {
                    this.hideError(input);
                }
            } else {
                this.toggleValidity(input, false);

                if (isTouched) {
                    this.showError(input, "Введите корректный e-mail.");
                }
            }
        }

        validateEmail(email) {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        }

        toggleValidity(input, isValid) {
            if (isValid) {
                input.classList.add('valid');
                input.classList.remove('invalid');
            } else {
                input.classList.add('invalid');
                input.classList.remove('valid');
            }
        }

        showError(input, message) {
            // Look for the closest wrapper with the class .text-input__wrapper
            const wrapper = input.closest('.text-input__wrapper');
            if (wrapper) {
                const errorSpan = wrapper.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = message;
                    errorSpan.classList.remove('hidden');
                }
            }
        }

        hideError(input) {
            const wrapper = input.closest('.text-input__wrapper');
            if (wrapper) {
                const errorSpan = wrapper.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = '';
                    errorSpan.classList.add('hidden');
                }
            }
        }

        areAllInputsValid() {
            return Array.from(this.inputs).every(input => {
                return input.value.trim() !== '' && input.classList.contains('valid');
            });
        }
    }

    window.EmailValidator = EmailValidator;

    class PhoneValidator {
        constructor(selector) {
            if (typeof selector === 'string') {
                this.inputs = document.querySelectorAll(selector);
            } else if (selector instanceof NodeList || Array.isArray(selector)) {
                this.inputs = selector;
            } else {
                throw new Error("Invalid selector or input elements passed.");
            }
            this.inputs = Array.from(this.inputs).filter(el => el && typeof el.value === 'string');
            this.init();
        }
        init() {
            this.inputs.forEach(input => {
                input.dataset.touched = 'false';
                input.addEventListener('input', (event) => {
                    if (input.dataset.touched === 'false') {
                        input.dataset.touched = 'true';
                    }
                    this.handleInput(event);
                });
                this.handleInput({target: input, isTrusted: false});
            });
        }
        handleInput(event) {
            const input = event.target;
            this.formatPhoneInput(input);
            const isValid = this.validatePhone(input.value);
            this.toggleValidity(input, isValid);

            if (!isValid && input.dataset.touched === 'true') {
                this.showError(input, "Введите корректный номер.");
            } else {
                this.hideError(input);
            }
        }
        formatPhoneInput(input) {
            let rawInput = input.value.trim();
            let prefix = '';
            let digits = '';

            if (rawInput.startsWith('+7')) {
                prefix = '+7';
                digits = rawInput.slice(2).replace(/\D/g, '');
            } else if (rawInput.startsWith('8')) {
                prefix = '8';
                digits = rawInput.slice(1).replace(/\D/g, '');
            } else {
                digits = rawInput.replace(/\D/g, '');
                prefix = digits.length > 0 ? '+7' : '';
            }

            if (!digits) {
                input.value = prefix;
                return;
            }

            let formatted = prefix + ' (';
            if (digits.length > 0) {
                formatted += digits.substring(0, Math.min(3, digits.length));
            }
            if (digits.length >= 4) {
                formatted += ') ' + digits.substring(3, Math.min(6, digits.length));
            }
            if (digits.length >= 7) {
                formatted += '-' + digits.substring(6, Math.min(8, digits.length));
            }
            if (digits.length >= 9) {
                formatted += '-' + digits.substring(8, Math.min(10, digits.length));
            }

            input.value = formatted;
        }

        validatePhone(value) {
            const digits = value.replace(/\D/g, '');
            return digits.length === 11 && ['7', '8'].includes(digits[0]);
        }

        toggleValidity(input, isValid) {
            if (isValid) {
                input.classList.add('valid');
                input.classList.remove('invalid');
            } else {
                input.classList.add('invalid');
                input.classList.remove('valid');
            }
        }

        showError(input, message) {
            const wrapper = input.closest('.text-input__wrapper');
            if (wrapper) {
                const errorSpan = wrapper.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = message;
                    errorSpan.classList.remove('hidden');
                }
            }
        }

        hideError(input) {
            const wrapper = input.closest('.text-input__wrapper');
            if (wrapper) {
                const errorSpan = wrapper.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = '';
                    errorSpan.classList.add('hidden');
                }
            }
        }

        areAllInputsValid() {
            return Array.from(this.inputs).every(input => {
                return input.value.trim() !== '' && input.classList.contains('valid');
            });
        }
    }

    window.PhoneValidator = PhoneValidator;

    class BasicTextValidator {
        constructor(selector) {
            if (typeof selector === 'string') {
                this.inputs = document.querySelectorAll(selector);
            } else if (selector instanceof NodeList || Array.isArray(selector)) {
                this.inputs = selector;
            } else {
                throw new Error('Invalid selector or input elements passed.');
            }
            this.inputs = Array.from(this.inputs).filter(el => el && typeof el.value === 'string');
            this.init();
        }

        init() {
            this.inputs.forEach(input => {
                input.dataset.touched = 'false';

                input.addEventListener('input', (event) => {
                    if (input.dataset.touched === 'false') {
                        input.dataset.touched = 'true';
                    }
                    this.handleInput(event);
                });

                this.handleInput({target: input, isTrusted: false});
            });
        }

        handleInput(event) {
            const input = event.target;
            const value = input.value.trim();

            if (value === '') {
                this.toggleValidity(input, false);

                if (input.dataset.touched === 'true') {
                    this.showError(input, "Это поле обязательно.");
                }
            } else {
                this.toggleValidity(input, true);
                this.hideError(input);
            }
        }

        toggleValidity(input, isValid) {
            if (isValid) {
                input.classList.add('valid');
                input.classList.remove('invalid');
            } else {
                input.classList.add('invalid');
                input.classList.remove('valid');
            }
        }

        showError(input, message) {
            const container = input.closest('.text-input__wrapper');
            if (container) {
                const errorSpan = container.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = message;
                    errorSpan.classList.remove('hidden');
                }
            }
        }

        hideError(input) {
            const container = input.closest('.text-input__wrapper');
            if (container) {
                const errorSpan = container.querySelector('.text-input__error-message');
                if (errorSpan) {
                    errorSpan.textContent = '';
                    errorSpan.classList.add('hidden');
                }
            }
        }

        areAllInputsValid() {
            return Array.from(this.inputs).every(input => {
                return input.value.trim() !== '' && input.classList.contains('valid');
            });
        }
    }

    window.BasicTextValidator = BasicTextValidator;
})

document.addEventListener('DOMContentLoaded', () => {
    formHandler();
    modalHandler();

    const shareBtn = document.querySelector('.post__share');
    const notification = document.querySelector('.notification');

    async function copyLink() {
        const url = window.location.href;

        if (navigator.clipboard && window.isSecureContext) {
            try {
                await navigator.clipboard.writeText(url);
                showNotification();
            }
            catch (err) {
                console.error('Ошибка при копировании URL:', err);
                fallbackCopyTextToClipboard(url);
            }
        }
        else {
            fallbackCopyTextToClipboard(url);
        }
    }

    function fallbackCopyTextToClipboard(text) {
        const textArea = document.createElement('textarea');
        textArea.value = text;
        textArea.style.position = 'fixed';
        document.body.appendChild(textArea);
        textArea.focus();
        textArea.select();

        try {
            const successful = document.execCommand('copy');
            if (successful) {
                showNotification();
            }
            else {
                console.error('Fallback: Не удалось скопировать текст');
            }
        }
        catch (err) {
            console.error('Fallback: Не удалось скопировать текст', err);
        }

        document.body.removeChild(textArea);
    }

    function showNotification() {
        notification.classList.add('visible');
        setTimeout(() => {
            notification.classList.remove('visible');
        }, 3000);
    }

    if (shareBtn) {
        shareBtn.addEventListener('click', copyLink);
    }
});

// Fancybox
Fancybox.bind('[data-fancybox]', {});

let ShowroomCenter = [55.74023306899637, 37.5648144999999];
let ShowroomCardCenter = [55.567988, 37.603738];
let StorageCardCenter = [55.74023306899637, 37.5648144999999];
let SpbCardCenter = [60.000061, 30.446896];

function initShowroom() {
    const el = document.querySelector('#showroom');

    if(!el) return;

    let showroom = new ymaps.Map('showroom', {
        center: ShowroomCenter,
        zoom: 17,
    });

    let showroomPlacemark = new ymaps.Placemark(ShowroomCenter,
        {hintContent: 'Бережковская набережная, 12Б'}, {
            iconLayout: 'default#image',
            iconImageHref: '/assets/img/placemark.svg',
            iconImageSize: [30, 42],
            iconImageOffset: [-15, -45],
        });

    showroom.controls.remove('searchControl');
    showroom.controls.remove('trafficControl');
    showroom.controls.remove('typeSelector');
    showroom.controls.remove('fullscreenControl');
    showroom.controls.remove('rulerControl');
    showroom.controls.remove('geolocationControl');
    showroom.controls.remove('zoomControl');

    showroom.geoObjects.add(showroomPlacemark);
}

function initShowroomCard() {
    const el = document.querySelector('#storage');

    if(!el) return;

    let showroomCard = new ymaps.Map('storage', {
        center: ShowroomCardCenter,
        zoom: 17,
    });

    let showroomCardPlacemark = new ymaps.Placemark(ShowroomCardCenter,
        {hintContent: 'Симферопольское шоссе, 3А'}, {
            iconLayout: 'default#image',
            iconImageHref: '/assets/img/placemark.svg',
            iconImageSize: [26, 37],
            iconImageOffset: [-15, -45],
        });

    showroomCard.controls.remove('searchControl');
    showroomCard.controls.remove('trafficControl');
    showroomCard.controls.remove('typeSelector');
    showroomCard.controls.remove('fullscreenControl');
    showroomCard.controls.remove('rulerControl');
    showroomCard.controls.remove('geolocationControl');
    showroomCard.controls.remove('zoomControl');

    showroomCard.geoObjects.add(showroomCardPlacemark);
}

function initStorageCard() {
    const el = document.querySelector('#showroom_card');

    if(!el) return;

    let storageCard = new ymaps.Map('showroom_card', {
        center: StorageCardCenter,
        zoom: 17,
    });

    let storageCardPlacemark = new ymaps.Placemark(StorageCardCenter,
        {hintContent: 'Бережковская набережная, 12Б'}, {
            iconLayout: 'default#image',
            iconImageHref: '/assets/img/placemark.svg',
            iconImageSize: [26, 37],
            iconImageOffset: [-15, -45],
        });

    storageCard.controls.remove('searchControl');
    storageCard.controls.remove('trafficControl');
    storageCard.controls.remove('typeSelector');
    storageCard.controls.remove('fullscreenControl');
    storageCard.controls.remove('rulerControl');
    storageCard.controls.remove('geolocationControl');
    storageCard.controls.remove('zoomControl');

    storageCard.geoObjects.add(storageCardPlacemark);
}

function initSpbCard() {
    const el = document.querySelector('#spb');

    if(!el) return;

    let spbCard = new ymaps.Map('spb', {
        center: SpbCardCenter,
        zoom: 17,
    });

    let spbCardPlacemark = new ymaps.Placemark(SpbCardCenter,
        {hintContent: 'Пискаревский проспект, 131, стр. 4'}, {
            iconLayout: 'default#image',
            iconImageHref: '/assets/img/placemark.svg',
            iconImageSize: [26, 37],
            iconImageOffset: [-15, -45],
        });

    spbCard.controls.remove('searchControl');
    spbCard.controls.remove('trafficControl');
    spbCard.controls.remove('typeSelector');
    spbCard.controls.remove('fullscreenControl');
    spbCard.controls.remove('rulerControl');
    spbCard.controls.remove('geolocationControl');
    spbCard.controls.remove('zoomControl');
    spbCard.controls.remove('zoomControl');

    spbCard.geoObjects.add(spbCardPlacemark);

}

if(typeof ymaps !== 'undefined') {
    ymaps.ready(initShowroom);
    ymaps.ready(initShowroomCard);
    ymaps.ready(initStorageCard);
    ymaps.ready(initSpbCard);
}

//!===========================================================
//! MODAL MANAGER
//!===========================================================
/**
 * Class representing a single modal dialog.
 */
class Modal {
    /**
     * Create a modal instance.
     * @param {string} id - The ID of the modal element in the DOM.
     */
    constructor(id) {
        this.id = id;
        this.modalContent = document.getElementById(id);
        if (!this.modalContent) {
            console.error(`Modal content element not found for id: ${id}`);
            return;
        }
        this.isClosing = false;

        // Bind the transition end handler to this instance.
        this.handleTransitionEnd = this.handleTransitionEnd.bind(this);
        this.modalContent.addEventListener('transitionend', this.handleTransitionEnd);
    }

    /**
     * Opens the modal by displaying it and triggering the CSS transition.
     */
    open() {
        if (!this.modalContent) return;
        this.modalContent.style.display = 'block';
        requestAnimationFrame(() => {
            requestAnimationFrame(() => {
                this.modalContent.classList.add('active');
            });
        });
    }

    /**
     * Closes the modal by triggering the CSS transition to fade it out.
     */
    close() {
        if (!this.modalContent || this.isClosing) return;
        this.isClosing = true;
        // Remove the active class to trigger the fade-out transition.
        this.modalContent.classList.remove('active');
    }

    /**
     * Handles the transition end event.
     * Once the modal has finished fading out, it hides the element.
     * @param {TransitionEvent} e - The transition end event.
     */
    handleTransitionEnd(e) {
        if (e.target !== this.modalContent) return;
        if (this.isClosing && !this.modalContent.classList.contains('active')) {
            this.modalContent.style.display = 'none';
            this.isClosing = false;
        }
    }
}

/**
 * Class to manage multiple modals with a common overlay.
 * When opening a new modal while another is open, the current modal closes first,
 * then the new one opens automatically.
 */
class ModalManager {
    constructor() {
        /** @type {Map<string, Modal>} */
        this.modals = new Map();
        /** @type {Modal|null} */
        this.currentModal = null;
        /** @type {string|null} */
        this.queuedModalId = null;
        /** @type {Object|null} */
        this.queuedData = null;

        // Look for the common overlay element. Create it if it doesn’t exist.
        this.overlay = document.getElementById('modal-overlay');
        if (!this.overlay) {
            this.overlay = document.createElement('div');
            this.overlay.id = 'modal-overlay';
            this.overlay.className = 'modal-overlay';
            this.overlay.style.display = 'none';
            document.body.appendChild(this.overlay);
        }

        // Bind event handlers.
        this.handleOverlayTransitionEnd = this.handleOverlayTransitionEnd.bind(this);
        this.handleKeyDown = this.handleKeyDown.bind(this);

        this.overlay.addEventListener('transitionend', this.handleOverlayTransitionEnd);
        this.overlay.addEventListener('click', () => {
            if (this.currentModal) {
                this.close(this.currentModal.id);
            }
        });
        document.addEventListener('keydown', this.handleKeyDown);
    }

    /**
     * Registers a modal with the given ID if not already registered.
     * @param {string} id - The ID of the modal element.
     */
    registerModal(id) {
        if (!this.modals.has(id)) {
            const modal = new Modal(id);
            if (modal.modalContent) {
                this.modals.set(id, modal);
            }
        }
    }

    /**
     * Opens the modal with the specified ID and passes the provided data.
     * @param {string} id - The ID of the modal to open.
     * @param {Object} [data={}] - The dataset to pass to the modal.
     */
    open(id, data = {}) {
        if (this.currentModal && this.currentModal.id !== id) {
            this.queuedModalId = id;
            this.queuedData = data;
            this.close(this.currentModal.id);
            return;
        }
        this.registerModal(id);
        const modal = this.modals.get(id);
        if (!modal) return;

        this.currentModal = modal;

        // Dispatch custom event with the data
        if (modal.modalContent) {
            modal.modalContent.dispatchEvent(new CustomEvent('modalopen', {detail: data}));
        }

        // Show and animate the overlay
        this.overlay.style.display = 'block';
        requestAnimationFrame(() => {
            requestAnimationFrame(() => {
                this.overlay.classList.add('active');
            });
        });

        const scrollEl = document.scrollingElement || document.documentElement;
        scrollEl.style.overflow = 'hidden';
        modal.open();
    }

    /**
     * Closes the modal with the specified ID.
     * @param {string} id - The ID of the modal to close.
     */
    close(id) {
        const modal = this.modals.get(id);
        if (!modal) return;

        modal.close();

        if (!this.queuedModalId) {
            this.overlay.classList.remove('active');
            const scrollEl = document.scrollingElement || document.documentElement;
            scrollEl.style.overflow = '';
        }
        this.currentModal = null;

        const transitionDuration = parseFloat(getComputedStyle(modal.modalContent).transitionDuration) * 1000;
        setTimeout(() => {
            if (this.queuedModalId) {
                const queuedId = this.queuedModalId;
                const queuedData = this.queuedData || {};
                this.queuedModalId = null;
                this.queuedData = null;
                this.open(queuedId, queuedData);
            }
        }, transitionDuration || 300);
    }

    /**
     * Handles the overlay’s transition end event.
     * @param {TransitionEvent} e - The transition end event.
     */
    handleOverlayTransitionEnd(e) {
        if (e.target !== this.overlay) return;
        if (!this.overlay.classList.contains('active')) {
            this.overlay.style.display = 'none';
        }
    }

    /**
     * Handles keydown events.
     * @param {KeyboardEvent} e - The keydown event.
     */
    handleKeyDown(e) {
        if (e.key === 'Escape' && this.currentModal) {
            this.close(this.currentModal.id);
        }
    }
}

// Expose the modalManager globally.
window.modalManager = new ModalManager();

//!===========================================================
//! SWIPER MANAGER
//!===========================================================
/**
 * @class SwiperManager
 * @classdesc Manages Swiper.js slider instances with a singleton pattern.
 * Provides centralized control for creating, retrieving, updating, and destroying Swiper instances.
 * Maintains a registry of all Swiper instances and applies default configuration.
 *
 * @example
 * // Create a new Swiper instance with custom config
 * swiperManager.create('.swiper-container', {
 *   direction: 'vertical',
 *   pagination: { el: '.swiper-pagination' }
 * });
 */
class SwiperManager {
    /**
     * @constructor
     * @description Initializes a new SwiperManager with default configuration.
     * Creates an empty Map to track Swiper instances.
     */
    constructor() {
        /**
         * @member {Map} instances
         * @description Map storing active Swiper instances with CSS selectors as keys
         * @memberof SwiperManager
         */
        this.instances = new Map();
        this.defaultConfig = {
            direction: 'horizontal',
            loop: true,
            grabCursor: true,
            threshold: 5,
            lazy: true,
        };
    }

    /**
     * @method create
     * @description Creates a new Swiper instance or returns existing one
     * @param {string|HTMLElement} selector - CSS selector or DOM element
     * @param {Object} [customConfig={}] - Custom Swiper configuration
     * @returns {Swiper} Created or existing Swiper instance
     * @throws {Error} If Swiper library is not loaded
     */
    create(selector, customConfig = {}) {
        if (this.instances.has(selector)) {
            console.warn(`Swiper instance for ${selector} already exists`);
            return this.instances.get(selector);
        }

        const config = {
            ...this.defaultConfig,
            ...customConfig
        };

        const instance = new Swiper(selector, config);
        this.instances.set(selector, instance);

        return instance;
    }

    /**
     * @method get
     * @description Retrieves a Swiper instance by selector
     * @param {string} selector - Original CSS selector used for creation
     * @returns {Swiper|null} Found Swiper instance or null
     */
    get(selector) {
        return this.instances.get(selector);
    }

    /**
     * @method destroy
     * @description Destroys a Swiper instance and removes from registry
     * @param {string} selector - CSS selector used during creation
     */
    destroy(selector) {
        const instance = this.instances.get(selector);
        if (instance) {
            instance.destroy(true, true);
            this.instances.delete(selector);
        }
    }

    /**
     * @method destroyAll
     * @description Destroys all managed Swiper instances and clears registry
     */
    destroyAll() {
        this.instances.forEach((instance, selector) => {
            this.destroy(selector);
        });
    }

    /**
     * @method update
     * @description Updates an existing Swiper instance with new configuration
     * @param {string} selector - CSS selector of instance to update
     * @param {Object} [newConfig={}] - New configuration to merge
     * @returns {Swiper|null} Recreated instance or null if not found
     */
    update(selector, newConfig = {}) {
        const instance = this.instances.get(selector);
        if (!instance) return null;

        this.destroy(selector);
        return this.create(selector, {...instance.params, ...newConfig});
    }
}

/**
 * @global
 * @type {SwiperManager}
 * @description Singleton instance of SwiperManager for application-wide use
 */
const swiperManager = new SwiperManager();

//!===========================================================
//! COPY TO CLIPBOARD
//!===========================================================
/**
 * @class ShareLink
 * Handles copying the current URL with UTM parameters to clipboard,
 * providing fallback support, UI feedback, and debouncing.
 */
class ShareLink {
    /**
     * @param {string} selector - CSS selector for share buttons.
     * @param {Object} options - Optional configuration.
     * @param {string} [options.utm='utm_source=clipboard&utm_medium=copy&utm_campaign=share'] - UTM query string to append.
     * @param {number} [options.debounceDelay=300] - Debounce delay in ms.
     */
    constructor(selector = '.share-button', options = {}) {
        this.selector = selector;
        this.utm = options.utm || 'utm_source=clipboard&utm_medium=copy&utm_campaign=share';
        this.debounceDelay = options.debounceDelay || 300;
        this.revertTimeouts = new WeakMap();
        this.attachHandlers();
    }

    /**
     * Adds click event listeners with debounce to matching buttons.
     */
    attachHandlers() {
        const handler = this.debounce(this.handleCopy.bind(this), this.debounceDelay);
        document.querySelectorAll(this.selector)
            .forEach(btn => btn.addEventListener('click', handler));
    }

    /**
     * Returns the current page URL without hash, with appended UTM parameters.
     * @returns {string}
     */
    getUrlWithUtm() {
        const url = new URL(window.location.href.split('#')[0]);
        const utmParams = new URLSearchParams(this.utm);
        utmParams.forEach((value, key) => url.searchParams.set(key, value));
        return url.toString();
    }

    /**
     * Attempts to write text to clipboard using the modern API.
     * @param {string} text
     * @returns {Promise<boolean>}
     */
    async copyToClipboard(text) {
        if (navigator.clipboard && window.isSecureContext) {
            await navigator.clipboard.writeText(text);
            return true;
        }
        return false;
    }

    /**
     * Fallback copy method using a temporary textarea element.
     * @param {string} text
     * @returns {boolean}
     */
    fallbackCopy(text) {
        const textarea = document.createElement('textarea');
        textarea.value = text;
        textarea.style.position = 'fixed';
        textarea.style.top = '-1000px';
        textarea.style.left = '-1000px';
        document.body.appendChild(textarea);
        textarea.focus();
        textarea.select();
        const success = document.execCommand('copy');
        document.body.removeChild(textarea);
        return success;
    }

    /**
     * Notifies the user about success or failure.
     * @param {boolean} success
     */
    notify(success) {
        const message = success ? 'Ссылка скопирована!' : 'Не удалось скопировать ссылку.';
        if (typeof toastManager !== 'undefined') {
            toastManager.show({message, type: success ? 'default' : 'error'});
        }
    }

    /**
     * Updates button UI to indicate copy success, reverts after delay.
     * @param {HTMLElement} button
     */
    updateButtonUI(button) {
        const svgUse = button.querySelector('svg use');
        const textEl = button.querySelector('.btn__text');
        if (!svgUse || !textEl) return;

        // Cache default states
        button.dataset.defaultIconHref ??= svgUse.getAttribute('href');
        button.dataset.defaultText ??= textEl.textContent;

        // Clear existing revert timeout
        if (this.revertTimeouts.has(button)) {
            clearTimeout(this.revertTimeouts.get(button));
        }

        // Update UI
        svgUse.setAttribute('href', '/assets/icons/icons.svg#icon-true');
        textEl.textContent = 'Скопировано!';

        // Schedule UI revert
        const timeoutId = setTimeout(() => {
            svgUse.setAttribute('href', button.dataset.defaultIconHref);
            textEl.textContent = button.dataset.defaultText;
            this.revertTimeouts.delete(button);
        }, 2000);
        this.revertTimeouts.set(button, timeoutId);
    }

    /**
     * Handles the copy action: gets the UTM URL, copies it, and updates UI.
     * @param {Event} event
     */
    async handleCopy(event) {
        const button = event.currentTarget;
        const url = this.getUrlWithUtm();
        let success = false;

        try {
            success = await this.copyToClipboard(url);
            if (!success) {
                success = this.fallbackCopy(url);
            }
        } catch (e) {
            console.error('Copy failed:', e);
        }

        this.notify(success);
        if (success) {
            this.updateButtonUI(button);
        }
    }

    /**
     * Debounce function (leading edge only).
     * @param {Function} fn
     * @param {number} delay
     * @returns {Function}
     */
    debounce(fn, delay) {
        let timer = null;
        return function (...args) {
            if (timer) return;
            fn.apply(this, args);
            timer = setTimeout(() => {
                timer = null;
            }, delay);
        };
    }
}

const shareLinksHandler = new ShareLink();


//!===========================================================
//! API CLIENT
//!===========================================================
/**
 * Global API client for frontend-to-backend calls.
 * Uses callback signature: `(params…, onSuccess, onError)`.
 * @namespace window.api
 */
window.api = {
    /**
     * Search-related endpoints.
     * @namespace window.api.search
     */
    search: {
        /**
         * Fetch city suggestions.
         * @param {string} q - Query string
         * @param {Function} onSuccess - Called with parsed JSON on 2xx
         * @param {Function} [onError] - Called on network/error
         */
        city(q, onSuccess, onError) {
            fetch(`/qs/?a=city&q=${encodeURIComponent(q)}`, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' },
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.json();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('search.city error:', err);
                    onError && onError(err);
                });
        },

        /**
         * Fetch product suggestions.
         * @param {string} q
         * @param {Function} onSuccess
         * @param {Function} [onError]
         */
        products(q, onSuccess, onError) {
            fetch(`/qs/?a=products&q=${encodeURIComponent(q)}`, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' },
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.json();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('search.products error:', err);
                    onError && onError(err);
                });
        },
    },

    /**
     * Feedback submission endpoints.
     * @namespace window.api.feedback
     */
    feedback: {
        /**
         * Submit blog feedback.
         * @param {FormData} fd
         * @param {Function} onSuccess - Called with parsed JSON on 2xx
         * @param {Function} [onError]
         */
        blog(fd, onSuccess, onError) {
            fetch('/blog/', {
                method: 'POST',
                body: fd,
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.json();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('feedback.blog error:', err);
                    onError && onError(err);
                });
        },

        /**
         * Submit a review.
         * @param {FormData} fd
         * @param {Function} onSuccess
         * @param {Function} [onError]
         */
        reviews(fd, onSuccess, onError) {
            fetch('/reviews/', {
                method: 'POST',
                body: fd,
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.json();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('feedback.reviews error:', err);
                    onError && onError(err);
                });
        },
    },

    /**
     * Product comparison endpoints.
     * @namespace window.api.compare
     */
    compare: {
        /**
         * Add a product to compare.
         * @param {number|string} id
         * @param {number|string} variant
         * @param {Function} onSuccess - Called with server response text/JSON on 2xx
         * @param {Function} [onError]
         */
        add(id, variant, onSuccess, onError) {
            fetch(`/compare/?action=add&id=${encodeURIComponent(id)}&variant=${encodeURIComponent(variant)}`, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' },
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.text();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('compare.add error:', err);
                    onError && onError(err);
                });
        },

        /**
         * Remove a product from compare.
         * @param {number|string} id
         * @param {number|string} variant
         * @param {Function} onSuccess
         * @param {Function} [onError]
         */
        remove(id, variant, onSuccess, onError) {
            fetch(`/compare/?action=remove&id=${encodeURIComponent(id)}&variant=${encodeURIComponent(variant)}`, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' },
            })
                .then(resp => {
                    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
                    return resp.text();
                })
                .then(onSuccess)
                .catch(err => {
                    console.error('compare.remove error:', err);
                    onError && onError(err);
                });
        },
    },

    /**
     * Auth-related API endpoints.
     * @namespace window.api.auth
     */
    auth: {
        login: function (login, code, callback) {
            const fd = new FormData()
            fd.append('phone', login)
            if (code) {
                fd.append('code', code)
            }

            fetch('/auth/?action=login', {
                method: 'POST',
                body: fd,
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            }).then((response) => response.json())
                .then((data) => {
                    if (callback) {
                        callback(data)
                    }
                })
        },
        register: function (name, phone, email, callback) {
            const fd = new FormData();
            fd.append('name', name);
            fd.append('phone', phone);
            fd.append('email', email);

            fetch('/auth/?action=register', {
                method: 'POST',
                body: fd,
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            }).then((response) => response.json())
                .then((data) => {
                    if (callback) {
                        callback(data);
                    }
                })
                .catch(err => {
                    console.error('Ошибка запроса:', err);
                    if (callback) {
                        callback({ success: false, error: 'server_error' });
                    }
                });
        }
    },

    catalog: {
        count: function (fd, callback) {
            let str = (window.location.origin + window.location.pathname).toString();
            if (str.includes('?')) {
                str += '&';
            } else {
                str += '?';
            }

            fetch(str + 'action=count', {
                method: 'POST',
                body: fd,
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            }).then(res => res.text()).then(response => {
                if (callback) {
                    callback(response);
                }
            });
        },
    }
};

//!===========================================================
//! SEARCH MODAL HANDLER
//!===========================================================
/**
 * Search Modal class with configurable selectors
 */
class SearchModal {
    /**
     * @param {Object} options - Configuration options
     */
    constructor(options = {}) {
        // Configuration
        this.DEBOUNCE_DELAY = options.debounceDelay || 300;
        this.MIN_QUERY_LENGTH = options.minQueryLength || 1;

        // Selectors
        this.selectors = {
            form: options.formSelector || '.search-modal__container',
            input: options.inputSelector || 'input[name="q"]',
            productsList: options.productsListSelector || '.js--products',
            categoriesList: options.categoriesListSelector || '.js--categories',
            actionsElement: options.actionsElement || '.js--actions',
            countButton: options.countButtonSelector || '.search-modal__button-count',
            infoText: options.infoTextSelector || '.js--info-text',
            templateId: options.templateId || 'search-card-template'
        };

        // API function с проверкой
        this.apiSearchFunction = options.apiSearchFunction || window.api?.search?.products;

        // DOM elements
        this.form = null;
        this.input = null;
        this.productsList = null;
        this.categoriesList = null;
        this.actionsElement = null;
        this.countButton = null;
        this.infoText = null;
        this.searchCardTemplate = null;

        // Bind methods
        this.onSearchInput = this.onSearchInput.bind(this);
        this.onFormSubmit = this.onFormSubmit.bind(this);
    }



    /** Initialize the search modal */
    init() {
        this.form = document.querySelector(this.selectors.form);
        if (!this.form) return;

        this.input = this.form.querySelector(this.selectors.input);
        this.productsList = this.form.querySelector(this.selectors.productsList);
        this.categoriesList = this.form.querySelector(this.selectors.categoriesList);
        this.actionsElement = this.form.querySelector(this.selectors.actionsElement);
        this.countButton = this.form.querySelector(this.selectors.countButton);
        this.infoText = this.form.querySelector(this.selectors.infoText);
        this.searchCardTemplate = document.getElementById(this.selectors.templateId);

        this.input?.addEventListener('input', this.debounce(this.onSearchInput, this.DEBOUNCE_DELAY));
        this.form.addEventListener('submit', this.onFormSubmit);

        this.initState();
    }

    /** Initialize starting state */
    initState() {
        this.clearResults();
        this.infoText.classList.remove('hidden');
        this.infoText.textContent = 'Начните вводить запрос';
        this.actionsElement?.classList.add('hidden');
    }

    /** Handle search input */
    onSearchInput() {
        const query = this.input.value.trim();

        if (query.length < this.MIN_QUERY_LENGTH) {
            this.initState();
            return;
        }

        if (!this.apiSearchFunction) {
            this.clearResults();
            this.infoText.textContent = 'Функция поиска не определена';
            this.infoText.classList.remove('hidden');
            this.actionsElement.classList.add('hidden');
            return;
        }

        console.log('Using search function:', this.apiSearchFunction);

        this.clearResults();
        this.infoText.textContent = 'Поиск…';
        this.infoText.classList.remove('hidden');
        this.actionsElement.classList.add('hidden');

        // Success callback
        const onSuccess = (response) => {
            const items = response.items || [];
            const cats  = response.cats  || [];
            const hasItems = items.length > 0;
            const hasCats  = cats.length  > 0;

            if (!hasItems && !hasCats) {
                this.clearResults();
                this.infoText.textContent = 'Ничего не найдено';
                this.infoText.classList.remove('hidden');
                this.actionsElement.classList.add('hidden');
            } else {
                this.infoText.classList.add('hidden');
                this.renderResults(response);

                if (response.tot > 0) {
                    this.actionsElement.classList.remove('hidden');
                } else {
                    this.actionsElement.classList.add('hidden');
                }
            }
        };

        // Error callback
        const onError = (err) => {
            console.error('Search error:', err);
            this.clearResults();
            this.infoText.textContent = 'Возникла ошибка при поиске';
            this.infoText.classList.remove('hidden');
            this.actionsElement.classList.add('hidden');
        };

        // Fire off search
        this.apiSearchFunction(query, onSuccess, onError);
    }

    /** Render search results */
    renderResults(response) {
        this.renderProductList(response.items);
        this.renderCategoryList(response.cats);
        this.updateTotalCount(response.tot, response.tot_text);
    }

    /** Render product list (max 5 items) */
    renderProductList(items) {
        const list = this.productsList.querySelector('.search-modal__list');
        list.innerHTML = '';

        if (items?.length) {
            items.slice(0, 3).forEach(item =>
                list.appendChild(this.createItemElement(item, 'product'))
            );
            this.productsList.classList.remove('hidden');
        } else {
            this.productsList.classList.add('hidden');
        }
    }

    /** Render category list (max 3 categories) */
    renderCategoryList(categories) {
        const list = this.categoriesList.querySelector('.search-modal__list');
        list.innerHTML = '';

        if (categories?.length) {
            categories.slice(0, 2).forEach(cat =>
                list.appendChild(this.createItemElement(cat, 'category'))
            );
            this.categoriesList.classList.remove('hidden');
        } else {
            this.categoriesList.classList.add('hidden');
        }
    }

    /** Create item element */
    createItemElement(item, type) {
        const fragment = this.searchCardTemplate.content.cloneNode(true);
        const card = fragment.querySelector('.search-card');
        const link = card.querySelector('.search-card__link');
        const img = card.querySelector('.search-card__image');

        card.title = item.name || '';
        card.dataset.productId = type === 'product' ? item.product_id : item.cat_id;

        link.href = item.path || '#';
        link.setAttribute('aria-label', item.name || '');

        img.src = item.img || '/assets/img/main/catalog/catalog-caviar.webp';
        img.alt = item.name || '';

        card.querySelector('.search-card__title').textContent = item.name || '';

        return fragment;
    }

    /** Update total count display */
    updateTotalCount(total, totalText) {
        const btnTextEl = this.countButton.querySelector('.btn__text') || this.countButton;
        const text = total > 0 ? `Показать ${total === 1 ? '' : 'все'} ${totalText || `${total} товаров`}` : '';
        btnTextEl.textContent = text;
    }

    /** Clear search results */
    clearResults() {
        this.productsList.classList.add('hidden');
        this.categoriesList.classList.add('hidden');
        this.updateTotalCount(0, '0 товаров');
    }

    /** Form submit handler */
    onFormSubmit(e) {
        e.preventDefault();
        const query = this.input.value.trim();
        if (query.length >= this.MIN_QUERY_LENGTH) {
            this.form.submit();
        }
    }

    /** Debounce utility */
    debounce(func, wait) {
        let timeout;
        return (...args) => {
            clearTimeout(timeout);
            timeout = setTimeout(() => func.apply(this, args), wait);
        };
    }
}

//!===========================================================
//! PRODUCT LAYOUT HANDLER
//!===========================================================
(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
        const productGroups = document.querySelectorAll('.product-layout__group');
        // const anchors = document.querySelectorAll('a[href^="#"]');

        if (window.location.hash) {
            openGroupById(window.location.hash.slice(1));
        }

        window.addEventListener('hashchange', () => {
            openGroupById(window.location.hash.slice(1));
        });

        // anchors.forEach(a => {
        //     a.addEventListener('click', () => {
        //         const id = a.getAttribute('href').slice(1);
        //         openGroupById(id);
        //     });
        // });

        productGroups.forEach(group => {
            const trigger = group.querySelector('.product-layout__group-top');
            trigger.addEventListener('click', () => {
                if (group.classList.contains('collapsed')) {
                    group.classList.remove('collapsed');
                } else {
                    group.classList.add('collapsed');
                }
            });
        });
    });
})();

function openGroupById(id) {
    const group = document.getElementById(id);

    if (!group) return;

    if(group.classList.contains('js--prod-group')) {
        group.classList.remove('collapsed');
        group.scrollIntoView({behavior: 'smooth', block: 'start'});
        return;
    }

    const parent = group.closest('.js--prod-group');
    const header = document.querySelector('header');
    const offset = group.getBoundingClientRect().top;

    if(parent.classList.contains('collapsed')) {
        parent.classList.remove('collapsed');
        setTimeout(() => {
            window.scrollTo({
                top: window.scrollY + offset - header.clientHeight,
                behavior: "smooth",
            })
        }, 450);
    } else {
        window.scrollTo({
            top: window.scrollY + offset - header.clientHeight,
            behavior: "smooth",
        })
    }
}

function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

/**
 * Filter Manager
 * @classdesc Manages product filtering, sorting, and active filter display
 * @class
 */
class FilterManager {
    /**
     * @param {Object} config - Configuration object
     * @param {string} config.formSelector - CSS selector for the filter forms
     * @param {string} config.sortSelector - CSS selector for the sort dropdown
     * @param {string} config.sortButtonList - CSS selector for the sort button list
     */
    constructor(config) {
        this.config = config;
        this.forms = document.querySelectorAll(config.formSelector);
        this.sortDropdown = document.querySelector(config.sortSelector);
        this.sortButtonList = document.querySelector(config.sortButtonList);
        this.state = new URLSearchParams(window.location.search);
        this.sf = {};

        this.debugger = null;
        this.init();
    }

    /**
     * Initializes component by setting up UI and event listeners
     * @returns {void}
     */
    init() {
        this.handleShowMoreButtons();
        this.attachListeners();
        this.attachSortButtonListeners();
        this.attachTagListeners();
    }

    /**
     * Connects external debugger
     * @param {FilterDebugger} debuggerInstance - Debugger instance to use
     */
    connectDebugger(debuggerInstance) {
        this.debugger = debuggerInstance;
        this.debugger.toggle(true);
        this._log('Debugger connected');
    }

    /**
     * Internal logging method
     * @private
     */
    _log(message, type = 'info') {
        if (this.debugger) {
            this.debugger.logMessage(message, type);
            this.debugger.logCompleteState(this);
        }
    }

    /** Get current state values */
    getState() {
        return Object.fromEntries(this.state.entries());
    }

    /** Get current form values */
    getFormValues(form) {
        const values = {};

        // Get all form controls including switches
        const elements = form.querySelectorAll(
            'input, select, textarea, [role="switch"]'
        );

        elements.forEach(element => {
            const key = element.name || element.closest('[data-filter-group]')?.dataset.filterGroup;

            if (!key) return;

            if (element.type === 'checkbox' || element.getAttribute('role') === 'switch') {
                values[key] = values[key] || [];
                if (element.checked) {
                    values[key].push(element.value || 'true');
                }
            } else if (element.type === 'radio') {
                if (element.checked) {
                    values[key] = element.value;
                }
            } else if (element.tagName === 'SELECT') {
                values[key] = Array.from(element.selectedOptions).map(option => option.value);
            } else {
                values[key] = element.value;
            }
        });

        return values;
    }

    /**
     * Handles "Show more" buttons for long filter lists
     * @returns {void}
     */
    handleShowMoreButtons() {
        document.querySelectorAll('[data-filter-group]').forEach(group => {
            const items = group.querySelectorAll('.js--item-more');
            const moreButton = group.querySelector('.filter__button-more');

            // Remove button if not needed
            if (items.length <= 5) {
                moreButton?.remove();
                return;
            }

            items.forEach((item, index) => {
                if(index < 5) return;
                item.classList.add('collapsed');
            })

            if (!moreButton) return;

            let isExpanded = false;

            moreButton.addEventListener('click', () => {
                isExpanded = !isExpanded;

                // Toggle visibility
                items.forEach((item, index) => {
                    if (index < 5) return;

                    if(isExpanded) {
                        item.classList.remove('collapsed');
                    } else {
                        item.classList.add('collapsed');
                    }
                });

                // Update button text
                moreButton.textContent = isExpanded ? 'Свернуть' : 'Показать все';
            });

            group.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                checkbox.addEventListener('change', (e) => {
                    e.stopPropagation();
                    const form = checkbox.closest('form.filter-modal__container');
                    if (form) this.getTotalDebounce(form);
                });
            });
        });
    }

    /**
     Attach sort button listeners.
     * При клике на кнопку сортировки обновляется параметр sort в state,
     * обновляется URL и синхронизируется внешний вид как кнопок, так и дропдауна (если он присутствует).
     * @returns {void}
     */
    attachSortButtonListeners() {
        if (!this.sortButtonList) return;

        this.sortButtonList.addEventListener('click', (e) => {
            if (e.target.tagName === 'BUTTON' && e.target.dataset.value) {
                e.preventDefault();
                const sortValue = e.target.dataset.value;
                this.state.set('sort', sortValue);
                this.updateURL();

                // Обновляем активное состояние кнопок
                this.sortButtonList.querySelectorAll('button').forEach(btn => {
                    btn.classList.toggle('active', btn === e.target);
                });

                // Синхронизируем выбранное значение в дропдауне (если он есть)
                if (this.sortDropdown) {
                    this.sortDropdown.setAttribute('data-selected', sortValue);
                    const selectedOption = this.sortDropdown.querySelector(`.dropdown-sort__option[data-value="${sortValue}"]`);
                    if (selectedOption) {
                        const previousSelected = this.sortDropdown.querySelector('.dropdown-sort__option--selected');
                        if (previousSelected) {
                            previousSelected.classList.remove('dropdown-sort__option--selected');
                        }
                        selectedOption.classList.add('dropdown-sort__option--selected');
                        const triggerText = this.sortDropdown.querySelector('.dropdown-sort__trigger-text');
                        if (triggerText) {
                            triggerText.textContent = selectedOption.textContent;
                        }
                    }
                }
            }
        });
    }

    /**
     * Attaches event listeners to tag elements
     * @returns {void}
     */
    attachTagListeners() {
        // Mobile tags
        document.querySelectorAll('.filter-type_tag-list button.tag').forEach(tagButton => {
            tagButton.addEventListener('click', (e) => {
                e.preventDefault();
                tagButton.classList.toggle('active');

                const groupElement = tagButton.closest('[data-filter-group]');
                if (!groupElement) {
                    console.error('No group found for', tagButton);
                    return;
                }
                const group = groupElement.dataset.filterGroup;
                console.debug('Filter group:', group);

                let values = this.state.getAll(group) || [];
                const tagValue = tagButton.dataset.value;
                console.debug('Initial values:', values);
                console.debug('Clicked tag value:', tagValue);

                if (tagButton.classList.contains('active')) {
                    if (!values.includes(tagValue)) {
                        values.push(tagValue);
                    }
                } else {
                    values = values.filter(value => value !== tagValue);
                }

                console.debug('Updated values:', values);
                this.state.delete(group);
                values.forEach(value => this.state.append(group, value));
            });

        });
    }

    getTotalDebounce = debounce(this.getTotal, 250);

    getTotal(form) {
        const bis = document.querySelectorAll('.js--filter-available-count');
        if (!form) return;

        const formData = new FormData(form);

        // Добавляем дополнительные параметры для фильтрации
        const promoSwitch = form.querySelector('.filter-modal__promo [role="switch"]');
        if (promoSwitch && promoSwitch.checked) {
            formData.append('promo', '1');
        }

        const newSwitch = form.querySelector('.filter-modal__new [role="switch"]');
        if (newSwitch && newSwitch.checked) {
            formData.append('new', '1');
        }

        const seasonSwitch = form.querySelector('.filter-modal__season [role="switch"]');
        if (seasonSwitch && seasonSwitch.checked) {
            formData.append('season', '1');
        }

        const giftSwitch = form.querySelector('.filter-modal__gift [role="switch"]');
        if (giftSwitch && giftSwitch.checked) {
            formData.append('gift', '1');
        }

        api.catalog.count(formData, htmlResponse => {
            const match = htmlResponse.match(/<span[^>]+class="[^"]*js--filter-available-count[^"]*"[^>]*>([^<]+)<\/span>/);
            if (match) {
                const countText = match[1].trim();
                const numberMatch = countText.match(/\d+/);
                if (numberMatch) {
                    const cnt = parseInt(numberMatch[0], 10);
                    const bis = document.querySelectorAll('.js--filter-available-count');
                    bis.forEach(e => {
                        let text = `${cnt} товар`;
                        if (cnt % 10 === 1 && cnt % 100 !== 11) {
                            text = `${cnt} товар`;
                        } else if (cnt % 10 >= 2 && cnt % 10 <= 4 && (cnt % 100 < 10 || cnt % 100 >= 20)) {
                            text = `${cnt} товара`;
                        } else {
                            text = `${cnt} товаров`;
                        }
                        e.textContent = `Товаров подходит: ${text}`;
                    });
                } else {
                    const bis = document.querySelectorAll('.js--filter-available-count');
                    bis.forEach(e => {
                        e.textContent = 'Ошибка: не удалось получить количество';
                    });
                }
            } else {
                const bis = document.querySelectorAll('.js--filter-available-count');
                bis.forEach(e => {
                    e.textContent = 'Ошибка: не удалось получить количество';
                });
            }
        });
    }

    /**
     * Attaches event listeners to form elements
     * @returns {void}
     */
    attachListeners() {
        this.forms.forEach(form => {
            const urlParams = new URLSearchParams(window.location.search);
            const checkboxes = form.querySelectorAll('input[type="checkbox"]');
            checkboxes.forEach(checkbox => {
                if (checkbox.hasAttribute('role') && checkbox.getAttribute('role') === 'switch') {
                    // Для свитчей
                    checkbox.checked = urlParams.get(checkbox.name) === '1';
                } else {
                    // Для чекбоксов с массивом значений
                    if (checkbox.name.endsWith('[]')) {
                        const values = urlParams.getAll(checkbox.name);
                        checkbox.checked = values.includes(checkbox.value);
                    }
                }
            });

            // Инициализация чекбокса "Акция" из URL
            const promoSwitch = form.querySelector('.filter-modal__promo [role="switch"]');
            if (promoSwitch) {
                const urlParams = new URLSearchParams(window.location.search);
                promoSwitch.checked = urlParams.get('promo') === '1';
            }
            // Инициализация чекбокса "Новые поступления" из URL
            const newSwitch = form.querySelector('.filter-modal__new [role="switch"]');
            if (newSwitch) {
                const urlParams = new URLSearchParams(window.location.search);
                newSwitch.checked = urlParams.get('new') === '1';
            }
            // Инициализация чекбокса "Сезон" из URL
            const seasonSwitch = form.querySelector('.filter-modal__season [role="switch"]');
            if (seasonSwitch) {
                const urlParams = new URLSearchParams(window.location.search);
                seasonSwitch.checked = urlParams.get('season') === '1';
            }
            // Инициализация чекбокса "Подарочная упаковка" из URL
            const giftSwitch = form.querySelector('.filter-modal__gift [role="switch"]');
            if (giftSwitch) {
                const urlParams = new URLSearchParams(window.location.search);
                giftSwitch.checked = urlParams.get('gift') === '1';
            }

            form.addEventListener('submit', this.handleSubmit.bind(this));
            form.querySelectorAll('[data-reset-group]').forEach(btn => {
                if (btn.classList.contains('filter__button-reset')) {
                    btn.addEventListener('click', e => {
                        e.preventDefault();
                        this._log(`Reset group button clicked:, ${e.target.dataset.resetGroup}`);

                        if(btn.closest('.js--subfilter-modal')) {
                            this.resetSf(false);
                        } else {
                            this.resetGroup(e.target.dataset.resetGroup);
                        }

                        this.getTotalDebounce(form);
                    });
                }
            });

            const resetAllBtns = form.querySelectorAll('button[type="reset"]');

            if(resetAllBtns.length) {
                resetAllBtns.forEach(btn => btn.addEventListener('click', e =>{
                    e.preventDefault();
                    this._log('Reset all button clicked')
                    this.resetAll();
                    this.getTotalDebounce(form);
                }))
            }

            form.addEventListener('input', (e) => {
                const { target } = e;

                if(target.closest('.js--search-subfilter')) {
                    clearTimeout(debounceSimple);
                    debounceSimple = setTimeout(() => this.cbSfSearch(), 200)
                    return;
                }

                this._log(`Input changed: ${target.name} = ${target.value}`);
                this.debugger?.logCompleteState(this);
                this.getTotalDebounce(form);
            });

            form.addEventListener('change', (e) => {
                this._log(`Change detected: ${e.target.name} = ${e.target.value}`);
                this.debugger?.logCompleteState(this);
                this.getTotalDebounce(form);
            });

            form.addEventListener('click', (e) => {
                const { target } = e;

                // Добавьте блокировку обработки для чекбоксов
                if (e.target.matches('input[type="checkbox"]')) {
                    return;
                }

                // subfilter events
                if(
                    target.classList.contains('js--show-subfilter') ||
                    target.closest('.js--show-subfilter')
                ) { this.cbSfShow(target) }

                if(
                    target.classList.contains('js--hide-subfilter') ||
                    target.closest('.js--hide-subfilter')
                ) { this.cbSfHide(target) }

                if(target instanceof HTMLElement && (
                    target.classList.contains('js--confirm-subfilter') ||
                    target.closest('.js--confirm-subfilter')
                )) { this.cbSfConfirm(e, target) }

                if(target instanceof HTMLElement &&
                    target.classList.contains('text-input__reset') &&
                    target.closest('.js--search-subfilter')
                ) {
                    clearTimeout(debounceSimple);
                    debounceSimple = setTimeout(() => this.cbSfSearch(), 0)
                }

                // Mobile paramas tags
                if(target.classList.contains(this.config.filterTagItemSelector)) {
                    clearTimeout(debounceSimple);
                    debounceSimple = setTimeout(() => this.eventClickTag(target, form), 200)
                }
            })

            form.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                checkbox.addEventListener('change', (e) => {
                    e.preventDefault();
                    e.stopPropagation();
                    this.getTotalDebounce(form);
                });
            });

            // Track all initial values
            setTimeout(() => {
                this._log('Initial form state');
                this.debugger?.logCompleteState(this);
            }, 100);

            // Обновляем счетчик при инициализации
            this.forms.forEach(form => {
                this.getTotalDebounce(form);
            });
        });

        // Sort dropdown handler
        if (this.sortDropdown) {
            // Parse dropdown options
            const options = JSON.parse(this.sortDropdown.dataset.options);

            // Function to update button text
            const updateButtonText = (value) => {
                if (!options || typeof (options.find) === 'undefined')
                    return;

                const selectedOption = options.find(opt => opt.value === value);
                if (selectedOption) {
                    this.sortDropdown.querySelector('.dropdown-sort__trigger-text').textContent = selectedOption.text;
                }
            };

            // Event listener for changes
            this.sortDropdown.addEventListener('change', (event) => {
                const sortValue = event.detail.value || 'default';
                this.state.set('sort', sortValue);
                updateButtonText(sortValue);
                this.updateURL();
            });

            // Initial setup
            const initialSortValue = this.sortDropdown.dataset.selected || 'default';
            this.state.set('sort', initialSortValue);
            updateButtonText(initialSortValue);
        }

        // Reset Filter Tags
        const tags = document.querySelectorAll('.fast-filter__tags .tag');

        tags.forEach(e => {
            e.addEventListener('click', () => {
                const md = e.dataset.tag;
                if (md == 'param') {
                    let loc = location.href;
                    loc = loc.replace('&' + e.dataset.text, '').replace(e.dataset.text, '');
                    location.href = loc;
                } else if (md == 'all') {
                    location.search = '';
                } else if (md == 'price') {
                    const sp = new URLSearchParams(location.search);
                    sp.delete('price_min');
                    sp.delete('price_max');
                    location.search = sp.toString();
                } else {
                    const sp = new URLSearchParams(location.search);
                    sp.delete(md);
                    location.search = sp.toString();
                }
            });
        });

        this.attachMobileSortButtons();
        this.attachHideButtons();
    }

    /**
     * Handles mobile sort buttons
     * @returns {void}
     */
    attachMobileSortButtons() {
        const mobileSortButtons = document.querySelectorAll('.modal-sort__button');
        mobileSortButtons.forEach(button => {
            button.addEventListener('click', () => {
                const value = button.getAttribute('data-value');
                this.state.set('sort', value);
                this.updateURL();
            });
        });
    }

    /**
     * Handles filter section collapse/expand
     * @returns {void}
     */
    attachHideButtons() {
        const filterTops = document.querySelectorAll('.filter__top');

        filterTops.forEach(top => {
            top.addEventListener('click', (e) => {
                if (e.target.classList.contains('filter__button-reset')) return;

                e.preventDefault();
                const filter = top.closest('.filter');
                const filterContent = filter.querySelector('.filter__content');
                const moreButton = filter.querySelector('.filter__button-more');

                top.classList.toggle('active');

                if (filterContent) {
                    filterContent.classList.toggle('collapsed');
                    if (moreButton) {
                        moreButton.classList.toggle('collapsed');
                    }
                }
            });
        });
    }

    /**
     * Resets a specific filter group
     * @param {string} groupName - Name of filter group to reset
     * @returns {void}
     */
    resetGroup(groupName, btn = false) {
        this._log(`Resetting group:, ${groupName}`);
        const group = document.querySelector(`[data-filter-group="${groupName}"]`);

        if (!group) {
            console.error(`Group with name "${groupName}" not found.`);
            return;
        }

        const isRadioGroup = !!group.querySelector('input[type="radio"]');

        group.querySelectorAll('input').forEach(input => {
            if (isRadioGroup) {
                input.checked = input.value === 'any';
            } else {
                input.checked = false;
            }
        });

        const minPriceInput = group.querySelector('input[name="price_min"]');
        const maxPriceInput = group.querySelector('input[name="price_max"]');

        if (minPriceInput && maxPriceInput) {
            minPriceInput.value = minPriceInput.getAttribute('min');
            maxPriceInput.value = maxPriceInput.getAttribute('max');

            minPriceInput.dispatchEvent(new Event('input', {bubbles: true}));
            maxPriceInput.dispatchEvent(new Event('input', {bubbles: true}));
        }

        this.state.delete(groupName);
    }

    /**
     * Resets all filters to default state
     * @returns {void}
     */
    resetAll() {
        this._log('Resetting all filters')
        this.state = new URLSearchParams();
        document.querySelectorAll('[data-filter-group]').forEach(group => {
            const isRadioGroup = !!group.querySelector('input[type="radio"]');
            const tags = group.querySelectorAll('.js--filter__tags-item.active');

            group.querySelectorAll('input').forEach(input => {
                input.checked = isRadioGroup && input.value === 'any';
            });

            if(tags.length) {
                tags.forEach(tag => tag.classList.remove('active'));
            }

            this.renderTags(group);
        });

        const form = document.querySelector('.filter-modal__container');
        form.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
            checkbox.checked = false;
        });

        this.state.clear();
        this.updateUrl();
        this.updateFilterCounts();
    }

    /**
     * Handles form submission
     * @param {Event} e - Submit event
     * @returns {void}
     */
    handleSubmit(e) {
        e.preventDefault();
        this._log('Form submitted');
        const form = e.target;
        const formData = new FormData(form);

        // Проверяем состояние чекбокса "Акция"
        const promoSwitch = form.querySelector('.filter-modal__promo [role="switch"]')
        if (promoSwitch && promoSwitch.checked) {
            formData.append('promo', '1');
        }
        // Проверяем состояние чекбокса "Новых поступлений"
        const newSwitch = form.querySelector('.filter-modal__new [role="switch"]')
        if (newSwitch && newSwitch.checked) {
            formData.append('new', '1');
        }
        // Проверяем состояние чекбокса "Сезон"
        const seasonSwitch = form.querySelector('.filter-modal__season [role="switch"]')
        if (seasonSwitch && seasonSwitch.checked) {
            formData.append('season', '1');
        }
        // Проверяем состояние чекбокса "Подарочная упаковка"
        const giftSwitch = form.querySelector('.filter-modal__gift [role="switch"]')
        if (giftSwitch && giftSwitch.checked) {
            formData.append('gift', '1')
        }

        // Use the data-selected attribute from the dropdown as the sort value.
        if (this.sortDropdown) {
            // Fallback to 'default' if no value is set.
            formData.append('sort', this.sortDropdown.dataset.selected || 'default');
        }

        // Append tag values to formData
        document.querySelectorAll('.filter-type_tag-list button.tag.active').forEach(tagButton => {
            const group = tagButton.closest('[data-filter-group]').dataset.filterGroup;
            const tagValue = tagButton.dataset.value;
            formData.append(group, tagValue);
        });

        // Update the URL with the new search parameters.
        const url = new URL(window.location.href);
        url.pathname = '/catalog/';
        url.search = new URLSearchParams(formData).toString();
        window.location.href = url.toString();
    }

    /**
     * Updates browser URL with current state
     * @returns {void}
     */
    updateURL() {
        this._log(`Updating URL with state:, ${this.state.toString()}`)
        window.location.search = this.state.toString();
    }

    cbSfShow(target) {
        this.sf.confirm = false;
        this.sf.group = target.closest('[data-filter-group]');

        if(!this.sf.group) return;

        this.sf.modal = this.sf.group.querySelector('.js--subfilter-modal');
        this.sf.tagsWrap = this.sf.group.querySelector('.js--filter-tags');

        if(!this.sf.modal) return;

        this.sf.inps = this.sf.modal.querySelectorAll('.filter__fieldset input');
        this.sf.search = this.sf.modal.querySelector('.js--search-subfilter input');

        const { modal, inps } = this.sf;
        const modalBody = modal.querySelector('.filter-modal__body');
        const itemsCollapse = modal.querySelectorAll('.collapsed');

        if(modalBody) { new SimpleBar(modalBody); }

        if(itemsCollapse.length) {
            itemsCollapse.forEach(item => item.classList.remove('collapsed'));
        }

        if(inps.length) {
            this.sf.state = [];

            const inpsChecked = Array.from(inps).filter(inp => inp.checked);

            if(inpsChecked.length) {
                inpsChecked.forEach(inp => {
                    let obj = {};

                    obj.name = inp.name;
                    obj.value = inp.value;

                    this.sf.state.push(obj);
                })
            }
        }

        this.modalSfShow();
    }

    cbSfHide(target) {
        this.modalSfHide();
        this.resetSf();

        const form = target.closest('form.filter-modal__container');
        if(form) { this.getTotalDebounce(form) }
    }

    cbSfConfirm() {
        this.renderTags();
        this.modalSfHide();
    }

    eventClickTag(target, form) {
        const group = target.closest('[data-filter-group]');

        if(!group) return;

        if(target.dataset.type === 'radio') {
            const tags = group.querySelectorAll('.js--filter__tags-item');
            const inps = group.querySelectorAll('.filter__fieldset input');

            if(tags.length) {
                tags.forEach(tag => tag.classList.remove('active'));
            }

            if(inps.length) {
                inps.forEach(inp => inp.checked = false)
            }
        }

        const inp = group.querySelector(`[name="${target.dataset.name}"][value="${target.dataset.value}"]`);

        inp.checked = target.classList.contains('active') ? false : true;
        target.classList.toggle('active');
        this.getTotalDebounce(form);
    }

    cbSfSearch() {
        const { modal, search } = this.sf;
        const items = modal.querySelectorAll('.js--item-more');
        const itemsFiltered = Array.from(items).filter(item => this.collaseInp(search.value.toUpperCase(), item));

        if(!itemsFiltered.length) {
            modal.classList.add('subfilter-modal__empty')
            return;
        }

        modal.classList.remove('subfilter-modal__empty')
    }

    collaseInp(val, item) {
        let text = item.querySelector('.checkbox__text');

        if(!text) return;

        text = text.textContent.toUpperCase();

        if(text.includes(val)) {
            item.classList.remove('collapsed');
        } else {
            item.classList.add('collapsed');
        }

        return text.includes(val);
    }

    createTag(name, value, text = value, active = false) {
        const btn = document.createElement('button');
        btn.className = 'tab tab-primary tab-size_xs tab-theme_light filter__tags-item js--filter__tags-item';
        btn.type = 'button';
        btn.dataset.name = name;
        btn.dataset.value = value;

        if(active) { btn.className += ' active' }

        const span = document.createElement('span');
        span.className = 'tab__text';
        span.textContent = text;

        const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
        svg.classList.add('tab__icon');
        svg.setAttribute('aria-hidden', 'true');

        const use = document.createElementNS('http://www.w3.org/2000/svg', 'use');
        use.setAttribute('href', '/assets/icons/icons.svg#icon-close');

        svg.append(use);
        btn.append(span, svg);

        return btn;
    }

    renderTags(group = false) {
        let { inps, tagsWrap } = this.sf;

        if (group) {
            tagsWrap = group.querySelector('.js--filter-tags');
            inps = group.querySelectorAll('.filter__fieldset input');
        }

        if(!inps.length || !tagsWrap) return;

        const tagsContainer = document.createDocumentFragment();
        const inpsChecked = Array.from(inps).filter(inp => inp.checked);
        const defaultCount = 5;
        const setTags = (inp, active = false) => {
            if(!inp) return;

            const text = inp.closest('.js--item-more').querySelector('.checkbox__text');

            tagsContainer.append(this.createTag(
                inp.name, inp.value, text ? text.textContent : undefined, active
            ))
        }

        if(!inpsChecked.length) {
            for (let i = 0; i < defaultCount; i++) { setTags(inps[i]) }
        } else if(inpsChecked.length > 5) {
            inpsChecked.forEach(inp => setTags(inp, true));
        } else {
            const inpsPart = Array
                .from(inps)
                .filter(inp => !inp.checked)
                .slice(0, defaultCount - inpsChecked.length);

            inpsChecked.forEach(inp => setTags(inp, true));
            inpsPart.forEach(inp => setTags(inp, false));
        }

        tagsWrap.innerHTML = '';
        tagsWrap.append(tagsContainer);
    }

    modalSfShow() {
        const { modal } = this.sf;

        modal.style.display = 'block';
        modal.classList.add('active');
    }

    modalSfHide() {
        const { modal } = this.sf;

        modal.classList.remove('active');
        modal.style.display = 'none';
    }

    resetSf(isSetState = true) {
        const { modal, search, inps, state } = this.sf;

        modal.classList.remove('subfilter-modal__empty');

        if(search) { search.value = '' }

        if(!inps.length) return;

        inps.forEach(inp => {
            let wrap = inp.closest('.js--item-more.collapsed');

            if(wrap) { wrap.classList.remove('collapsed') }
            inp.checked = false;
        });

        if(!isSetState || !state.length) return;

        state.forEach(obj => {
            let curInp = Array.from(inps).find(inp => inp.name === obj.name && inp.value === obj.value);

            if(!curInp) return;

            curInp.checked = true;
        })
    }
}

// Инициализация
let filterManager;

document.addEventListener('DOMContentLoaded', () => {
    filterManager = new FilterManager({
        formSelector: 'form.filter-modal__container',
        filterTagItemSelector: 'js--filter__tags-item'
    });
});

//!===========================================================
//! CONTACT INPUT VALIDATOR
//!===========================================================

class ContactInputValidator {
    /**
     * @param {string | NodeList | HTMLInputElement[]} selector - A CSS selector or list of input elements.
     */
    constructor(selector) {
        if (typeof selector === 'string') {
            this.inputs = document.querySelectorAll(selector);
        } else if (selector instanceof NodeList || Array.isArray(selector)) {
            this.inputs = selector;
        } else {
            throw new Error('Invalid selector or input elements passed.');
        }
        // Only manage elements that have a "value" property.
        this.inputs = Array.from(this.inputs).filter(el => el && typeof el.value === 'string');
        this.init();
    }

    /**
     * Attach event listeners to each input.
     */
    init() {
        this.inputs.forEach(input => {
            // Reset mode classification.
            input.dataset.validationType = '';
            input.addEventListener('input', event => this.handleInput(event));
        });
    }

    handleInput(event) {
        const input = event.target;
        const rawValue = input.value;
        const pure = rawValue.replace(/[+\(\)\s-]/g, '');

        // Determine the new mode.
        let newMode = '';
        if (/[a-zA-Z@]/.test(pure)) {
            newMode = 'email';
        } else {
            if (pure && (pure[0] === '7' || pure[0] === '8')) {
                newMode = 'phone';
            } else {
                newMode = 'email';
            }
        }

        const previousMode = input.dataset.validationType || '';
        if (newMode !== previousMode) {
            input.dataset.validationType = newMode;
            if (newMode === 'email') {
                this.sanitizeEmailInput(input);
            } else {
                this.formatPhoneInput(input);
            }
        } else {
            if (newMode === 'phone') {
                this.formatPhoneInput(input);
            }
        }

        // Validate based on current mode.
        if (input.dataset.validationType === 'phone') {
            if (this.validatePhone(input)) {
                this.toggleValidity(input, true);
                this.hideError(input);
            } else {
                this.toggleValidity(input, false);
                this.showError(input, "Введите корректный номер.");
            }
        } else { // Email mode.
            if (this.validateEmail(input)) {
                this.toggleValidity(input, true);
                this.hideError(input);
            } else {
                this.toggleValidity(input, false);
                this.showError(input, "Введите корректный e-mail.");
            }
        }
    }

    /**
     * Format the phone number.
     * - Uses "8 (" if the number starts with 8; otherwise "+7 (".
     * - Then applies formatting: (XXX) XXX-XX-XX.
     *
     * @param {HTMLInputElement} input
     */
    formatPhoneInput(input) {
        const numbers = input.value.replace(/\D/g, '');
        if (!numbers) {
            input.value = '';
            return;
        }
        let formatted = '';
        if (numbers[0] === '8') {
            formatted = '8 (';
        } else {
            formatted = '+7 (';
        }
        if (numbers.length > 1) formatted += numbers.substring(1, 4);
        if (numbers.length >= 5) formatted += ') ' + numbers.substring(4, 7);
        if (numbers.length >= 8) formatted += '-' + numbers.substring(7, 9);
        if (numbers.length >= 10) formatted += '-' + numbers.substring(9, 11);
        input.value = formatted;
    }

    /**
     * Validate phone by ensuring exactly 11 digits.
     *
     * @param {HTMLInputElement} input
     * @returns {boolean}
     */
    validatePhone(input) {
        const digits = input.value.replace(/\D/g, '')
        return digits.length === 11
    }

    /**
     * Validate the email using a simple regex.
     *
     * @param {HTMLInputElement} input
     * @returns {boolean}
     */
    validateEmail(input) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(input.value.trim());
    }

    /**
     * Remove phone-formatting characters if switching to email mode.
     * This removes any occurrences of +, (, ), spaces, and -.
     *
     * @param {HTMLInputElement} input
     */
    sanitizeEmailInput(input) {
        input.value = input.value.replace(/[+\(\)\s-]/g, '');
    }

    /**
     * Toggle CSS classes based on validity.
     *
     * @param {HTMLInputElement} input
     * @param {boolean} isValid
     */
    toggleValidity(input, isValid) {
        if (isValid) {
            input.classList.add('valid');
            input.classList.remove('invalid');
        } else {
            input.classList.add('invalid');
            input.classList.remove('valid');
        }
    }

    /**
     * Show an error message in the span near the input.
     *
     * @param {HTMLInputElement} input
     * @param {string} message
     */
    showError(input, message) {
        const wrapper = input.closest('.text-input__wrapper');
        if (wrapper) {
            const errorSpan = wrapper.querySelector('.text-input__error-message');
            if (errorSpan) {
                errorSpan.textContent = message;
                errorSpan.classList.remove('hidden');
            }
        }
    }

    /**
     * Hide the error message.
     *
     * @param {HTMLInputElement} input
     */
    hideError(input) {
        const wrapper = input.closest('.text-input__wrapper');
        if (wrapper) {
            const errorSpan = wrapper.querySelector('.text-input__error-message');
            if (errorSpan) {
                errorSpan.textContent = '';
                errorSpan.classList.add('hidden');
            }
        }
    }

    /**
     * Check if all managed inputs are valid.
     *
     * @returns {boolean} True if every input is valid.
     */
    areAllInputsValid() {
        return Array.from(this.inputs).every(input => {
            return input.value.trim() !== '' && input.classList.contains('valid');
        });
    }

    /**
     * Валидирует все инпуты на сабмите, включая пустые поля.
     * @returns {boolean} True если все валидны.
     */
    validateOnSubmit() {
        let allValid = true;
        this.inputs.forEach(input => {
            if (input.value.trim() === '') {
                if (input.hasAttribute('required')) {
                    this.showError(input, 'Поле обязательно для заполнения');
                    this.toggleValidity(input, false);
                    allValid = false;
                }
            } else {
                const event = new Event('input', { bubbles: true });
                input.dispatchEvent(event);
                if (!input.classList.contains('valid')) {
                    allValid = false;
                }
            }
        });
        return allValid;
    }
}
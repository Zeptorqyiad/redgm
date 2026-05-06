function setupPags() {
    const pagItems = document.querySelectorAll('.pagination__link');
    pagItems.forEach(e => {
        if (e.dataset.cb && !e.dataset.init) {
            e.addEventListener('click', ev => {
                ev.preventDefault();
                CALLBACKS[e.dataset.cb](e);
            });

            e.dataset.init = true;
        }
    });
}

document.addEventListener('DOMContentLoaded', () => {
    setupPags();
});
document.addEventListener('DOMContentLoaded', () => {
    const accordions = document.querySelectorAll('.filter-modal__accordeon');
    accordions.forEach(accordion => {
        const button = accordion.querySelector('.filter-modal__accordeon--btn');
        const content = accordion.querySelector('.filter-modal__accordeon-content');

        content.classList.add('open');
        button.classList.add('open');

        button.addEventListener('click', () => {
            content.classList.toggle('open');
            button.classList.toggle('open');
        });
    });
});
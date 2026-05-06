document.addEventListener('DOMContentLoaded', () => {
    const cards = document.querySelectorAll('.contacts-card');

    cards.forEach((card, index) => {
        card.addEventListener('mouseover', () => {
            const front = card.querySelector('.contacts-card__front');
            const back = card.querySelector('.contacts-card__back');
            front.classList.add('active');
            back.classList.add('active');
        });

        card.addEventListener('mouseout', () => {
            const front = card.querySelector('.contacts-card__front');
            const back = card.querySelector('.contacts-card__back');
            front.classList.remove('active');
            back.classList.remove('active');
        });

        if (index % 2 == 0) {
            card.classList.add('active');
        }
    });
});
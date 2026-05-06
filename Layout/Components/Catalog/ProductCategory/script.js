document.addEventListener('DOMContentLoaded', function() {
    const categoryLinks = document.querySelectorAll('.other-product-category__ls--title');

    categoryLinks.forEach(link => {
        const categoryItem = link.closest('.other-product-category');
        let activeTimeout;

        link.addEventListener('mousedown', () => {
            categoryItem.classList.add('press');
        });

        link.addEventListener('mouseup', () => {
            activeTimeout = setTimeout(() => {
                categoryItem.classList.remove('press');
            }, 150);
        });

        link.addEventListener('mouseleave', () => {
            clearTimeout(activeTimeout);
            categoryItem.classList.remove('press');
        });

        link.addEventListener('touchstart', () => {
            categoryItem.classList.add('press');
        });

        link.addEventListener('touchend', () => {
            activeTimeout = setTimeout(() => {
                categoryItem.classList.remove('press');
            }, 150);
        });
    });
});
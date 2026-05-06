document.addEventListener('DOMContentLoaded', function () {
    const items = document.querySelectorAll('.accordion');

    items.forEach(item => {
        const body = item.querySelector('.accordion__body');

        function setMaxHeight() {
            const contentHeight = body.querySelector('div').scrollHeight;
            body.style.maxHeight = `${contentHeight + 20}px`;
        }

        window.addEventListener('resize', function () {
            if (item.classList.contains('accordion_active')) {
                setMaxHeight();
            }
        });

        item.addEventListener('click', () => {
            item.classList.toggle('accordion_active');

            if (item.classList.contains('accordion_active')) {
                setMaxHeight();
            } else {
                body.style.maxHeight = '0px';
            }
        });
    });
});

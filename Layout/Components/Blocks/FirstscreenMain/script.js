
document.addEventListener('DOMContentLoaded', function() {
    // checking for blocks
    const blocks = document.querySelectorAll('.firstscreen-main__block');
    if (blocks.length === 0) {
        return;
    }

    // first block text animation
    document.body.classList.add('loaded');

    // blocks hover effect
    const top = document.querySelector('.firstscreen-main__block-top');
    const bottom = document.querySelector('.firstscreen-main__block-bottom');
    const firstBlock = blocks[0];

    firstBlock.classList.add('firstscreen-main__block--active');
    top.classList.add('firstscreen-main__block-top--active');
    bottom.classList.add('firstscreen-main__block-bottom--active');

    blocks.forEach(block => {
        block.addEventListener('mouseover', function() {
            blocks.forEach(b => b.classList.remove('firstscreen-main__block--active'));
            block.classList.add('firstscreen-main__block--active');

            if (block === firstBlock) {
                top.classList.add('firstscreen-main__block-top--active');
                bottom.classList.add('firstscreen-main__block-bottom--active');
            } else {
                top.classList.remove('firstscreen-main__block-top--active');
                bottom.classList.remove('firstscreen-main__block-bottom--active');
            }
        });
    });
});

lottie.loadAnimation({
    container:  document.getElementById('lottie-animation'),
    renderer: 'svg',
    loop: true,
    autoplay: true,
    path: '/assets/anim/data.json'
});

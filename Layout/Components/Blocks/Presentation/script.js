function playVideoReviews() {
    const videoElements = document.querySelectorAll(
        '.presentation__video.video');
    let canPause = false;

    videoElements.forEach(el => {
        const video = el.querySelector('video');

        el.addEventListener('click', function() {
            // if hidden, ignore
            if (el.querySelector('.presentation__video-button').
            classList.
            contains('presentation__video-button--hide')) {
                return;
            }

            el.querySelector('.presentation__video-mask').
            classList.
            add('presentation__video-mask--hide');
            el.querySelector('.presentation__video-button').
            classList.
            add('presentation__video-button--hide');
            video.play();
            canPause = false;
            setTimeout(() => {
                video.controls = true;
                canPause = true;
            }, 250);
        });

        video.addEventListener('pause', function() {
            if (!canPause) {
                return;
            }

            video.controls = false;
            el.querySelector('.presentation__video-mask').
            classList.
            remove('presentation__video-mask--hide');
            el.querySelector('.presentation__video-button').
            classList.
            remove('presentation__video-button--hide');
        });

        document.addEventListener('visibilitychange', function() {
            if (document.hidden) {
                video.pause();
            }
        });
    });

}

playVideoReviews();

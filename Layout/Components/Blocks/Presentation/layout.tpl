<?php
/** @var array $data */

?>

<section class="presentation">
    <div class="presentation__container wrapper">

        <div class="presentation__info">
            <h2 class="presentation__title title">
                <span class="presentation__title-accent"><?= $data['titleAccent'] ?></span>
                <span><?= $data['title'] ?></span>
            </h2>

            <div class="presentation__text-f presentation__text text-f"><?= $data['textFirst'] ?></div>

            <div class="presentation__video video presentation__video-mobile">
                <div class="presentation__video-mask"></div>
                <video class="presentation__video-video"
                       data-src="<?= $data['video'] ?>"
                       src="<?= $data['video'] ?>"></video>
                <button class="presentation__video-button button-secondary">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                        <path d="M16.5708 12.8575C17.2182 12.4691 17.2182 11.5309 16.5708 11.1425L9.5145 6.9087C8.84797 6.50878 8 6.9889 8 7.76619L8 16.2338C8 17.0111 8.84797 17.4912 9.51449 17.0913L16.5708 12.8575Z"
                              fill="#ffffff" />
                    </svg>
                </button>
                </svg>
            </div>

            <div class="presentation__text-s presentation__text text-s"><?= $data['textSec'] ?></div>

            <a class="presentation__link link-f" href="/delivery/">
                о поставке
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                    <path fill-rule="evenodd"
                          clip-rule="evenodd"
                          d="M17.6674 15.8286C17.1151 15.8286 16.6674 15.3809 16.6674 14.8286V8.75751L7.06076 18.3641C6.67024 18.7546 6.03707 18.7546 5.64655 18.3641C5.25603 17.9736 5.25603 17.3404 5.64655 16.9499L15.2532 7.3433L9.18208 7.3433C8.6298 7.3433 8.18208 6.89558 8.18208 6.3433C8.18208 5.79101 8.6298 5.3433 9.18208 5.3433L17.6674 5.3433C18.2196 5.3433 18.6674 5.79101 18.6674 6.3433V14.8286C18.6674 15.3809 18.2196 15.8286 17.6674 15.8286Z"
                          fill="none" />
                </svg>
            </a>

            <a class="presentation__link link-s" href="/quality/">
                контроль качества
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                    <path fill-rule="evenodd"
                          clip-rule="evenodd"
                          d="M17.6674 15.8286C17.1151 15.8286 16.6674 15.3809 16.6674 14.8286V8.75751L7.06076 18.3641C6.67024 18.7546 6.03707 18.7546 5.64655 18.3641C5.25603 17.9736 5.25603 17.3404 5.64655 16.9499L15.2532 7.3433L9.18208 7.3433C8.6298 7.3433 8.18208 6.89558 8.18208 6.3433C8.18208 5.79101 8.6298 5.3433 9.18208 5.3433L17.6674 5.3433C18.2196 5.3433 18.6674 5.79101 18.6674 6.3433V14.8286C18.6674 15.3809 18.2196 15.8286 17.6674 15.8286Z"
                          fill="none" />
                </svg>
            </a>
        </div>

        <div class="presentation__video presentation__video-desktop video">
            <div class="presentation__video-mask"></div>
            <video class="presentation__video-video"
                   data-src="<?= $data['video'] ?>"
                   src="<?= $data['video'] ?>"></video>
            <button class="presentation__video-button button-secondary">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                    <path d="M16.5708 12.8575C17.2182 12.4691 17.2182 11.5309 16.5708 11.1425L9.5145 6.9087C8.84797 6.50878 8 6.9889 8 7.76619L8 16.2338C8 17.0111 8.84797 17.4912 9.51449 17.0913L16.5708 12.8575Z"
                          fill="#ffffff" />
                </svg>
            </button>
            </svg>
        </div>
    </div>
</section>
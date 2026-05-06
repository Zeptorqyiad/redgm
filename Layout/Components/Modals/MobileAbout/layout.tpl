<?php
/** @var array $data */

?>

<div class="modal-menu mobile-menu" data-modal="mobile-about">
    <div class="modal-menu__wrap" data-modal-content="mobile-about">
        <div class="modal-menu__top">
            <?php
            App\Layout\Components\Common\UI\LogoMobile\Layout::draw(); ?>
            <button class="header__burger-close" data-close="menu">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                    <path fill-rule="evenodd"
                          clip-rule="evenodd"
                          d="M5.29289 5.29289C5.68342 4.90237 6.31658 4.90237 6.70711 5.29289L12 10.5858L17.2929 5.29289C17.6834 4.90237 18.3166 4.90237 18.7071 5.29289C19.0976 5.68342 19.0976 6.31658 18.7071 6.70711L13.4142 12L18.7071 17.2929C19.0976 17.6834 19.0976 18.3166 18.7071 18.7071C18.3166 19.0976 17.6834 19.0976 17.2929 18.7071L12 13.4142L6.70711 18.7071C6.31658 19.0976 5.68342 19.0976 5.29289 18.7071C4.90237 18.3166 4.90237 17.6834 5.29289 17.2929L10.5858 12L5.29289 6.70711C4.90237 6.31658 4.90237 5.68342 5.29289 5.29289Z"
                          fill="white" />
                </svg>
            </button>
        </div>

        <div class="modal-menu__content">

            <h2 class="modal-menu__title">КОМПАНИЯ</h2>
            <button class="modal-menu__back" data-close="mobile-about">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 16 16" fill="none">
                    <path fill-rule="evenodd"
                          clip-rule="evenodd"
                          d="M9.70711 4.29289C10.0976 4.68342 10.0976 5.31658 9.70711 5.70711L7.41421 8L9.70711 10.2929C10.0976 10.6834 10.0976 11.3166 9.70711 11.7071C9.31658 12.0976 8.68342 12.0976 8.29289 11.7071L5.29289 8.70711C4.90237 8.31658 4.90237 7.68342 5.29289 7.29289L8.29289 4.29289C8.68342 3.90237 9.31658 3.90237 9.70711 4.29289Z"
                          fill="none" />
                </svg>
                НАЗАД
            </button>
            <ul class="modal-menu__nav">
                <li class="modal-menu__nav-item">
                    <a href="/about/" class="modal-menu__nav-link">О КОМПАНИИ</a>
                </li>
                <li class="modal-menu__nav-item">
                    <a href="/delivery/" class="modal-menu__nav-link">О поставке</a>
                </li>
                <li class="modal-menu__nav-item">
                    <a href="/quality/" class="modal-menu__nav-link">Контроль качества</a>
                </li>
<!--                <li class="modal-menu__nav-item">-->
<!--                    <a href="##" class="modal-menu__nav-link">Видео о производстве</a>-->
<!--                </li>-->
            </ul>

        </div>
        <?php
        App\Layout\Components\Common\MobileContacts\Layout::draw([
            'class_name' => 'modal-menu__contacts'
        ]); ?>

    </div>
</div>
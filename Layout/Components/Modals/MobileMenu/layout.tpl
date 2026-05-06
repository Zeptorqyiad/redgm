<?php
/** @var array $data */

?>

<div class="modal-menu mobile-menu" data-modal="menu">
    <div class="modal-menu__wrap" data-modal-content="menu">
        <div class="modal-menu__top">

            <?php
            App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
            App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
                'close' => 'menu',
                'class_name' => 'modal-menu__close'
            ]);
            ?>
        </div>

        <div class="modal-menu__content">

            <h2 class="modal-menu__title">МЕНЮ</h2>
            <nav>
                <ul class="modal-menu__nav">
                    <?php
                    if ($data["main"]): ?>
                        <li class="modal-menu__nav-item">
                            <a href="/" class="modal-menu__nav-link">Главная</a>
                        </li>
                    <?php
                    endif; ?>
                    <a href="/catalog/" class="header__nav-item production">
                        <?= renderIcon('unique-dots') ?>
                        <div class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text active">Каталог опт</span>
                                <span class="header__nav-text-h">Каталог опт</span>
                            </div>
                        </div>
                    </a>
                    <li class="modal-menu__nav-item">
                        <a href="/promotions/" class="modal-menu__nav-link">Акции</a>
                    </li>
                    <li class="modal-menu__nav-item">
                        <a href="/media/" class="modal-menu__nav-link">Медиацентр</a>
                    </li>
                    <li class="modal-menu__nav-item">
                        <button data-open="mobile-about">
                            Компания
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="16"
                                 height="16"
                                 viewBox="0 0 16 16"
                                 fill="none">
                                <path fill-rule="evenodd"
                                      clip-rule="evenodd"
                                      d="M6.29289 11.7071C5.90237 11.3166 5.90237 10.6834 6.29289 10.2929L8.58579 8L6.29289 5.70711C5.90237 5.31658 5.90237 4.68342 6.29289 4.29289C6.68342 3.90237 7.31658 3.90237 7.70711 4.29289L10.7071 7.29289C11.0976 7.68342 11.0976 8.31658 10.7071 8.70711L7.70711 11.7071C7.31658 12.0976 6.68342 12.0976 6.29289 11.7071Z"
                                      fill="#454443" />
                            </svg>
                        </button>
                    </li>
                    <li class="modal-menu__nav-item">
                        <a href="/showroom/" class="modal-menu__nav-link">Шоурум</a>
                    </li>
                    <li class="modal-menu__nav-item">
                        <a href="/contacts/" class="modal-menu__nav-link">Контакты</a>
                    </li>
                </ul>
            </nav>

        </div>
        <?php
        App\Layout\Components\Common\MobileContacts\Layout::draw([
            'class_name' => 'modal-menu__contacts'
        ]); ?>

    </div>
</div>
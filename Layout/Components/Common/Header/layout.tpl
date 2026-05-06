<?php
/** @var array $data */

$tg = Simflex\Core\Core::siteParam('tg');
$inst = Simflex\Core\Core::siteParam('inst');
$whatsApp = Simflex\Core\Core::siteParam('whats_app');
$email = Simflex\Core\Core::siteParam('email');
$phone = Simflex\Core\Core::siteParam('phone');
$phoneMsc = Simflex\Core\Core::siteParam('phone_msc');
$phoneSpb = Simflex\Core\Core::siteParam('phone_spb');
$phoneShowroom = Simflex\Core\Core::siteParam('phone_showroom');
$onlineStore = Simflex\Core\Core::siteParam('online_store');
$online = Simflex\Core\Core::siteParam('online');

$ps = App\Extensions\Promotion\Model\PromoSettings::findOne([]);

?>

<header class="header">
    <div class="header__container">
        <div class="header__logo">
            <?php
                App\Layout\Components\Common\UI\Logo\Layout::draw();
            ?>
            <?php
                $user = \Simflex\Core\Container::getUser();

                if (!$user) {
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'header__log tablet',
                        icon: 'user',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                        attributes: [
                            'onclick' => 'modalManager.open("modal-login");',
                        ]
                    );
                } else {
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'header__log online-dot tablet',
                        icon: 'user',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                        attributes: [
                            'onclick' => 'modalManager.open("modal-logout");',
                        ]
                    );
                }

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'header__search tablet',
                    icon: 'search',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    attributes: [
                        'onclick' => 'modalManager.open("search-modal");',
                        'aria-label' => 'Поиск',
                    ]
                );
            ?>
        </div>

        <div class="header__wrap">
            <nav class="header__nav">
                <ul class="header__nav-list">
                    <a href="/catalog/" class="header__nav-item production">
                            <?= renderIcon('unique-dots') ?>
                        <div class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text active">Каталог опт</span>
                                <span class="header__nav-text-h">Каталог опт</span>
                            </div>
                        </div>
                    </a>
                    <?php
                        if (!$user) {
                            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                className: 'header__log',
                                icon: 'user',
                                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                                attributes: [
                                    'onclick' => 'modalManager.open("modal-login");',
                                ]
                            );
                        } else {
                            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                className: 'header__log online-dot',
                                icon: 'user',
                                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                                attributes: [
                                    'onclick' => 'modalManager.open("modal-logout");',
                                ]
                            );
                        }

                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'header__search',
                            icon: 'search',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                            attributes: [
                                'onclick' => 'modalManager.open("search-modal");',
                                'aria-label' => 'Поиск',
                            ]
                        );
                    ?>
                    <?php if ($ps->toggle): ?>
                    <li class="header__nav-item">
                        <a href="/promotions/" class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Акции</span>
                                <span class="header__nav-text-h">Акции</span>
                            </div>
                        </a>
                    </li>
                    <?php  endif; ?>
                    <li class="header__nav-item">
                        <a href="/media/" class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Медиацентр</span>
                                <span class="header__nav-text-h">Медиацентр</span>
                            </div>
                        </a>
                    </li>
                    <li class="header__nav-item">
                        <div class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Компания</span>
                                <span class="header__nav-text-h">Компания</span>
                            </div>
                        </div>
                        <svg class="header__nav-arrow"
                             xmlns="http://www.w3.org/2000/svg"
                             viewBox="0 0 16 16"
                             fill="none">
                            <path fill-rule="evenodd"
                                  clip-rule="evenodd"
                                  d="M4.29289 6.29289C4.68342 5.90237 5.31658 5.90237 5.70711 6.29289L8 8.58579L10.2929 6.29289C10.6834 5.90237 11.3166 5.90237 11.7071 6.29289C12.0976 6.68342 12.0976 7.31658 11.7071 7.70711L8.70711 10.7071C8.31658 11.0976 7.68342 11.0976 7.29289 10.7071L4.29289 7.70711C3.90237 7.31658 3.90237 6.68342 4.29289 6.29289Z"
                                  fill="none" />
                        </svg>
                        <div class="header__dropdown">
                            <ul class="header__dropdown-list">
                                <li class="header__dropdown-item"><a href="/about/">О компании</a></li>
                                <li class="header__dropdown-item"><a href="/delivery/">О поставке</a></li>
                                <li class="header__dropdown-item"><a href="/quality/">Контроль качества</a></li>
<!--                            <li class="header__dropdown-item"><a href="##">Видео о производстве</a></li>-->
                                <li class="header__dropdown-item"><a href="/vacancy/">Вакансии</a></li>
                            </ul>
                        </div>
                    </li>
                    <li class="header__nav-item">
                        <a href="/showroom/" class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Шоурум</span>
                                <span class="header__nav-text-h">Шоурум</span>
                            </div>
                        </a>
                    </li>
                    <li class="header__nav-item">
                        <a href="/contacts/" class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Контакты</span>
                                <span class="header__nav-text-h">Контакты</span>
                            </div>
                        </a>
                    </li>
                </ul>
            </nav>

            <div class="header__contacts">
                <ul class="header__links">
                    <li>
                        <?php if ($email): ?>
                            <a href="mailto:{email}" class="header__link">{email}</a>
                        <?php endif; ?>
                    </li>
                    <li class="header__tel">
                        <?php if ($phone): ?>
                            <a href="tel:{phone}" class="header__link header__link-tel">{phone}</a>
                        <?php endif; ?>
                    </li>
                </ul>

                <?php
                    App\Layout\Components\Common\UI\Socials\Layout::draw([
                        'class_name' => 'header__socials',
                        'style' => 'light',
                    ]);
                ?>

                <button class="button-light header__callback header__callback-hd" data-open="callback" type="button">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                        <path d="M14.0497 6C15.0264 6.19057 15.924 6.66826 16.6277 7.37194C17.3314 8.07561 17.8091 8.97326 17.9997 9.95M14.0497 2C16.0789 2.22544 17.9713 3.13417 19.4159 4.57701C20.8606 6.01984 21.7717 7.91101 21.9997 9.94M10.2266 13.8631C9.02506 12.6615 8.07627 11.3028 7.38028 9.85323C7.32041 9.72854 7.29048 9.66619 7.26748 9.5873C7.18576 9.30695 7.24446 8.96269 7.41447 8.72526C7.46231 8.65845 7.51947 8.60129 7.63378 8.48698C7.98338 8.13737 8.15819 7.96257 8.27247 7.78679C8.70347 7.1239 8.70347 6.26932 8.27247 5.60643C8.15819 5.43065 7.98338 5.25585 7.63378 4.90624L7.43891 4.71137C6.90747 4.17993 6.64174 3.91421 6.35636 3.76987C5.7888 3.4828 5.11854 3.4828 4.55098 3.76987C4.2656 3.91421 3.99987 4.17993 3.46843 4.71137L3.3108 4.86901C2.78117 5.39863 2.51636 5.66344 2.31411 6.02348C2.08969 6.42298 1.92833 7.04347 1.9297 7.5017C1.93092 7.91464 2.01103 8.19687 2.17124 8.76131C3.03221 11.7947 4.65668 14.6571 7.04466 17.045C9.43264 19.433 12.295 21.0575 15.3284 21.9185C15.8928 22.0787 16.1751 22.1588 16.588 22.16C17.0462 22.1614 17.6667 22 18.0662 21.7756C18.4263 21.5733 18.6911 21.3085 19.2207 20.7789L19.3783 20.6213C19.9098 20.0898 20.1755 19.8241 20.3198 19.5387C20.6069 18.9712 20.6069 18.3009 20.3198 17.7333C20.1755 17.448 19.9098 17.1822 19.3783 16.6508L19.1835 16.4559C18.8339 16.1063 18.6591 15.9315 18.4833 15.8172C17.8204 15.3862 16.9658 15.3862 16.3029 15.8172C16.1271 15.9315 15.9523 16.1063 15.6027 16.4559C15.4884 16.5702 15.4313 16.6274 15.3644 16.6752C15.127 16.8453 14.7828 16.904 14.5024 16.8222C14.4235 16.7992 14.3612 16.7693 14.2365 16.7094C12.7869 16.0134 11.4282 15.0646 10.2266 13.8631Z"
                              stroke="#262625"
                              stroke-width="2"
                              stroke-linecap="round"
                              stroke-linejoin="round" />
                    </svg>
                </button>

                <?php
                    App\Layout\Components\Common\UI\Button\Layout::draw([
                        'class_name' => 'header__pricelist connection',
                        'style' => 'light',
                        'text' => 'Получить прайс-лист',
                        'modal' => 'callback',
                        'type' => 'button',
                        'budget' => $data['budget'],
                    ]);
                ?>
            </div>
        </div>

        <button class="header__burger-open" data-open="menu">
            Меню
            <?= renderIcon('menu-2-line') ?>
        </button>
    </div>

    <div class="header__wrap tablet">
        <nav class="header__nav">
            <ul class="header__nav-list">
                <?php if ($ps->toggle): ?>
                    <li class="header__nav-item">
                        <a href="/promotions/" class="header__nav-wrap">
                            <div class="header__nav-headings">
                                <span class="header__nav-text">Акции</span>
                                <span class="header__nav-text-h">Акции</span>
                            </div>
                        </a>
                    </li>
                <?php  endif; ?>
                <li class="header__nav-item">
                    <a href="/media/" class="header__nav-wrap">
                        <div class="header__nav-headings">
                            <span class="header__nav-text">Медиацентр</span>
                            <span class="header__nav-text-h">Медиацентр</span>
                        </div>
                    </a>
                </li>
                <li class="header__nav-item">
                    <div class="header__nav-wrap">
                        <div class="header__nav-headings">
                            <span class="header__nav-text">Компания</span>
                            <span class="header__nav-text-h">Компания</span>
                        </div>
                    </div>
                    <svg class="header__nav-arrow"
                         xmlns="http://www.w3.org/2000/svg"
                         viewBox="0 0 16 16"
                         fill="none">
                        <path fill-rule="evenodd"
                              clip-rule="evenodd"
                              d="M4.29289 6.29289C4.68342 5.90237 5.31658 5.90237 5.70711 6.29289L8 8.58579L10.2929 6.29289C10.6834 5.90237 11.3166 5.90237 11.7071 6.29289C12.0976 6.68342 12.0976 7.31658 11.7071 7.70711L8.70711 10.7071C8.31658 11.0976 7.68342 11.0976 7.29289 10.7071L4.29289 7.70711C3.90237 7.31658 3.90237 6.68342 4.29289 6.29289Z"
                              fill="none" />
                    </svg>
                    <div class="header__dropdown">
                        <ul class="header__dropdown-list">
                            <li class="header__dropdown-item"><a href="/about/">О компании</a></li>
                            <li class="header__dropdown-item"><a href="/delivery/">О поставке</a></li>
                            <li class="header__dropdown-item"><a href="/quality/">Контроль качества</a></li>
                        </ul>
                    </div>
                </li>
                <li class="header__nav-item">
                    <a href="/showroom/" class="header__nav-wrap">
                        <div class="header__nav-headings">
                            <span class="header__nav-text">Шоурум</span>
                            <span class="header__nav-text-h">Шоурум</span>
                        </div>
                    </a>
                </li>
                <li class="header__nav-item">
                    <a href="/contacts/" class="header__nav-wrap">
                        <div class="header__nav-headings">
                            <span class="header__nav-text">Контакты</span>
                            <span class="header__nav-text-h">Контакты</span>
                        </div>
                    </a>
                </li>
            </ul>
        </nav>
    </div>
</header>

<!--      Modals      -->
<?php

App\Layout\Components\Modals\FilterModal\Layout::draw();
App\Layout\Components\Modals\ModalBot\Layout::draw();
App\Layout\Components\Modals\ModalToVacancy\Layout::draw();
App\Layout\Components\Modals\ModalFilterCategory\Layout::draw();
App\Layout\Components\Modals\SearchModal\Layout::draw();
App\Layout\Components\Modals\ModalLogin\Layout::draw();
App\Layout\Components\Modals\ModalRegister\Layout::draw();
App\Layout\Components\Modals\ModalSms\Layout::draw();
App\Layout\Components\Modals\ModalLoginHello\Layout::draw();
App\Layout\Components\Modals\ModalLogout\Layout::draw();
App\Layout\Components\Modals\ModalExist\Layout::draw();
App\Layout\Components\Modals\ModalProdCallback\Layout::draw();
//App\Layout\Components\Modals\ModalWelcome\Layout::draw();
?>

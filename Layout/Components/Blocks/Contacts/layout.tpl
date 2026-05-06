<?php

/** @var array $data */
$tg_cpc_2 = Simflex\Core\Core::siteParam('tg_cpc_2');
$wt = Simflex\Core\Core::siteParam('whats_app');
$inst = Simflex\Core\Core::siteParam('inst');
$email = Simflex\Core\Core::siteParam('email');
$phone = Simflex\Core\Core::siteParam('phone');
$online = Simflex\Core\Core::siteParam('online');
$onlineName = Simflex\Core\Core::siteParam('online_name');

?>

<section class="contacts">
    <div class="contacts__container wrapper">
        <div class="contacts__top">

            <ul class="contacts__list list">
                <?php
                if ($email): ?>
                    <li class="contacts__item">
                        <h3 class="contacts__item-title">Почта:</h3>
                        <a href="mail.to:{email}" target="_blank" class="contacts__item-link">{email}</a>
                    </li>
                <?php
                endif; ?>
                <li class="contacts__item">
                    <h3 class="contacts__item-title">Номер телефона</h3>
                    <a href="tel:{phone}" class="contacts__item-link">{phone}</a>
                </li>
                <li class="contacts__item">
                    <h3 class="contacts__item-title">Интернет-магазин</h3>
                    <a href="{online}" target="_blank" class="contacts__item-link">{online_name}</a>
                </li>
                <li class="contacts__item">
                    <h3 class="contacts__item-title">Соц. сети и мессенджеры</h3>
                    <?php
                    App\Layout\Components\Common\UI\Socials\Layout::draw([
                        'style' => 'white',
                        'ig' => true
                    ]); ?>
                </li>
            </ul>
            <div class="contacts__form-wrap">
                <form class="contacts__form form" method="POST" action="/form/">
                    <input autocomplete="off" name="last_name" type="hidden" value="" />
                    <h2 class="contacts__subtitle"><?= $data["contactsSubtitle"] ?></h2>
                    <p class="contacts__text">
                        <?= $data["contactsDescr"] ?>
                    </p>
                    <a class="modal-callback__btn button-primary" href="tel:{phone}">
                        <div class="modal-callback__btn-ico">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M14.0497 6C15.0264 6.19057 15.924 6.66826 16.6277 7.37194C17.3314 8.07561 17.8091 8.97326 17.9997 9.95M14.0497 2C16.0789 2.22544 17.9713 3.13417 19.4159 4.57701C20.8606 6.01984 21.7717 7.91101 21.9997 9.94M10.2266 13.8631C9.02506 12.6615 8.07627 11.3028 7.38028 9.85323C7.32041 9.72854 7.29048 9.66619 7.26748 9.5873C7.18576 9.30695 7.24446 8.96269 7.41447 8.72526C7.46231 8.65845 7.51947 8.60129 7.63378 8.48698C7.98338 8.13737 8.15819 7.96257 8.27247 7.78679C8.70347 7.1239 8.70347 6.26932 8.27247 5.60643C8.15819 5.43065 7.98338 5.25585 7.63378 4.90624L7.43891 4.71137C6.90747 4.17993 6.64174 3.91421 6.35636 3.76987C5.7888 3.4828 5.11854 3.4828 4.55098 3.76987C4.2656 3.91421 3.99987 4.17993 3.46843 4.71137L3.3108 4.86901C2.78117 5.39863 2.51636 5.66344 2.31411 6.02348C2.08969 6.42298 1.92833 7.04347 1.9297 7.5017C1.93092 7.91464 2.01103 8.19687 2.17124 8.76131C3.03221 11.7947 4.65668 14.6571 7.04466 17.045C9.43264 19.433 12.295 21.0575 15.3284 21.9185C15.8928 22.0787 16.1751 22.1588 16.588 22.16C17.0462 22.1614 17.6667 22 18.0662 21.7756C18.4263 21.5733 18.6911 21.3085 19.2207 20.7789L19.3783 20.6213C19.9098 20.0898 20.1755 19.8241 20.3198 19.5387C20.6069 18.9712 20.6069 18.3009 20.3198 17.7333C20.1755 17.448 19.9098 17.1822 19.3783 16.6508L19.1835 16.4559C18.8339 16.1063 18.6591 15.9315 18.4833 15.8172C17.8204 15.3862 16.9658 15.3862 16.3029 15.8172C16.1271 15.9315 15.9523 16.1063 15.6027 16.4559C15.4884 16.5702 15.4313 16.6274 15.3644 16.6752C15.127 16.8453 14.7828 16.904 14.5024 16.8222C14.4235 16.7992 14.3612 16.7693 14.2365 16.7094C12.7869 16.0134 11.4282 15.0646 10.2266 13.8631Z"
                                      stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                        </div>
                        <span class="modal-callback__btn-text">Позвонить: {phone}</span>
                    </a>
                    <a class="modal-callback__btn button-secondary" onclick="window.open(this.getAttribute('data-href'))" data-href="{tg_cpc_2}">
                        <div class="modal-callback__btn-ico">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M21 4.60223L17.9946 20.2923C17.9946 20.2923 17.5741 21.3801 16.4189 20.8584L9.48458 15.3526L9.45242 15.3364C10.3891 14.4654 17.6524 7.70266 17.9698 7.39612C18.4613 6.92136 18.1562 6.63873 17.5856 6.99736L6.85679 14.053L2.71764 12.6108C2.71764 12.6108 2.06626 12.3708 2.00359 11.8491C1.9401 11.3265 2.73908 11.0439 2.73908 11.0439L19.6131 4.18895C19.6131 4.18895 21 3.55793 21 4.60223Z"
                                      fill="#27A6E5"/>
                            </svg>
                        </div>
                        <span class="modal-callback__btn-text">Получить прайс-лист в один клик</span>
                    </a>
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-callback__btn--wt w-full',
                            text: 'Написать в WhatsApp',
                            link: $wt,
                            icon: 'social-mono-wt',
                            style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                            attributes: [
                                    'target' => '_blank',
                            ]
                    );
                    ?>
                    <form class="contacts__form form" method="POST" action="/form/">
                        <input autocomplete="off" name="last_name" type="hidden" value="" />
                        <div class="<?= $data['class_name'] ?> form-fields">
                            <?php
                            App\Layout\Components\Common\UI\FormFields\Layout::draw([
                                'id' => 'name',
                                'name' => 'name',
                                'placeholder' => 'Введите имя',
                                'type' => 'text',
                                'label' => 'Ваше имя',
                                'class' => 'form-fields__input--name'
                            ]);
                            ?>

                            <?php
                            App\Layout\Components\Common\UI\FormFields\Layout::draw([
                                'id' => 'email',
                                'name' => 'email',
                                'placeholder' => 'mail@example.ru',
                                'type' => 'email',
                                'label' => 'Email',
                                'class' => 'form-fields__input--email'
                            ]); ?>

                            <?php
                            App\Layout\Components\Common\UI\FormFields\Layout::draw([
                                'id' => 'phone',
                                'name' => 'phone',
                                'placeholder' => '+7 (000) 000-00-00',
                                'type' => 'tel',
                                'label' => 'Телефон',
                                'class' => 'form-fields__input--phone'
                            ]);
                            ?>

                            <?php
                            App\Layout\Components\Common\UI\FormFields\Layout::draw([
                                'id' => 'city',
                                'name' => 'city',
                                'placeholder' => 'Укажите ваш город',
                                'type' => 'text',
                                'label' => 'Ваш город',
                            ]);
                            ?>

                        </div>

                        <?php
                            App\Layout\Components\Common\FormBudget\Layout::draw();
                        ?>

                        <div class="contacts__bottom">
                            <?php
                            App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                                'class_name' => 'contacts__checkbox',
                                'text' => 'Я соглашаюсь с',
                                'link' => 'политикой обработки персональных данных',
                                'path' => '/policy/',
                                'checked' => true,
                                'required' => true
                            ]); ?>

                            <button class="contacts__submit submit button-primary" type="submit">Отправить заявку</button>

                        </div>
                    </form>
            </div>
        </div>
        <ul class="contacts__cards">
            <?php
            foreach ($data['cards'] as $card) {
                App\Layout\Components\Common\ContactCard\Layout::draw([
                    'photo' => '/uf/images/source/' . $card->photo,
                    'title' => $card->title,
                    'phone' => $card->phone,
                    'address' => $card->address,
                    'cardId' => $card->card_id,
                ]);
            }
            ?>
        </ul>
    </div>
</section>

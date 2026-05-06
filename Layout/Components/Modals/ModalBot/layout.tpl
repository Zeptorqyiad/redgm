<?php
/** @var array $data */
/** @var string $cn */

$class_name = 'xs';
$tg_cpc_3 = Simflex\Core\Core::siteParam('tg_cpc_3');

$current_url = $_SERVER['REQUEST_URI'];
$show_modal = strpos($current_url, '/vacancy/') === false;

?>

<?php if ($show_modal): ?>
<div id="popupBot" class="modal-bot over-cookies">
    <div class="modal-bot__content">
        <div class="modal-bot__content--top">
            <p class="modal-bot__title">
                Персональная
                    <span>дополнительная скидка</span>
                    — только в нашем
                <i>Telegram-боте!</i>
            </p>
            <a id="bot-popup-close" class="modal-bot-close">
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                    <path fill-rule="evenodd" clip-rule="evenodd" d="M5.29289 5.29289C5.68342 4.90237 6.31658 4.90237 6.70711 5.29289L12 10.5858L17.2929 5.29289C17.6834 4.90237 18.3166 4.90237 18.7071 5.29289C19.0976 5.68342 19.0976 6.31658 18.7071 6.70711L13.4142 12L18.7071 17.2929C19.0976 17.6834 19.0976 18.3166 18.7071 18.7071C18.3166 19.0976 17.6834 19.0976 17.2929 18.7071L12 13.4142L6.70711 18.7071C6.31658 19.0976 5.68342 19.0976 5.29289 18.7071C4.90237 18.3166 4.90237 17.6834 5.29289 17.2929L10.5858 12L5.29289 6.70711C4.90237 6.31658 4.90237 5.68342 5.29289 5.29289Z" fill="white"/>
                </svg>
            </a>
        </div>
        <?php
            App\Layout\Components\Common\UI\ButtonWelcome\Layout::draw([
                'color' => 'bot',
            ]);
        ?>
    </div>
    <div class="modal-bot__content_mob">
        <div class="swiper modal-bot__swiper">
            <div class="swiper-wrapper modal-bot__swiper-wrapper">
                <div class="swiper-slide modal-bot__slide">
                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-bot__slide--close',
                            icon: 'close',
                            attributes: [
                                'id' => 'bot-popup-close',
                            ]
                        );
                    ?>

                    <p class="modal-bot__slide--text">
                        Персональная
                        <span>дополнительная скидка —</span>
                         только в нашем
                        <i>Telegram-боте!</i>
                    </p>

                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-bot__slide--btn',
                            text: 'Получить скидку',
                            link: '{tg_cpc_3}',
                            icon: 'social-mono-tg',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                            attributes: [
                                'target' => '_black',
                            ]
                        );
                    ?>
                </div>
                <div class="swiper-slide modal-bot__slide">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-bot__slide--close',
                        icon: 'close',
                        attributes: [
                            'id' => 'bot-popup-close',
                        ]
                    );
                    ?>

                    <p class="modal-bot__slide--text">
                        Постройте карьеру
                        <span>в успешной и амбициозной команде!</span>
                    </p>

                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-bot__slide--btn',
                        text: 'К вакансиям',
                        link: '/vacancy/',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Primary,
                    );
                    ?>
                </div>
            </div>
            <div class="swiper-pagination modal-bot__pagination"></div>
        </div>
    </div>
</div>
<?php endif; ?>
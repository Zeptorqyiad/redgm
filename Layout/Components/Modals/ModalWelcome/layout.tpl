<?php
/** @var array $data */

?>

<div id="modal-welcome" class="modal-welcome">
    <div class="modal-welcome__body">
        <a id="modal-close-btn" class="modal-welcome-close" onclick="tracker.track('discard_modal');">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                <path fill-rule="evenodd" clip-rule="evenodd" d="M5.29289 5.29289C5.68342 4.90237 6.31658 4.90237 6.70711 5.29289L12 10.5858L17.2929 5.29289C17.6834 4.90237 18.3166 4.90237 18.7071 5.29289C19.0976 5.68342 19.0976 6.31658 18.7071 6.70711L13.4142 12L18.7071 17.2929C19.0976 17.6834 19.0976 18.3166 18.7071 18.7071C18.3166 19.0976 17.6834 19.0976 17.2929 18.7071L12 13.4142L6.70711 18.7071C6.31658 19.0976 5.68342 19.0976 5.29289 18.7071C4.90237 18.3166 4.90237 17.6834 5.29289 17.2929L10.5858 12L5.29289 6.70711C4.90237 6.31658 4.90237 5.68342 5.29289 5.29289Z" fill="white"/>
            </svg>
        </a>
        <div class="modal-welcome__content">
            <div class="modal-welcome__wrapper">
                <h3 class="modal-welcome-title">
                    Добро пожаловать на <span>ОПТОВЫЙ сайт</span> компании «Красный жемчуг»
                </h3>
                <p class="modal-welcome-subtitle">
                    На этом сайте вы можете заказать оптовую поставку красной икры и морепродуктов.
                    Быстрая доставка, гибкие условия, индивидуальный подход.
                </p>
            </div>
            <ul class="modal-welcome__columns">
                <?php
                    App\Layout\Components\Blocks\WelcomeItem\Layout::draw([
                        'color' => 'light',
                        'text' => 'opt'
                    ])
                ?>
                <?php
                App\Layout\Components\Blocks\WelcomeItem\Layout::draw([
                        'color' => 'dark',
                        'text' => 'shop'
                    ])
                ?>
            </ul>
        </div>
    </div>
</div>


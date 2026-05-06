<?php
/** @var array $data */

?>

<section class="raffle">
    <div class="raffle__container">
        <div class="raffle__content">
            <div class="raffle__content_head">
                <h3 class="raffle__content_head--title">
                    Розыгрыш призов на день рождения
                </h3>
                <h3 class="raffle__content_head--accent">
                    «Красного жемчуга»
                </h3>
            </div>
            <p class="raffle__content--desc">
                Вы уже сделали заказ на сумму 250 000 ₽? Участвуйте в розыгрыше призов и получите шанс выиграть айфон от «Красного жемчуга»!
                <br />
                <strong>Важно! При регистрации указывайте свой номер WhatsApp!</strong>
            </p>
            <div class="raffle__content--buttons">
                <div class="raffle__content--time">
                    Период проведения: с 12 по 21 ноября
                </div>
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        text: 'Заполнить анкету',
                        link: '#raffle-form',
                        icon: 'chevron-down',
                        style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                        size: App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                    );
                ?>
            </div>
        </div>
    </div>
</section>
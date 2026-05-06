<?php
/** @var array $data */

$tg = Simflex\Core\Core::siteParam('tg');
$user = \Simflex\Core\Container::getUser();

?>

<section class="reorder tablet-prod">
    <div class="reorder__container wrapper">
        <?php if ($data['price'] && $user): ?>
            <div class="reorder__price">
                <h3 class="reorder__price--final">
                    <?= (int)$data['price'] . ' ₽' ?>
                </h3>
                <?php if ((int)$data['price-through'] != 0): ?>
                    <span class="reorder__price--through">
                        <?= (int)$data['price-through'] . ' ₽' ?>
                    </span>
                <?php endif; ?>
            </div>
        <?php endif; ?>

        <div class="reorder__links">
            <?php
                if (!$user) {
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        text: 'Узнать цену',
                        attributes: [
                            'onclick' => 'modalManager.open("modal-register")',
                        ]
                    );
                } else {
                    App\Layout\Components\Common\UI\Button\Layout::draw([
                        'text' => 'Оставить заявку',
                        'style' => 'primary',
                        'modal' => 'callback',
                        'type' => 'button',
                    ]);
                }

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    text: 'Купить в один клик',
                    link: '{tg}',
                    icon: 'social-mono-tg',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                );
            ?>
        </div>
    </div>
</section>
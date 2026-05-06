<?php
/** @var array $data */

$tg = Simflex\Core\Core::siteParam('tg');
$bull = json_decode($data['bull'], true)['v'];
$user = \Simflex\Core\Container::getUser();

?>

<?php if ($data['image']): ?>
<section class="reorder">
    <div class="reorder__container wrapper">
        <?php if ($data['title']): ?>
            <h2 class="reorder__title title">
                <?= $data['title'] ?>
            </h2>
        <?php endif; ?>
        <div class="reorder__content">
            <div class="reorder__content--ls">
                <img src="/uf/images/source/<?= $data['image'] ?>" alt="">
            </div>

            <div class="reorder__content--rs">
                <div class="reorder__head">
                    <?php if ($data['title-r']): ?>
                        <h4 class="reorder__head--name">
                            <?= $data['title-r'] ?>
                        </h4>
                    <?php endif; ?>
                    <?php if ($data['description']): ?>
                        <div class="reorder__head--description">
                            <?= $data['description'] ?>
                        </div>
                    <?php endif; ?>
                </div>
                <?php if ($bull): ?>
                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light',
                        ]);
                    ?>
                    <div class="reorder__info">
                        <?php foreach ($bull as $b): ?>
                            <div class="product-banner__bull">
                                <div class="product-banner__bull--key">
                                    <?php if ($b['img']): ?>
                                        <img src="<?= $b['img'] ?>" alt="">
                                    <?php endif; ?>
                                    <span>
                                        <?= $b['key'] ?>
                                    </span>
                                </div>
                                <div class="product-banner__bull--value">
                                    <?= $b['value'] ?>
                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light',
                        ]);
                    ?>
                <?php endif; ?>
                <div class="product-banner__value">
                    <?php if ($data['weights']): ?>
                        <div class="product-banner__weight">
                            <div class="product-banner__weight--title">Вес</div>
                            <div class="product-banner__weight--btns">
                                <?php foreach ($data['weights'] as $i): ?>
                                    <?php
                                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                        className: 'product-banner__weight--button',
                                        text: $i->name,
                                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                                        size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                    );
                                    ?>
                                <?php endforeach; ?>
                            </div>
                        </div>
                    <?php endif; ?>
                    <?php if ($data['packages']): ?>
                        <div class="product-banner__package">
                            <div class="product-banner__package--title">Упаковка</div>
                            <div class="product-banner__package--btns">
                                <?php foreach ($data['packages'] as $i): ?>
                                    <?php
                                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                        className: 'product-banner__packaging--button',
                                        text: $i->name,
                                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                                        size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                    );
                                    ?>
                                <?php endforeach; ?>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>
                <?php if ($data['price'] && $user): ?>
                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light',
                        ]);
                    ?>
                    <div class="reorder__price">
                        <h3 class="reorder__price--final">
                            <?= (int)$data['price'] . ' ₽' ?>
                        </h3>
                        <?php if ((int)$data['price-through'] != 0): ?>
                            <span class="reorder__price--through">
                                <?= $data['price-through'] . ' ₽' ?>
                            </span>
                        <?php endif; ?>
                    </div>
                <?php endif; ?>
                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light',
                        ]);
                    ?>
                <div class="reorder__links">
                    <?php
                    if (!$user) {
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            text: 'Узнать цену',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::OutlineRed,
                            attributes: [
                                'onclick' => 'modalManager.open("modal-register")',
                            ]
                        );
                    }

                    App\Layout\Components\Common\UI\Button\Layout::draw([
                        'text' => 'Оставить заявку',
                        'style' => 'primary',
                        'modal' => 'callback',
                        'type' => 'button',
                    ]);

                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        text: 'Связаться с менеджером',
                        link: '{tg}',
                        icon: 'social-mono-tg',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    );
                    ?>
                </div>
            </div>
        </div>
    </div>
</section>
<?php endif; ?>
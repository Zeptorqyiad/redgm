<?php
/** @var array $data */

$tg = Simflex\Core\Core::siteParam('tg');
$bull = json_decode($data['bull'], true)['v'];
$user = \Simflex\Core\Container::getUser();

?>

<section class="product-banner">
    <div class="product-banner__container wrapper">
        <div class="product-banner__wrapper">
            <h2 class="product-banner__title title">
                <?= $data['title'] ?>
            </h2>
            <div class="product-banner__buttons">
                <?php
                    if (!empty($data['f-button'])) {
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            text: 'О товаре',
                            link: '#about-prod',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                        );
                    }
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        text: 'Оплата и доставка',
                        link: '#payDel',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                    );
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        text: 'Вопросы',
                        link: '#faq',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                    );
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'post-heading__button-share share-button',
                        text: 'Поделиться',
                        icon: 'share',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                    );
                ?>
            </div>
        </div>
        <div class="product-banner__content">
            <?php if ($data['images'] || $data['video']): ?>
                <div class="product-banner__content--ls">
                    <?php
                        App\Layout\Components\Catalog\ProductBadges\Layout::draw([
                            'new' => $data['new'],
                            'promo' => $data['promo'],
                            'season' => $data['season'],
                            'gift' => $data['gift'],
                        ]);

                        App\Layout\Components\Unique\SliderSections\ProductFs\Layout::draw([
                            'video' => $data['video'],
                            'images' => $data['images'],
                        ]);
                    ?>
                </div>
            <?php endif; ?>

            <div class="product-banner__content--rs">
                <div class="product-banner__head">
                    <?php if ($data['description']): ?>
                        <h4 class="product-banner__head--name">
                            Описание:
                        </h4>
                        <div class="product-banner__head--description">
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
                    <div class="product-banner__info">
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
                    <div class="product-banner__price">
                        <h3 class="product-banner__price--final">
                            <?= (int)$data['price'] . ' ₽' ?>
                        </h3>
                        <?php if ((int)$data['price-through'] != 0): ?>
                            <span class="product-banner__price--through">
                                <?= (int)$data['price-through'] . ' ₽' ?>
                            </span>
                        <?php endif; ?>
                    </div>
                <?php endif; ?>
                <?php
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light',
                    ]);
                ?>
                <div class="product-banner__links">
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
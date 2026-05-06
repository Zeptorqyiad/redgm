<?php
/** @var array $data */

$user = \Simflex\Core\Container::getUser();

?>

<li class="product-card__item" draggable="false">
    <div class="product-card__item-images">
        <?php
        App\Layout\Components\Catalog\ProductBadges\Layout::draw([
            'new' => $data['new'],
            'promo' => $data['promo'],
            'season' => $data['season'],
        ]);
        ?>

        <?php if ($data['image']):
            App\Layout\Components\Unique\HoverImage\Layout::draw([
                'images' => $data['image'],
                'link' => $data['path'],
            ]);
            ?>
        <?php else: ?>
            <div class="product-card__video">
                <video
                       playsinline
                       muted
                       loop
                       autoplay
                       preload="metadata"
                       loading="lazy"
                >
                    <source src="/uf/files/<?= $data['video'] ?>"
                            type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
                    Ваш браузер не поддерживает видео.
                </video>
                <a class="hover-image__link" href="<?= $data['path'] ?>" aria-label="<?= $data['title'] ?>">
                    <div class="hover-image__sections"></div>
                </a>
            </div>
        <?php endif; ?>
    </div>
    <div class="product-card__item-info">
        <div class="product-card__item-text">
            <div class="product-card__item-text--title">
                <?= $data['title'] ?>
            </div>
            <div class="product-card__item-text--subtitle">
                <?= $data['subtitle'] ?>
            </div>
        </div>

        <div class="product-card__price">
            <?php if ($user && $data['price']): ?>
                <div class="product-card__price--value">
                    <?= (int)$data['price'] . ' ₽' ?>
                </div>
                <?php if ((int)$data['price_base'] != 0): ?>
                    <div class="product-card__price--value-thr">
                        <?= (int)$data['price_base'] . ' ₽' ?>
                    </div>
                <?php endif; ?>
            <?php endif; ?>
        </div>

        <?php
        App\Layout\Components\Common\Separator\Layout::draw([
            'className' => 'light margin-null'
        ]);
        ?>

        <div class="product-card__buttons">
            <?php
            if (!$user) {
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    text: 'Узнать цену',
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                    attributes: [
                        'onclick' => 'modalManager.open("modal-register")'
                    ],
                );
            } else {
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    text: 'Заказать',
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                    attributes: [
                        'onclick' => 'modalManager.open("modal-prodCallback")',
                    ]
                );
            }
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                text: 'Подробнее',
                link: $data['path'] ?? '',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
            );
            ?>
        </div>
    </div>
</li>
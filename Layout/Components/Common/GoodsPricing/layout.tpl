<?php
/** @var array $data */

?>

<section class="goods-pricing">
    <div class="goods-pricing__container promo__container wrapper">
        <h2 class="goods-pricing__title title">
            <?= $data['title'] ?>
        </h2>

        <div class="goods-pricing__content">
            <div class="goods-pricing__ls">
                <div class="goods-pricing__ls-text-block">
                    <h4 class="goods-pricing__ls-text-block--title">
                        <?= $data['ls-title'] ?>
                    </h4>
                    <div class="goods-pricing__ls-text-block--subtitle">
                        <?= $data['ls-subtitle'] ?>
                    </div>

                    <ul class="goods-pricing__ls-text-block-list">
                        <?php foreach ($data['ls-items'] as $i): ?>
                            <li class="goods-pricing__ls-text-block-list--item">
                                <?= $i['text'] ?>
                            </li>
                        <?php endforeach; ?>
                    </ul>

                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'goods-pricing__ls-text-block--btn',
                        text: 'Перейти в каталог',
                        link: '/catalog/',
                        icon: 'arrow-right',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                        iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                    ?>
                </div>

                <div class="goods-pricing__ls-image">
                    <img src="<?= '/uf/images/source/' . $data['ls-image'] ?>"
                         alt=""
                         draggable="false"
                    >
                </div>
            </div>

            <div class="goods-pricing__rs">
                <div class="goods-pricing__rs-text-block">
                    <h4 class="goods-pricing__rs-text-block--title">
                        <?= $data['rs-title'] ?>
                    </h4>
                    <div class="goods-pricing__rs-text-block--subtitle">
                        <?= $data['rs-subtitle'] ?>
                    </div>

                    <ul class="goods-pricing__rs-text-block-list">
                        <?php foreach ($data['rs-items'] as $i): ?>
                            <li class="goods-pricing__rs-text-block-list--item">
                                <?= $i['text'] ?>
                            </li>
                        <?php endforeach; ?>
                    </ul>

                    <?php
                    if (!empty($data['tg-link'])) {
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'goods-pricing__rs-text-block--btn',
                            text: 'Перейти в приложение',
                            link: $data['tg-link'],
                            icon: 'social-mono-tg',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                            attributes: [
                                'target' => '_black',
                            ]
                        );
                    }
                    ?>
                </div>

                <div class="goods-pricing__rs-image">
                    <img src="<?= '/uf/images/source/' . $data['rs-image'] ?>"
                         alt=""
                         draggable="false"
                    >
                </div>
            </div>
        </div>
    </div>
</section>
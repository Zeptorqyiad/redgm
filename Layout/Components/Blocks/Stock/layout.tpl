<?php

/** @var array $data */
$online = Simflex\Core\Core::siteParam('online');

?>

<section class="stock">
    <div class="stock__container wrapper">
        <h2 class="stock__title">
            <span class="stock__title-accent"><?= $data["stockTitleAccent"] ?></span>
            <span><?= $data["stockTitle"] ?></span>
        </h2>

        <div class="stock__content">
            <ul class="stock__list">
                <?php
                foreach ($data['stockCards'] as $card):
                    App\Layout\Components\Common\StockCard\Layout::draw([
                        'img' => $card['img'],
                        'text' => $card['text'],
                    ]);
                endforeach; ?>

                <li class="stock__info-mobile stock-card">
                    <p class="stock__info-text">
                        <?= $data["stockText"] ?>
                    </p>

                    <?php
                    App\Layout\Components\Common\UI\Link\Layout::draw([
                        'class_name' => 'stock__link',
                        'text' => 'Перейти в интернет-магазин',
                        'icon' => true,
                        'style' => 'secondary',
                        'path' => '{online}',
                        'target' => '_blank'
                    ]);
                    ?>
                </li>
            </ul>

            <div class="stock__wrap">
                <img src="<?= $data["stockImg"] ?>" class="stock__img">
                <div class="stock__info stock__info-desktop">
                    <p class="stock__info-text">
                        <?= $data["stockText"] ?>
                    </p>

                    <?php
                    App\Layout\Components\Common\UI\Link\Layout::draw([
                        'class_name' => 'stock__link',
                        'text' => 'Перейти в интернет-магазин',
                        'icon' => true,
                        'style' => 'secondary',
                        'path' => '{online}',
                        'target' => '_blank'
                    ]);
                    ?>
                </div>
            </div>

        </div>
    </div>
</section>

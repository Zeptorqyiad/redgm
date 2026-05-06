<?php
/** @var array $data */

?>

<section class="firstscreen-img <?= $data["class_name"] ?>">
    <div class="firstscreen-img__container wrapper">
        <div class="firstscreen-img__top">
            <div class="firstscreen-img__title-wrap">
                <h1 class="firstscreen-img__title  <?= $data["titleClass"] ?>">
            <span class="firstscreen-img__title-accent">
                <?= $data["firstscreenTitleAccent"] ?>
            </span>
                    <span>
                <?= $data["firstscreenTitle"] ?>
            </span>
                </h1>
                <span class="firstscreen-img__caption"><?= $data["firstscreenCaption"] ?></span>
            </div>

            <div class="firstscreen-img__info fs-info">
                <div id="lottie-animation-fs"></div>

                <div class="firstscreen-img__info-bottom">
                    <p class="firstscreen-img__descr">
                        <?= $data["firstscreenDescr"] ?>
                    </p>

                    <div class="firstscreen-img__links">
                        <?php
                        if ($data['button']):
                            App\Layout\Components\Common\UI\Button\Layout::draw([
                                'text' => 'Связаться',
                                'style' => 'primary',
                                'class_name' => 'firstscreen-img__pricelist connection',
                                'modal' => 'callback',
                            ]);
                        endif; ?>

                        <?php
                        if ($data['anchor']):
                            App\Layout\Components\Common\UI\Link\Layout::draw([
                                'class_name' => 'firstscreen-img__anchor',
                                'text' => 'Узнать больше',
                                'icon' => 'true',
                                'style' => 'light',
                                'path' => $data['anchorPath'],
                            ]);
                        endif; ?>

                        <?php
                        if ($data['link']):
                            App\Layout\Components\Common\UI\Link\Layout::draw([
                                'class_name' => 'firstscreen-img__external',
                                'text' => 'Интернет-магазин',
                                'style' => 'secondary',
                                'path' => '{online}',
                                'target' => '_blank'
                            ]);
                        endif; ?>
                    </div>
                </div>

            </div>
        </div>

        <?php
        if ($data['img']): ?>

            <div class="firstscreen-img__img fs-img">
                <?php
                if ($data['badges']): ?>
                    <div class="firstscreen-img__slider">
                        <div class="swiper-wrapper">
                            <?php
                            foreach ($data['badges'] as $badge) : ?>
                                <div class="swiper-slide">
                                    <?php
                                    App\Layout\Components\Common\Badge\Layout::draw([
                                        'img' => $badge['img'],
                                        'text' => $badge['text'],
                                    ]); ?>
                                </div>
                            <?php
                            endforeach; ?>
                        </div>
                    </div>
                <?php
                endif; ?>
                <img class="firstscreen-img__bg" src=" <?= $data["firstscreenImg"] ?>"
            </div>
        <?php
        endif; ?>

    </div>
</section>



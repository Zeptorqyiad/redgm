<?php
/** @var array $data */

?>

<div class="promo-box <?= $data['class'] ?>">
    <div class="swiper promo-swiper">
        <div class="swiper-wrapper promo-swiper-wrapper">
            <?php foreach ($data['slides'] as $slide): ?>
                <div class="swiper-slide promo-slide" data-link="<?= $slide->link ?>">
                    <div class="promo-box__img">
                        <img src="/uf/images/source/<?= $slide->img ?>" alt="">
                    </div>
                    <div class="promo-box__info">
                        <h3 class="promo-box__title">
                            <?= $slide->text ?>
                        </h3>

                        <div class="promo-box__links">
                            <?php
                                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                    className: 'promo-box__promo',
                                    text: 'Подробнее',
                                    link: $slide->link ?? '',
                                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                );
                                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                    className: 'promo-box__promos',
                                    text: 'Все акции',
                                    link: '/promotions/',
                                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                );
                            ?>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
        <div class="swiper-pagination promo-pagination"></div>

        <div class="swiper-button-prev promo-button-prev"></div>
        <div class="swiper-button-next promo-button-next"></div>
    </div>


</div>

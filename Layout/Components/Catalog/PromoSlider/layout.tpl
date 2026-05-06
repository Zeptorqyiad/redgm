<?php
/** @var array $data */

?>

<section class="promo-slider">
    <div class="promo-slider__container">
        <h3 class="promo-slider__title title">
            <?= $data['title'] ?>
        </h3>
        <div class="promo-slider__buttons-wrap buttons">
            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'promo-slider__link',
                'style' => 'secondary',
                'text' => 'Все акции',
                'path' => '/promotions/'
            ]); ?>

            <?php
            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'promo__buttons',
                'prev_class_name' => 'promo__button-prev',
                'next_class_name' => 'promo__button-next',
            ]); ?>
        </div>

        <div class="promo-slider__slider slider">
            <div class="swiper-wrapper">
                <?php
                foreach ($data['items'] as $c): ?>
                    <div class="swiper-slide">
                        <?php
                        App\Layout\Components\Common\PromoCard\Layout::draw([
                            'title' => $c->name,
                            'badge' => $c->badge,
                            'date' =>  $c->date,
                            'path' => '/promotions/' . $c->alias . '/',
                            'image' => '/uf/images/source/' . $c->photo,
                        ]);
                        ?>
                    </div>
                <?php
                endforeach; ?>
            </div>
        </div>
</section>
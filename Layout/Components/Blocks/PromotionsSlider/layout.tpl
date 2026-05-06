<?php
/** @var array $data */

?>

<section class="promotions-slider">
    <div class="promotions-slider__container promo__container wrapper">

        <h2 class="promotions-slider__title title">
            <?= $data['title'] ?>
        </h2>

        <div class="promotions-slider__buttons-wrap buttons">
            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'promotions-slider__link',
                'style' => 'secondary',
                'text' => 'Все акции',
                'path' => '/promotions/'
            ]); ?>

            <?php
            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'promotions__buttons',
                'prev_class_name' => 'promotions__button-prev',
                'next_class_name' => 'promotions__button-next',
            ]); ?>
        </div>

        <div class="promotions-slider__slider slider">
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
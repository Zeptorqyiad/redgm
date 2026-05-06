<?php
/** @var array $data */

?>

<section class="showroom">
    <div class="showroom__container wrapper">
        <div class="showroom__content">
            <h2 class="showroom__title">
                <span class="showroom__title-accent"><?= $data['titleAccent'] ?></span>
                <span><?= $data['title'] ?></span>
            </h2>
            <div class="showroom__descr"><?= $data['descr'] ?></div>
            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'icon' => true,
                'class_name' => 'showroom__link',
                'style' => 'secondary',
                'text' => 'Узнать подробнее',
                'path' => '/showroom/'
            ]);
            ?>
        </div>

        <div class="delivery-sr-slider">
            <?php
            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'delivery-sr-slider__buttons buttons',
                'prev_class_name' => 'delivery-sr-slider__button-prev',
                'next_class_name' => 'delivery-sr-slider__button-next',
            ]); ?>

            <div class="delivery-sr-slider__slider slider">
                <div class="swiper-wrapper">
                    <?php
                    foreach ($data['showroomSlides'] as $slide): ?>
                        <div class="swiper-slide">
                            <?php
                            App\Layout\Components\Common\ShowroomImg\Layout::draw([
                                'img' => $slide['img'],
                            ]); ?>
                        </div>
                    <?php
                    endforeach; ?>
                </div>
            </div>

        </div>


    </div>
</section>

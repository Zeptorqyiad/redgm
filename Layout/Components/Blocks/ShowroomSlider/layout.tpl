<?php
/** @var array $data */

?>

<section class="showroom-slider">
    <div class="showroom-slider__container wrapper">

        <h2 class="showroom-slider__title title">
            <?= $data['showroomSliderTitle'] ?>
        </h2>

        <?php
        App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
            'class_name' => 'showroom-slider__buttons buttons',
            'prev_class_name' => 'showroom-slider__button-prev',
            'next_class_name' => 'showroom-slider__button-next',
        ]); ?>

        <div class="showroom-slider__slider slider">
            <div class="swiper-wrapper">
                <?php
                foreach ($data['showroomCards'] as $showroomCard): ?>
                    <div class="swiper-slide">
                        <?php
                        App\Layout\Components\Common\ShowroomSlide\Layout::draw([
                            'img' => $showroomCard['img'],
                            'text' => $showroomCard['text'],
                        ]); ?>
                    </div>
                <?php
                endforeach; ?>
            </div>
        </div>
    </div>
</section>
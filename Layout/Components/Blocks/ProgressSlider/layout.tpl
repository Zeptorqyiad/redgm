<?php
/** @var array $data */

?>

<section class="progress-slider">
    <div class="progress-slider__container wrapper">

        <div class="progress-slider__title-wrap title-wrap">
            <h2 class="progress-slider__title">
                <span class="progress-slider__title-accent"><?= $data['progressSliderTitleAccent'] ?></span>
                <span><?= $data['progressSliderTitle'] ?></span>
            </h2>

            <p class="progress-slider__descr">
                <?= $data['progressSliderDescr'] ?>
            </p>
        </div>
        <?php
        App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
            'class_name' => 'progress-slider__buttons buttons',
            'prev_class_name' => 'progress-slider__button-prev',
            'next_class_name' => 'progress-slider__button-next',
        ]); ?>

        <div class="progress-slider__slider slider">
            <div class="swiper-wrapper">
                <?php
                foreach ($data['progressCards'] as $progressCard): ?>
                    <div class="swiper-slide swiper-lazy">
                        <?php
                        App\Layout\Components\Common\ProgressCard\Layout::draw([
                            'num' => $progressCard['num'],
                            'text' => $progressCard['text'],
                        ]); ?>
                    </div>
                <?php
                endforeach; ?>
            </div>
        </div>
    </div>
</section>
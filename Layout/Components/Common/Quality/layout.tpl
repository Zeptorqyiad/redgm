<?php
/** @var array $data */

?>

<section id="quality" class="quality">
    <div class="quality__container wrapper">
        <div class="quality__content">
            <h2 class="quality__title">
                <span><?= $data['qualityTitle'] ?></span>
                <span class="quality__title-accent"><?= $data['qualityTitleAccent'] ?></span>
            </h2>

            <div class="quality__info">
                <p class="quality__descr">
                    <?= $data['qualityDescr'] ?>
                </p>

                <ul class="quality__list">
                    <?php
                    foreach ($data['qtyList'] as $item):
                        App\Layout\Components\Common\QualityItem\Layout::draw([
                            'img' => $item['img'],
                            'text' => $item['text'],
                        ]);
                    endforeach; ?>
                </ul>
            </div>

        </div>

        <div class="quality-slider">
            <?php
            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'quality-slider__buttons buttons',
                'prev_class_name' => 'quality-slider__button-prev',
                'next_class_name' => 'quality-slider__button-next',
            ]); ?>

            <div class="quality-slider__slider slider">
                <div class="swiper-wrapper">
                    <?php
                    foreach ($data['qtySlides'] as $slide): ?>
                        <div class="swiper-slide">
                            <?php
                            App\Layout\Components\Common\QualitySlide\Layout::draw([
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

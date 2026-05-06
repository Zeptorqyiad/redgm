<?php
/** @var array $data */

?>

<section class="process">
    <div class="process__container wrapper">
        <h2 class="process__title">
            <span><?= $data['title'] ?></span>
            <span class="process__title-accent"><?= $data['titleAccent'] ?></span>
        </h2>

        <div class="process__content-desktop">
            <div class="process__slider-wrap">
                <p class="process__descr"><?= $data['descr'] ?></p>
                <div class="process__slider-desktop-wrap">
                    <div class="process__slider-desktop">
                        <?php
                        App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                            'class_name' => 'process__slider-desktop-buttons',
                            'prev_class_name' => 'process__slider-desktop-button-prev',
                            'next_class_name' => 'process__slider-desktop-button-next',
                        ]); ?>
                        <div class="swiper-wrapper">
                            <?php
                            foreach ($data['processSlides'] as $s): ?>
                                <div class="swiper-slide">
                                    <?php
                                    App\Layout\Components\Common\ProcessSlide\Layout::draw([
                                        'img' => $s['img'],
                                        'text' => $s['text'],
                                        'strong' => $s['strong'],
                                    ]);
                                    ?>
                                </div>
                            <?php
                            endforeach; ?>
                        </div>
                    </div>
                </div>

            </div>

            <ul class="process__list">
                <?php
                foreach ($data['processList'] as $i):
                    App\Layout\Components\Common\ProcessBlock\Layout::draw([
                        'num' => $i['num'],
                        'title' => $i['title'],
                        'text' => $i['text'],
                    ]);
                endforeach; ?>
            </ul>
        </div>

        <div class="process__content-mobile">

            <p class="process__descr descr"><?= $data['descr'] ?></p>
            <ul class="process__tabs tabs">
                <?php
                foreach ($data['processTabs'] as $t):
                    App\Layout\Components\Common\ProcessTab\Layout::draw([
                        'num' => $t['num'],
                        'title' => $t['title'],
                        'text' => $t['text'],
                    ]);
                endforeach; ?>
            </ul>
            <div class="process__slider-mobile-wrap slider">
                <div class="process__slider-mobile slider">
                    <?php
                    App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                        'class_name' => 'process__slider-mobile-buttons',
                        'prev_class_name' => 'process__slider-mobile-button-prev',
                        'next_class_name' => 'process__slider-mobile-button-next',
                    ]); ?>
                    <div class="swiper-wrapper">

                        <?php
                        foreach ($data['processSlidesM'] as $s): ?>
                            <div class="swiper-slide">
                                <?php
                                App\Layout\Components\Common\ProcessSlide\Layout::draw([
                                    'img' => $s['img'],
                                    'text' => $s['text'],
                                    'strong' => $s['strong'],
                                ]);
                                ?>
                            </div>
                        <?php
                        endforeach; ?>
                    </div>
                </div>
            </div>

        </div>

    </div>
</section>

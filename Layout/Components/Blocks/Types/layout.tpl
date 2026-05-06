<?php

/** @var array $data */
$slides = json_decode($data['types_slider'], true)['v'] ?? [];
$list = json_decode($data['types_list'], true)['v'] ?? [];
?>

<section id="types" class="types">
    <div class="types__container wrapper">
        <div class="types__top">
            <h2 class="types__title title">
                <span><?= $data['types_title'] ?></span>
                <span class="types__title-accent"><?= $data['types_title_accent'] ?></span>
            </h2>
            <p class="types__desc desc"><?= $data['types_text'] ?></p>
        </div>
        <div class="types__content">
            <div class="types__slider slider">
                <?php
                App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                    'class_name' => 'types__slider-buttons',
                    'prev_class_name' => 'types__slider-button-prev',
                    'next_class_name' => 'types__slider-button-next',
                ]); ?>
                <div class="swiper-wrapper">
                    <?php
                    foreach ($slides as $s): ?>
                        <div class="swiper-slide">
                            <?php
                            App\Layout\Components\Common\TypesSlide\Layout::draw([
                                'img' => $s['img'],
                            ]);
                            ?>
                        </div>
                    <?php
                    endforeach; ?>
                </div>
            </div>

            <ul class="types__list list">
                <?php
                foreach ($list as $i):
                    App\Layout\Components\Common\TypesItem\Layout::draw([
                        'icon' => $i['icon'],
                        'title' => $i['title'],
                        'text' => $i['text'],
                    ]);
                endforeach ?>
            </ul>
        </div>

    </div>
</section>

<?php
/** @var array $data */

?>

<section class="main-blog-slider">
    <div class="main-blog-slider__container wrapper">
        <h2 class="main-blog-slider__title title">
            <?= $data['mainSliderTitle'] ?>
        </h2>
        <div class="main-blog-slider__buttons-wrap buttons">
            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'main-blog-slider__link media-card-slider--button',
                'style' => 'secondary',
                'text' => 'Все статьи',
                'path' => '/media/'
            ]); ?>

            <?php
            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'main-blog-slider__buttons',
                'prev_class_name' => 'main-blog-slider__button-prev',
                'next_class_name' => 'main-blog-slider__button-next',
            ]); ?>
        </div>
        <div class="main-blog-slider__slider media-slider slider">
            <div class="swiper-wrapper">
                <?php foreach ($data['items'] as $c): ?>
                    <div class="swiper-slide">
                        <?php
                        $cat = $c->category->name;
                        App\Layout\Components\Common\MediaCard\Layout::draw([
                            'photo' => $c->photo,
                            'date' => $c->date,
                            'path' => '/media/' . $c->alias . '/',
                            'video_h' => $c->video_horizontal,
                            'video_v' => $c->video_vertical,
                            'title' => $c->name,
                            'badge' => $cat,
                            'views' => $c->views,
                            'text' => $c->short,
                            'is_active' => $c->link_active
                        ]);
                        ?>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</section>
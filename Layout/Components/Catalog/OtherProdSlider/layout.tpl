<?php
/** @var array $data */
$user = \Simflex\Core\Container::getUser();

?>

<section class="prod-slider">
    <div class="prod-slider__container promo__container wrapper">
        <h2 class="prod-slider__title title">
            Другая продукция
        </h2>
        <div class="prod-slider__buttons-wrap buttons">
            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'prod-slider__link',
                'style' => 'secondary',
                'text' => 'Перейти в каталог',
                'path' => '/catalog/'
            ]);

            App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                'class_name' => 'prod__buttons',
                'prev_class_name' => 'prod__button-prev',
                'next_class_name' => 'prod__button-next',
            ]);
            ?>
        </div>

        <div class="prod-slider__slider slider">
            <div class="swiper-wrapper">
                <?php foreach ($data['product'] as $i):
                    $images = array_filter(array_column($i->getSlider(), 'image'));
                ?>
                    <a href="<?= 'https://redgm.ru/' . $i->path . '/' ?>" class="swiper-slide prod-slider__slide">
                        <?php
                            App\Layout\Components\Unique\HoverImage\Layout::draw([
                                'class' => 'prod-slider__image',
                                'images' => $images,
                            ]);
                        ?>
                        <div class="prod-slider__text-block">
                            <?php if ($i->name): ?>
                                <div class="prod-slider__name">
                                    <?= $i->name ?>
                                </div>
                            <?php endif; ?>
                            <?php if ($i->price && $user): ?>
                                <div class="prod-slider__price">
                                    <span class="prod-slider__price--final">
                                        <?= (int)$i->price . ' ₽' ?>
                                    </span>
                                    <?php if ((int)$i->price_base != 0): ?>
                                        <span class="prod-slider__price--through">
                                            <?= (int)$i->price_base . ' ₽' ?>
                                        </span>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>
</section>
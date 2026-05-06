<?php
/** @var array $data */
?>

<?php foreach ($data['slider'] as $slider): ?>
    <?php
    $badgeMap = [
        1 => "is_of_the_day",
        2 => "is_new",
        3 => "is_promo"
    ];

    $badgeField = $badgeMap[$slider->catalog_sliders_id] ?? null;

    $sliderProducts = array_filter($data['products'], function($p) use ($badgeField) {
        return $badgeField && $p->$badgeField == 1;
    });

    if (!empty($sliderProducts)):
        ?>
        <section class="products-slider">
            <div class="products-slider__container promo__container wrapper">
                <h2 class="products-slider__title title">
                    <?= $slider->name ?>
                </h2>
                <div class="products-slider__buttons-wrap buttons">
                    <?php
                    App\Layout\Components\Common\UI\Link\Layout::draw([
                        'class_name' => 'products-slider__link',
                        'style' => 'secondary',
                        'text' => 'Каталог',
                        'path' => '/catalog/'
                    ]);

                    App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                        'class_name' => 'products-slider__buttons',
                        'prev_class_name' => 'products-slider__button-prev',
                        'next_class_name' => 'products-slider__button-next',
                    ]);
                    ?>
                </div>

                <div class="products-slider__slider slider">
                    <div class="swiper-wrapper">
                        <?php foreach ($sliderProducts as $p): ?>
                            <div class="swiper-slide">
                                <?php
                                $images = array_filter(array_column($p->getSlider(), 'image'));

                                App\Layout\Components\Catalog\ProductCard\Layout::draw([
                                    'image' => $images,
                                    'photo' => $p->photo,
                                    'title' => $p->name,
                                    'subtitle' => $p->desc,
                                    'price' => $p->price,
                                    'price_base' => $p->price_base,
                                    'path' => $p->path . '/',
                                    'new' => $p->is_new,
                                    'promo' => $p->is_promo,
                                    'season' => $p->is_of_the_day,
                                ]);
                                ?>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
        </section>
    <?php endif; ?>
<?php endforeach; ?>
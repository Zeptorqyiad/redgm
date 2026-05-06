<?php
/** @var array $data */

$pag = $_REQUEST['page'] ?? 0;
$product = App\Extensions\Blog\Model\Blog::findAdv();

$count = $product->select('count(*)')->fetchScalar();
?>

<section class="catalog-list">
    <div class="catalog-list__container wrapper">
        <ul class="catalog-list__list">
            <?php foreach ($data['items'] as $i): ?>
                <?php
                    $images = array_filter(array_column($i->getSlider(), 'image'));

                    App\Layout\Components\Catalog\ProductCard\Layout::draw([
                        'image' => $images,
                        'photo' => $i->photo,
                        'title' => $i->name,
                        'subtitle' => $i->desc,
                        'price' => $i->price,
                        'price_base' => $i->price_base,
                        'path' => '/' . $i->path . '/',
                        'new' => $i->is_new,
                        'promo' => $i->is_promo,
                        'season' => $i->is_of_the_day,
                        'video' => $i->banner_video,
                    ]);
                ?>
            <?php endforeach; ?>
        </ul>

        <?php
            App\Layout\Components\Common\UI\Pagination\Layout::draw([
                'pages' => ceil($count / 16),
                'page' => $pag,
                'hasPrev' => $pag > 0,
                'hasNext' => ($pag + 1) < ceil($count / 16),
                'link' => '/catalog/',
                'cb' => 'loadPage',
            ])
        ?>
    </div>
</section>

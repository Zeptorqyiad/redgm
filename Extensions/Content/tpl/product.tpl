<?php
/** @var array $content */
$index = $content->loadFrom('/');

use App\Extensions\Promotion\Model\PromoSettings;
use App\Extensions\Promotion\Model\Promotion;
use App\Extensions\Product\Model\Product;
use App\Extensions\Product\Model\ProductCategory;
use App\Extensions\Product\Model\ProductPushToCardWeight;
use App\Extensions\Product\Model\ProductPushToCardPackage;
use App\Extensions\Product\Model\ProductWeight;
use App\Extensions\Product\Model\ProductPackage;
use App\Extensions\Product\Model\ProductPushToCard;

$p2cAll = ProductPushToCard::findAdv()->all();

$product = $this->product;
$weight = ProductWeight::findAdv()->all();
$package = ProductPackage::findAdv()->all();
$p_id = $product->product_id;

// ============ Получаем категорию текущего продукта ============== //

$currentP2c = array_filter($p2cAll, function($item) use ($p_id) {
    return $item->product_id == $p_id;
});

$categoryIds = array_unique(array_map(function($item) {
    return $item->category_id;
}, $currentP2c));

if (empty($categoryIds)) {
    $products = [];
} else {
    $otherP2c = array_filter($p2cAll, function($item) use ($categoryIds, $p_id) {
        return in_array($item->category_id, $categoryIds) && $item->product_id != $p_id;
    });

    $otherProductIds = array_unique(array_map(function($item) {
        return $item->product_id;
    }, $otherP2c));

    $allProducts = Product::findAdv()->where(['is_active' => 1])->all();

    $products = array_filter($allProducts, function($item) use ($otherProductIds) {
        return in_array($item->product_id, $otherProductIds);
    });

    $products = array_slice($products, 0, 10);
}

// ============ Вывод всех элементов по весу ============== //

$p2cWeight = ProductPushToCardWeight::findAdv()->all();
$p2cWeight = array_filter($p2cWeight, function($item) use ($p_id) {
    return $item->product_id == $p_id;
});

$weightIds = [];
foreach ($p2cWeight as $i) {
    $weightIds[] = $i->weight_id;
}
$weightIds = array_unique($weightIds);

$allWeights = [];
foreach ($weight as $i) {
    if (in_array($i->weight_id, $weightIds)) {
        $allWeights[] = $i;
    }
}

// ========= Вывод всех элементов по упаковке ============ //

$p2cPackage = ProductPushToCardPackage::findAdv()->where(['product_id' => $p_id])->all();

$packageIds = [];
foreach ($p2cPackage as $i) {
    $packageIds[] = $i->package_id;
}
$packageIds = array_unique($packageIds);

$allPackages = [];
foreach ($package as $i) {
    if (in_array($i->package_id, $packageIds)) {
        $allPackages[] = $i;
    }
}

// =================== Вывод акций ====================== //

$ps = PromoSettings::findOne([]);
$itemsPromo = Promotion::findAdv()->select('*')->limit(15)->orderBy('npp desc')->all();

// ======== Вывод слайдера по странице продукта ========= //

$images = array_map(function($slide) {
    return ['img' => $slide['image']];
}, $product->getSlider());

$cat = ProductCategory::findAdv()->where(['is_active' => 1])->all();

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]);
?>

<main>
    <?php
        App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Catalog\ProductBanner\Layout::draw([
            'title' => $product->name,
            'new' => $product->is_new,
            'promo' => $product->is_promo,
            'season' => $product->is_of_the_day,
            'images' => $images,
            'description' => $product->banner_descr,
            'bull' => $product->banner_bull,
            'price' => $product->price,
            'price-through' => $product->price_base,
            'f-button' => $product->about_base_title,
            'weights' => $allWeights,
            'packages' => $allPackages,
            'video' => $product->banner_video,
        ]);

        App\Layout\Components\Catalog\AboutProduct\Layout::draw([
            'items' => $product->about_items,
            'base_title' => $product->about_base_title,
            'base_param' => $product->about_base_param,
            'sec_title' => $product->about_sec_title,
            'sec_param' => $product->about_sec_param,
            'files' => $product->about_files,
        ]);

        App\Layout\Components\Catalog\PayDel\Layout::draw([
            'title' => $content['params']['product_paydel-title'],
            'items' => self::getTableFrom('product_paydel-items', $content),
        ]);

        App\Layout\Components\Catalog\TabletProductPrice\Layout::draw([
            'price' => $product->price,
            'price-through' => $product->price_base,
        ]);

        if (!empty($products)){
            App\Layout\Components\Catalog\OtherProdSlider\Layout::draw([
                'product' => $products,
            ]);
        }

        if ($ps->toggle) {
            App\Layout\Components\Blocks\PromotionsSlider\Layout::draw([
                'title' => $index['params']['promo_title'],
                'items' => $itemsPromo,
            ]);
        }

        App\Layout\Components\Catalog\Reorder\Layout::draw([
            'title' => $product->name,
            'image' => $product->reorder_image,
            'text' => $product->reorder_text,
            'title-r' => $product->reorder_title_r,
            'description' => $product->reorder_description,
            'bull' => $product->reorder_bull,
            'price' => $product->price,
            'price-through' => $product->price_base,
            'weights' => $allWeights,
            'packages' => $allPackages,
        ]);

        App\Layout\Components\Blocks\Other\Layout::draw([
            'title' => 'Другая продукция',
            'category' => $cat,
        ]);

        App\Layout\Components\Common\Faq\Layout::draw([
            'title' => 'Частые вопросы',
            'description' => 'Здесь вы сможете найти ответы на часто задаваемые вопросы о нашей работе. Если вы не нашли тут нужный вопрос, то вы всегда можете связаться с нами, чтобы получить бесплатную консультацию',
            'faqList' => self::getTableFrom('faq_list', $index),
        ]);

        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $index['params']['map_title'],
            'mapDescr' => $index['params']['map_descr'],
            'class' => 'main-map__product',
        ]);

        App\Layout\Components\Common\Seo\Layout::draw([
            'seo1-title' => $product->seo_title,
            'seo1-desc' => $product->seo_desc,
            'seo2-title' => $product->seo2_title,
            'seo2-desc' => $product->seo2_desc,
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
        App\Layout\Components\Other\Cookie\Layout::draw();
    ?>

</main>

<?php
App\Layout\Components\Common\Footer\Layout::draw();
?>

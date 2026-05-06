<?php
/** @var array $data */

use \App\Extensions\Product\Model\ProductCategory;
use App\Extensions\Promotion\Model\Promotion;

$cat = ProductCategory::findAdv()->where(['is_active' => 1])->all();
$itemsPromo = Promotion::findAdv()->select('*')->limit(15)->orderBy('npp desc')->all();

$uri = $_SERVER['REQUEST_URI'];
$path = trim(parse_url($uri, PHP_URL_PATH), '/');
$parts = explode('/', $path);
$alias = end($parts) ?? '';
$isMainCatalog = ($alias === 'catalog');

// ======== Вывод только главных категорий ======= //
if ($cat) {
    $allCategories = $cat;
    $mainCategories = array_filter($allCategories, function($c) {
        return $c->pid === null;
    });
}
// =============================================== //

?>

<section class="banner">
    <div class="banner__container wrapper">
        <div class="banner__content">
            <div class="banner__header">
                <?php if ($data['title']): ?>
                    <h2 class="banner__header--title">
                        <?= $data['title'] ?>
                        <span class="banner__header--accent-title">
                            <?= $data['accent-title'] ?>
                        </span>
                    </h2>
                <?php endif; ?>

                <?php if ($data['subtitle']): ?>
                    <div class="banner__header--subtitle">
                        <?= $data['subtitle'] ?>
                    </div>
                <?php endif; ?>
            </div>
            <?php if ($isMainCatalog && !empty($mainCategories)): ?>
                <?php
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light',
                    ]);
                    App\Layout\Components\Catalog\PromoSlider\Layout::draw([
                        'title' => 'Акции и специальные предложения',
                        'items' => $itemsPromo,
                    ]);

                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light',
                    ]);
                ?>
                <ul class="banner__categories">
                    <?php foreach ($mainCategories as $c): ?>
                        <?php
                            App\Layout\Components\Catalog\BannerCategory\Layout::draw([
                                'path' => $c->alias . '/',
                                'photo' => $c->photo,
                                'name' => $c->name
                            ]);
                        ?>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
        </div>
    </div>
</section>
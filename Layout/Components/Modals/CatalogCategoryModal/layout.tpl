<?php
/** @var array $data */

use \App\Extensions\Product\Model\ProductCategory;

$allCategories = ProductCategory::findAdv()->where(['is_active' => 1])->all();

if (empty($alias)) {
    $uri = $_SERVER['REQUEST_URI'];
    $path = trim(parse_url($uri, PHP_URL_PATH), '/');
    $parts = explode('/', $path);
    $alias = end($parts) ?? '';
}

$cc = ProductCategory::findOne(['alias' => $alias]);

$currentCategory = ProductCategory::findOne(['alias' => $alias, 'is_active' => 1]);
$currentCat = $currentCategory;

$hasSubcategories = false;
if ($currentCat) {
    $subcats = ProductCategory::find(['pid' => $currentCat->category_id, 'is_active' => 1]);
    $hasSubcategories = !empty($subcats);
}

if ($currentCat && $hasSubcategories) {
    $categoriesToShow = ProductCategory::find(['pid' => $currentCat->category_id, 'is_active' => 1]);
} else {
    $categoriesToShow = ProductCategory::find(['pid' => null, 'is_active' => 1]);
}

function isCategoryActive($category, $currentCat) {
    return $currentCat && $category->category_id == $currentCat->category_id;
}
?>

<div id="modalCatalogCategory" class="modalCatalog-category catalog-modal">
    <div class="modalCatalog-category__content">
        <div class="filter-modal__category-content">
            <?php
            if (!$currentCat || $currentCat->pid === null || !$hasSubcategories) {
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: !$currentCat ? 'filter-modal__category-content--link active' : 'filter-modal__category-content--link',
                    text: 'Все категории',
                    link: '/catalog/',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                );
            }
            ?>

            <?php foreach ($categoriesToShow as $c): ?>
                <?php
                $isActive = isCategoryActive($c, $currentCat);

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: $isActive ? 'filter-modal__category-content--link active' : 'filter-modal__category-content--link',
                    text: $c->name,
                    link: $c->alias . '/',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                );
                ?>
            <?php endforeach; ?>
        </div>
    </div>
</div>
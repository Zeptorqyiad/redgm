<?php
/** @var array $data */

use \App\Extensions\Product\Model\ProductCategory;

$filterConfigurations = [
    1 => [
        'class' => 'category',
        'modal' => 'modalCatalogCategory',
        'modalClass' => 'CatalogCategoryModal'
    ],
    2 => [
        'class' => 'promo',
        'modal' => 'modalCatalogPromo',
        'modalClass' => 'CatalogPromoModal'
    ],
    3 => [
        'class' => 'new',
        'modal' => 'modalCatalogNew',
        'modalClass' => 'CatalogNewModal'
    ],
    4 => [
        'class' => 'season',
        'modal' => 'modalCatalogSeason',
        'modalClass' => 'CatalogSeasonModal'
    ],
];

$allCategories = $data['category'] ?? [];
$uri = $_SERVER['REQUEST_URI'];
$parts = explode('/', trim($uri, '/'));
$alias = end($parts);
$currentCategory = ProductCategory::findAdv()->where(['alias' => $alias])->all();
$currentCat = !empty($currentCategory) ? $currentCategory[0] : null;

$hasSubcategories = false;
if ($currentCat) {
    $hasSubcategories = !empty(array_filter($allCategories, function($c) use ($currentCat) {
        return $c->pid == $currentCat->category_id;
    }));
}

$inCatalog = strpos($uri, '/catalog/') === 0;
if ($inCatalog) {
    if ($currentCat == null) {
        $accordionTitle = 'Категории';
    } else {
        if ($hasSubcategories) {
            $accordionTitle = 'Подкатегория';
        } else {
            $accordionTitle = 'Категории';
        }
    }
} else {
    $accordionTitle = 'Категории';
}
?>

<section class="fast-filter <?= $data['className'] ?>">
    <div class="fast-filter__container wrapper">
        <div class="fast-filter__controls">
            <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'fast-filter__button-modal js--fast-filter__button',
                text: 'Все фильтры',
                icon: 'filter',
                count: $data['count'],
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                attributes: [
                    'onclick' => 'modalManager.open("filter-modal");',
                ]
            );
            ?>

            <?php foreach ($data['fastFilters'] as $fastFilter) {
                if (!$fastFilter['is_active']) {
                    continue;
                }

                if (!isset($filterConfigurations[$fastFilter['npp']])) {
                    continue;
                }

                $currentConfig = $filterConfigurations[$fastFilter['npp']];

                $buttonText = ($currentConfig['class'] === 'category') ? $accordionTitle : $fastFilter['name'];
                ?>
                <div class="fast-filter__button--<?= $currentConfig['class'] ?> js--fast-filter__button" data-modal-target="<?= $currentConfig['modal'] ?>">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'fast-filter__button-modal hd-view',
                        text: $buttonText,
                        count: $fastFilter['count'] ?? '',
                        rightIcon: 'chevron-down-sm',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        attributes: ['data-modal-id' => $currentConfig['modal']]
                    );

                    $fullModalClassPath = "App\Layout\Components\Modals\\" . $currentConfig['modalClass'] . "\Layout";

                    if ($currentConfig['class'] === 'category') {
                        $fullModalClassPath::draw(['category' => $data['category'], 'count' => $fastFilter['count']]);
                    } else {
                        $fullModalClassPath::draw(['count' => $fastFilter['count']]);
                    }
                    ?>
                </div>
            <?php } ?>

            <div class="fast-filter__button--sort js--fast-filter__button" data-modal-target="modalCatalogSort" >
                <?php
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'fast-filter__button-modal',
                    text: 'По умолчанию',
                    icon: 'sort',
                    rightIcon: 'chevron-down-sm',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                    attributes: [
                        'data-modal-id' => 'modalCatalogSort'
                    ]
                );

                App\Layout\Components\Modals\CatalogSortModal\Layout::draw();
                ?>
            </div>
            <div class="fast-filter__button--sort-mobile js--fast-filter__button" data-modal-target="modalCatalogSortMobile" >
                <?php
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'fast-filter__button-modal',
                    text: 'По умолчанию',
                    icon: 'sort',
                    rightIcon: 'chevron-down-sm',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                    attributes: [
                        'data-modal-id' => 'modalCatalogSort'
                    ]
                );

                App\Layout\Components\Modals\CatalogSortModalMobile\Layout::draw();
                ?>
            </div>
        </div>

        <?php if ($data['tags']): ?>
            <div class="fast-filter__tags">
                <?php foreach ($data['tags'] as $tag) {
                    App\Layout\Components\UI\Core\Tag\Layout::drawTag(
                        className: 'fast-filter__tag active',
                        text: $tag['text'] ?? '',
                        attributes: [
                            'data-tag' => 'param',
                            'data-text' => $tag['text'],
                            'data-param' => rawurlencode($tag['param']),
                            'data-value' => $tag['value'] ?? null
                        ]
                    );
                }

                App\Layout\Components\UI\Core\Tag\Layout::drawTag(
                    className: 'fast-filter__tag-reset active',
                    text: 'Очистить всё',
                    style: \App\Layout\Components\UI\Core\Tag\TagStyle::Secondary,
                    attributes: [
                        'data-tag' => 'all'
                    ]
                );
                ?>
            </div>
        <?php endif; ?>
    </div>
</section>
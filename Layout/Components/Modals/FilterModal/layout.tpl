<?php
/** @var array $data */

use App\Extensions\Product\Model\ProductCategory;
use App\Extensions\Product\Model\ProductSpices;
use App\Extensions\Product\Model\ProductWeight;
use App\Extensions\Product\Model\ProductPackage;
use App\Extensions\Product\Model\ProductProducer;
use App\Extensions\Product\Model\Product;

// ================= Получение текущей категории на основе URL ================ //
$uri = $_SERVER['REQUEST_URI'];
$parts = explode('/', trim($uri, '/'));
$alias = end($parts);
$firstCategory = ProductCategory::findAdv()->where(['alias' => $alias])->all()[0] ?? null;

$cat = ProductCategory::findAdv()->all();
$species = ProductSpices::findAdv()->orderBy('npp asc')->all();
$weights = ProductWeight::findAdv()->orderBy('npp asc')->all();
$package = ProductPackage::findAdv()->orderBy('npp asc')->all();
$producer = ProductProducer::findAdv()->orderBy('npp asc')->all();
$product = Product::findAdv()->where(['is_active' => 1])->all();

// ================= Проверка товаров на New ================ //
$newProducts = Product::findAdv()->where(['is_active' => 1, 'is_new' => 1])->all();
$hasNewProducts = !empty($newProducts);

// ================= Проверка товаров на Promo ================ //
$promoProducts = Product::findAdv()->where(['is_active' => 1, 'is_promo' => 1])->all();
$hasPromoProducts = !empty($promoProducts);

// ================= Проверка товаров на Gift ================ //
$giftProducts = Product::findAdv()->where(['is_active' => 1, 'is_gift' => 1])->all();
$hasGiftProducts = !empty($giftProducts);

// ================= Проверка товаров на Season ================ //
$seasonProducts = Product::findAdv()->where(['is_active' => 1, 'is_of_the_day' => 1])->all();
$hasSeasonProducts = !empty($seasonProducts);

// ================= Определение категорий для фильтра и заголовка аккордеона ================ //
$inCatalog = strpos($uri, '/catalog/') === 0;
if ($inCatalog) {
    if ($firstCategory == null) {
        $categoriesForFilter = array_filter($cat, function($c) { return $c->pid === null; });
        $accordionTitle = 'Категория';
    } else {
        $categoriesForFilter = ProductCategory::findAdv()->where(['pid' => $firstCategory->category_id])->all();
        if (!empty($categoriesForFilter)) {
            $accordionTitle = 'Подкатегория';
        } else {
            $categoriesForFilter = null;
        }
    }
} else {
    $categoriesForFilter = array_filter($cat, function($c) { return $c->pid === null; });
    $accordionTitle = 'Категория';
}
?>

<div id="filter-modal" class="modal filter-modal" role="dialog" aria-modal="true" data-modal-target="filter-modal">
    <form class="filter-modal__container">
        <div class="filter-modal__top">
            <span class="filter-modal__title">Фильтры</span>

            <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'filter-modal__button-close',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("filter-modal")'
                ]
            );
            ?>
        </div>

        <div class="filter-modal__body" data-simplebar>
            <div class="filter-modal__body-wrap">
                <?php if ($firstCategory && $firstCategory->pid !== null): ?>
                    <?php
                    $cleanUri = rtrim($uri, '/');
                    $parentUrl = dirname($cleanUri) . '/';
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'filter-modal__back',
                        text: 'Назад',
                        link: $parentUrl,
                        icon: 'chevron-left',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
                    );
                    ?>
                <?php endif; ?>

                <?php if (!empty($categoriesForFilter)): ?>
                    <div class="filter-modal__accordeon">
                        <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'filter-modal__accordeon--btn',
                            text: $accordionTitle,
                            icon: 'chevron-down-sm',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                            iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                        );
                        ?>

                        <div class="filter-modal__accordeon-content filter-modal__category-content">
                            <?php foreach ($categoriesForFilter as $c): ?>
                                <?php
                                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                    className: 'filter-modal__category-content--link',
                                    text: $c->name,
                                    link: $c->alias . '/',
                                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                                );
                                ?>
                            <?php endforeach; ?>
                        </div>
                    </div>
                <?php endif; ?>

                <?php if ($hasPromoProducts): ?>
                    <div class="filter-modal__switch filter-modal__promo">
                        <?php
                        App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                            groupName: 'promo',
                            data: [
                                'switches' => [[
                                    'text' => 'Акция',
                                ]]
                            ]
                        );
                        ?>
                    </div>
                <?php endif; ?>

                <?php if ($hasNewProducts): ?>
                    <div class="filter-modal__switch filter-modal__new">
                        <?php
                        App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                            groupName: 'new',
                            data: [
                                'switches' => [[
                                    'text' => 'Новое поступление',
                                ]]
                            ]
                        );
                        ?>
                    </div>
                <?php endif; ?>

                <?php if ($hasSeasonProducts): ?>
                    <div class="filter-modal__switch filter-modal__season">
                        <?php
                        App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                            groupName: 'season',
                            data: [
                                'switches' => [[
                                    'text' => 'Сезонные предложения',
                                ]]
                            ]
                        );
                        ?>
                    </div>
                <?php endif; ?>

                <div class="filter-modal__accordeon filter-modal__species">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'filter-modal__type--btn filter-modal__accordeon--btn',
                        text: 'Виды рыб',
                        icon: 'chevron-down-sm',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                    ?>

                    <div class="filter-modal__accordeon-content filter-modal__type-content">
                        <?php foreach ($species as $specie): ?>
                            <?php
                            $checked = (isset($_GET['species']) && in_array($specie->species_id, $_GET['species'])) ? 'checked' : '';
                            App\Layout\Components\UI\Core\Checkbox\Layout::drawCheckbox(
                                className: 'js--item-more',
                                text: $specie->name,
                                style: App\Layout\Components\UI\Core\Checkbox\CheckboxStyle::Line,
                                attributes: [
                                    'onclick' => 'event.stopPropagation()',
                                    'name' => 'species[]',
                                    'value' => $specie->species_id,
                                    'type' => 'checkbox',
                                ] + ($checked ? ['checked' => 'checked'] : [])
                            );
                            ?>
                        <?php endforeach; ?>
                    </div>
                </div>

                <div class="filter-modal__accordeon filter-modal__weight">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'filter-modal__type--btn filter-modal__accordeon--btn',
                        text: 'Вес',
                        icon: 'chevron-down-sm',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                    ?>

                    <div class="filter-modal__accordeon-content filter-modal__type-content">
                        <?php foreach ($weights as $weight): ?>
                            <?php
                            $checked = (isset($_GET['weight']) && in_array($weight->weight_id, $_GET['weight'])) ? 'checked' : '';
                            App\Layout\Components\UI\Core\Checkbox\Layout::drawCheckbox(
                                className: 'js--item-more',
                                text: $weight->name,
                                style: App\Layout\Components\UI\Core\Checkbox\CheckboxStyle::Line,
                                attributes: [
                                    'onclick' => 'event.stopPropagation()',
                                    'name' => 'weight[]',
                                    'value' => $weight->weight_id,
                                    'type' => 'checkbox',
                                ] + ($checked ? ['checked' => 'checked'] : [])
                            );
                            ?>
                        <?php endforeach; ?>
                    </div>
                </div>

                <div class="filter-modal__accordeon filter-modal__package">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'filter-modal__type--btn filter-modal__accordeon--btn',
                        text: 'Упаковка',
                        icon: 'chevron-down-sm',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                    ?>

                    <div class="filter-modal__accordeon-content filter-modal__type-content">
                        <?php foreach ($package as $pkg): ?>
                            <?php
                            $checked = (isset($_GET['package']) && in_array($pkg->package_id, $_GET['package'])) ? 'checked' : '';
                            App\Layout\Components\UI\Core\Checkbox\Layout::drawCheckbox(
                                className: 'js--item-more',
                                text: $pkg->name,
                                style: App\Layout\Components\UI\Core\Checkbox\CheckboxStyle::Line,
                                attributes: [
                                    'onclick' => 'event.stopPropagation()',
                                    'name' => 'package[]',
                                    'value' => $pkg->package_id,
                                    'type' => 'checkbox',
                                ] + ($checked ? ['checked' => 'checked'] : [])
                            );
                            ?>
                        <?php endforeach; ?>
                    </div>
                </div>

                <div class="filter-modal__accordeon filter-modal__producer">
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'filter-modal__type--btn filter-modal__accordeon--btn',
                        text: 'Производитель',
                        icon: 'chevron-down-sm',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                    ?>

                    <div class="filter-modal__accordeon-content filter-modal__type-content">
                        <?php foreach ($producer as $prod): ?>
                            <?php
                            $checked = (isset($_GET['producer']) && in_array($prod->producer_id, $_GET['producer'])) ? 'checked' : '';
                            App\Layout\Components\UI\Core\Checkbox\Layout::drawCheckbox(
                                className: 'js--item-more',
                                text: $prod->name,
                                style: App\Layout\Components\UI\Core\Checkbox\CheckboxStyle::Line,
                                attributes: [
                                    'onclick' => 'event.stopPropagation()',
                                    'name' => 'producer[]',
                                    'value' => $prod->producer_id,
                                    'type' => 'checkbox',
                                ] + ($checked ? ['checked' => 'checked'] : [])
                            );
                            ?>
                        <?php endforeach; ?>
                    </div>
                </div>

                <?php if ($hasGiftProducts): ?>
                    <div class="filter-modal__switch filter-modal__gift">
                        <?php
                        App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                            groupName: 'gift',
                            data: [
                                'switches' => [[
                                    'text' => 'Подарочная упаковка',
                                ]]
                            ]
                        );
                        ?>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="filter-modal__actions">
            <div class="filter-modal__actions-buttons">
                <?php
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'filter-modal__button-reset w-full',
                    text: 'Сбросить',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    attributes: [
                        'type' => 'reset',
                    ]
                );

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'filter-modal__button-submit w-full',
                    text: 'Применить',
                    loader: true,
                    attributes: [
                        'type' => 'submit',
                    ]
                );
                ?>
            </div>
            <!--            <span class="filter-modal__count js--filter-available-count"></span>-->
        </div>
    </form>
</div>
<?php
/** @var array $data */

$currentSort = isset($_GET['s']) && in_array($_GET['s'], ['price_asc', 'price_desc']) ? $_GET['s'] : 'default';

$sort = [
    [
        'text' => 'По умолчанию',
        'value' => 'default',
        'className' => $currentSort == 'default' ? 'active' : '',
    ],
    [
        'text' => 'По возрастанию цены',
        'value' => 'price_asc',
        'className' => $currentSort == 'price_asc' ? 'active' : '',
    ],
    [
        'text' => 'По убыванию цены',
        'value' => 'price_desc',
        'className' => $currentSort == 'price_desc' ? 'active' : '',
    ],
];
?>

<div id="modalCatalogSortMobile" class="modalCatalog-sort-mobile catalog-modal">
    <div class="modalCatalog-sort-mobile__content">
        <div class="modalCatalog-sort-mobile__content--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'sort-modal__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("sort-modal")'
                    ]
                );
            ?>
        </div>

        <div class="modalCatalog-sort-mobile__content--wrap">
            <?php foreach ($sort as $s):
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: $s['className'] . ' ' . 'modalCatalog-sort-mobile--wrap-link',
                    text: $s['text'],
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                    attributes: [
                        'data-sort' => $s['value'],
                    ]
                );
                ?>
            <?php endforeach; ?>
        </div>
    </div>
</div>
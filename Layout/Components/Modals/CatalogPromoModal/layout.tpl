<?php
/** @var array $data */
?>

<div id="modalCatalogPromo" class="modalCatalog-promo catalog-modal">
    <div class="modalCatalog-promo__content">
        <?php
            App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                groupName: 'promo',
                data: [
                    'switches' => [[
                        'text' => 'Акции',
                    ]],
                    'count' => $data['count']
                ]
            );
        ?>
    </div>
</div>
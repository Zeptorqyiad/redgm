<?php
/** @var array $data */
?>

<div id="modalCatalogNew" class="modalCatalog-new catalog-modal">
    <div class="modalCatalog-new__content">
        <?php
            App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                groupName: 'new',
                data: [
                    'switches' => [[
                        'text' => 'Новые поступления',
                    ]],
                    'count' => $data['count']
                ]
            );
        ?>
    </div>
</div>
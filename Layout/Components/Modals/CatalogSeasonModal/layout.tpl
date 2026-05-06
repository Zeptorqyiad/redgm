<?php
/** @var array $data */
?>

<div id="modalCatalogSeason" class="modalCatalog-season catalog-modal">
    <div class="modalCatalog-season__content">
        <?php
            App\Layout\Components\UI\Other\Filter\Layout::drawFilter(
                groupName: 'season',
                data: [
                    'switches' => [[
                        'text' => 'Сезонные предложения',
                    ]],
                    'count' => $data['count']
                ]
            );
        ?>
    </div>
</div>
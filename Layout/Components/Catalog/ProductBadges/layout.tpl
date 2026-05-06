<?php
/** @var array $data */

use \App\Extensions\Product\Model\Product;

?>

<div class="product-card__badges">
    <?php
        if ($data['season'] == 1) {
            App\Layout\Components\UI\Core\ProductBadge\Layout::drawBadge(
                text: 'Сезон',
                type: \App\Layout\Components\UI\Core\ProductBadge\ProdBadgeTypes::Season,
            );
        }
        if ($data['new'] == 1) {
            App\Layout\Components\UI\Core\ProductBadge\Layout::drawBadge(
                text: 'Новое поступление',
                type: \App\Layout\Components\UI\Core\ProductBadge\ProdBadgeTypes::New,
            );
        }
        if ($data['promo'] == 1) {
            App\Layout\Components\UI\Core\ProductBadge\Layout::drawBadge(
                text: 'Акция',
                type: \App\Layout\Components\UI\Core\ProductBadge\ProdBadgeTypes::Promo,
            );
        }
    ?>
</div>

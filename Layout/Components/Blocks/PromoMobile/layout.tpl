<?php
/** @var array $data */

?>

<section class="promo-mobile">
    <div class="promo-mobile__container wrapper">
        <?php
        App\Layout\Components\Common\PromoBox\Layout::draw([
            'class' => 'promo-mobile__box',
            'img' => $data['img'],
            'title' => $data['title'],
            'path' => $data['path'],
        ]); ?>
    </div>
</section>
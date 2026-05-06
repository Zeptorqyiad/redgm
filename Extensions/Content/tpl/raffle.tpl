<?php
/** @var array $content */

App\Layout\Components\Common\Header\Layout::draw();
?>

<main class="raffle-wrap">
    <?php
        App\Layout\Components\Raffle\Banner\Layout::draw();

        App\Layout\Components\Raffle\RaffleForm\Layout::draw();

        App\Layout\Components\Raffle\Info\Layout::draw([
            'link' => $content['params']['raffle-promo_link'],
            'image-1' => '/uf/images/source/' . $content['params']['raffle-promo_image-1'],
            'image-2' => '/uf/images/source/' . $content['params']['raffle-promo_image-2']
        ]);

        App\Layout\Components\Raffle\BgImage\Layout::draw();
    ?>
</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
<?php
/** @var array $data */

?>

<section class="partners">
    <div class="partners__container wrapper">
        <h2 class="partners__title"> <?= $data["partnersTitle"] ?></h2>

        <ul class="partners__list">
            <?php
            foreach ($data['partnersCards'] as $partnersCard) {
                App\Layout\Components\Common\PartnersCard\Layout::draw([
                    'text' => $partnersCard['text'],
                    'img' => $partnersCard['img'],
                ]);
            }
            ?>
        </ul>
    </div>
</section>
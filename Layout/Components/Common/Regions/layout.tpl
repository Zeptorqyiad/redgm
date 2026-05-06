<?php

/** @var array $data */

?>

<section class="regions">
    <div class="regions__container wrapper">
        <h2 class="regions__title title">
            <span><?= $data['regionsTitle'] ?></span>
            <span class="regions__title-accent"><?= $data['regionsTitleAccent'] ?></span>
        </h2>

        <div class="regions__content">
            <div class="regions__info">
                <p class="regions__descr">
                    <?= $data['regionsDescr'] ?>
                </p>

                <ul class="regions__list">
                    <?php
                    foreach ($data['regionsCards'] as $regionsCard):
                        App\Layout\Components\Common\RegionsCard\Layout::draw([
                            'num' => $regionsCard['num'],
                            'text' => $regionsCard['text'],
                        ]);
                    endforeach; ?>
                </ul>

            </div>

            <div class="regions__map">
                <img data-fancybox="map" src="<?= $data['map'] ?>" alt="Расположение производств">
            </div>

        </div>

    </div>
</section>

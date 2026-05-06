<?php
/** @var array $data */

?>

<section class="mission">
    <div class="mission__container wrapper">
        <div class="mission__top">
            <h2 class="mission__title">
                <span class="mission__title-accent"><?= $data["missionTitleAccent"] ?></span>
                <span><?= $data["missionTitle"] ?></span>
            </h2>

            <div class="mission__info-wrap">
                <p>
                    <?= $data["missionInfo"] ?>
                </p>
            </div>
        </div>

        <div class="mission__img">
            <img src="<?= $data["missionImg"] ?>" alt="">
            <p>
                 <?= $data["missionDescr"] ?>
            </p>
        </div>

    </div>
</section>

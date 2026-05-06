<?php
/** @var array $data */

?>

<section class="about-uniq" id="about">
    <div class="about-uniq__container wrapper">

        <ul class="about-uniq__list">
            <li class="about-uniq__item">
                <h2 class="about-uniq__title">
                    <span class="about-uniq__title-accent"><?= $data["aboutTitleAccent"] ?></span>
                    <span><?= $data["aboutTitle"] ?></span>
                </h2>
            </li>

            <?php
            foreach ($data['aboutNumCards'] as $aboutCard) {
                App\Layout\Components\Common\AboutCard\Layout::draw([
                    'num' => $aboutCard['num'],
                    'text' => $aboutCard['text'],
                ]);
            }
            ?>

            <li class="about-item about-item__img">
                <div>
                    <span class="about-item__num"><?= $data["aboutUniqNum"] ?></span>
                    <span class="about-item__text"><?= $data["aboutUniqText"] ?></span>
                </div>

                <img src="<?= $data["aboutUniqImg"] ?>">
            </li>

            <?php
            foreach ($data['aboutNumCard'] as $aboutCard) {
                App\Layout\Components\Common\AboutCard\Layout::draw([
                    'num' => $aboutCard['num'],
                    'text' => $aboutCard['text'],
                ]);
            }
            ?>
        </ul>
    </div>
</section>

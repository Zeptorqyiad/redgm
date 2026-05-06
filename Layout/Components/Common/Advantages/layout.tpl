<?php
/** @var array $data */

?>

<section class="advantages">
    <div class="advantages__container wrapper">
        <h2 class="advantages__title">
            <span> <?= $data["advantagesTitle"] ?> </span>
            <span class="advantages__title-accent"> <?= $data["advantagesTitleAccent"] ?> </span>
        </h2>
        <ul class="advantages__blocks">
            <li class="advantages__block advantages__first">
                <div class="advantages__first-left">
                    <h3 class="advantages__subtitle">
                        <?= $data["advantagesSubtitleFirst"] ?>
                    </h3>
                    <div class="advantages__descr">
                        <?= $data["advantagesDescrFirst"] ?>
                    </div>

                    <img class="advantages__img-left" src="<?= $data["advantagesImgFirst"] ?>">
                </div>

                <div class="advantages__first-right">
                    <?php
                    App\Layout\Components\Common\AboutInfo\Layout::draw([
                        'text' => $data['textFirst']
                    ]); ?>
                    <img class="advantages__img-right" src="<?= $data["advantagesImgSecond"] ?>">
                </div>
            </li>

            <li class="advantages__block advantages__sec">
                <div class="advantages__sec-left">
                    <h3 class="advantages__subtitle">
                        <?= $data["advantagesSubtitleSecond"] ?>
                    </h3>
                    <div class="advantages__descr">
                        <?= $data["advantagesDescrSecond"] ?>
                        <?= $data["advantagesDescrSecondS"] ?>
                        <?php
                        App\Layout\Components\Common\UI\Link\Layout::draw([
                            'class_name' => 'about__link',
                            'style' => 'secondary',
                            'text' => 'Подробнее',
                            'path' => '/about/'
                        ]); ?>
                    </div>
                </div>

                <div class="advantages__sec-right">
                    <?php
                    App\Layout\Components\Common\AboutInfo\Layout::draw([
                        'text' => $data['textSecond']
                    ]); ?>
                    <img src="<?= $data["advantagesImgThird"] ?>" alt="">
                </div>
            </li>

            <li class="advantages__block advantages__third">
                <div class="advantages__third-left">
                    <h3 class="advantages__subtitle">
                        <?= $data["advantagesSubtitleThird"] ?>
                    </h3>
                    <div class="advantages__descr">
                        <?= $data["advantagesDescrThird"] ?>
                        <?= $data["advantagesDescrThirdS"] ?>
                        <?php
                        App\Layout\Components\Common\UI\Link\Layout::draw([
                            'class_name' => 'about__link',
                            'style' => 'secondary',
                            'text' => 'Подробнее',
                            'path' => '/about/'
                        ]); ?>
                    </div>
                </div>
                <div class="advantages__third-right">
                    <div class="advantages__third-center">
                        <?php
                        App\Layout\Components\Common\AboutInfo\Layout::draw([
                            'text' => $data['textThird']
                        ]); ?>
                        <img class="advantages__img-center" src="<?= $data["advantagesImgFourth"] ?>" alt="">
                    </div>
                    <img class="advantages__third-img-right" src="<?= $data["advantagesImgFifth"] ?>" alt="">
                </div>

            </li>

            <li class="advantages__block advantages__fourth">
                <div class="advantages__fourth-left">
                    <div class="advantages__fourth-top">
                        <h3 class="advantages__subtitle">
                            <?= $data["advantagesSubtitleFourth"] ?>
                        </h3>
                        <div class="advantages__descr">
                            <?= $data["advantagesDescrFourth"] ?>
                            <?php
                            App\Layout\Components\Common\UI\Link\Layout::draw([
                                'class_name' => 'about__link',
                                'style' => 'secondary',
                                'text' => 'Подробнее',
                                'path' => '/about/'
                            ]); ?>
                        </div>
                        <img src="<?= $data["advantagesImgSixth"] ?>" alt="">
                    </div>
                </div>
                <div class="advantages__fourth-right">
                    <?php
                    App\Layout\Components\Common\AboutInfo\Layout::draw([
                        'text' => $data['textFourth']
                    ]); ?>
                    <img class="advantages__img-right" src="<?= $data["advantagesImgSeventh"] ?>" alt="">
                </div>
            </li>
        </ul>
    </div>
</section>
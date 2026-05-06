<?php

/** @var array $data */
$phoneShowroom = Simflex\Core\Core::siteParam('phone_showroom');
$maxShowroomCard = Simflex\Core\Core::siteParam('msc_showroom_card');

?>

<section class="showroom-map">
    <div class="showroom-map__container wrapper">
        <h2 class="showroom-map__title">
            <?= $data['showroomMapTitle'] ?>
        </h2>

        <div class="showroom-map__content">
            <div class="showroom-map__info">
                <p class="showroom-map__descr">
                    <?= $data['showroomMapDescr'] ?>
                </p>

                <ul class="showroom-map__steps">
                    <?php
                    foreach ($data['steps'] as $step):
                        App\Layout\Components\Common\ShowroomStep\Layout::draw([
                            'accent' => $step['accent'],
                            'num' => $step['num'],
                            'text' => $step['text'],
                        ]);
                    endforeach; ?>
                </ul>
            </div>

            <div class="showroom-map__map">
                <div class="showroom-map__wrap" id="showroom">
<!--                    <iframe src="--><?php //= $data["showroomFrame"] ?><!--" frameborder="0"></iframe>-->
                </div>
                <ul class="showroom-map__contacts">
                    <li class="showroom-map__contact">
                        <?php
                        if ($phoneShowroom): ?>
                            <a href="tel:{phone_showroom}" class="showroom-map__link">
                                <span class="showroom-map__contact-title">Телефон</span>
                                <span class="showroom-map__contact-phone">{phone_showroom}</span>
                            </a>
                        <?php
                        endif; ?>
                    </li>
                    <li class="showroom-map__contact">
                        <?php
                        if ($phoneShowroom): ?>
                            <a href="tel:{msc_showroom_card}" class="showroom-map__link">
                                <span class="showroom-map__contact-title">Адрес</span>
                                <span class="showroom-map__contact-address">{msc_showroom_card}</span>
                            </a>
                        <?php
                        endif; ?>
                    </li>
                </ul>
            </div>

        </div>
    </div>
</section>

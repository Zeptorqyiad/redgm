<?php
/** @var array $data */

?>

<section class="raffle-info">
    <div class="raffle-info__container">
        <div class="raffle-info__content">
            <div class="raffle-info__promo">
                <?php if ($data['link']) {
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'raffle-info__promo--link',
                        text: 'Подробности об условиях розыгрыша',
                        link: $data['link'],
                        icon: 'arrow-up-right',
                        style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Outline,
                        iconPos: App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                    );
                } ?>
            </div>

            <div class="raffle-info__prizes">
                <h4 class="raffle-info__prizes--title">
                    Призы розыгрыша:
                </h4>

                <ul class="raffle-info__items">
                    <li class="raffle-info__item">
                        <img class="raffle-info__item--img" src="<?= $data['image-1'] ?>" alt="">

                        <article class="raffle-info__article">
                            <h5 class="raffle-info__article--text">
                                Главный приз — iPhone 17 Air 256 Gb
                            </h5>
                        </article>
                    </li>
                    <li class="raffle-info__item">
                        <img class="raffle-info__item--img" src="<?= $data['image-2'] ?>" alt="">

                        <article class="raffle-info__article">
                            <h5 class="raffle-info__article--text">
                                Яндекс Станции Миди с Алисой
                            </h5>
                        </article>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</section>
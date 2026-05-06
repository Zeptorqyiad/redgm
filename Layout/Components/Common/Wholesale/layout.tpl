<?php
/** @var array $data */

$phone = Simflex\Core\Core::siteParam('phone');
$whatsApp = Simflex\Core\Core::siteParam('whats_app');
?>

<section class="wholesale <?= $data['class'] ?>">
    <div class="wholesale__container wrapper">
        <div class="wholesale__content">
            <div class="wholesale__leftside">
                <div class="wholesale__block">
                    <div class="wholesale__block--top">
                        <h3 class="wholesale__title"><?= $data["wholesaleTitle"] ?></h3>
                        <p class="wholesale__subtitle"><?= $data["wholesaleDescrFirst"] ?></p>
                        <div class="wholesale__block--line"></div>
                        <p class="wholesale__personal"><?= $data["wholesaleDescrSecond"] ?></p>
                    </div>
                    <div class="wholesale__block--bottom">
                        <?php
                        App\Layout\Components\Common\UI\Button\Layout::draw([
                            'class_name' => 'wholesale__btn',
                            'style' => 'primary',
                            'text' => 'Связаться с нами',
                            'modal' => 'callback',
                            'type' => 'button',
                            'budget' => $data['budget'],
                        ]); ?>
                        <div class="wholesale__social-content">
                            <div class="wholesale__social">
                                <?php
                                App\Layout\Components\Common\UI\Socials\Layout::draw([
                                    'class_name' => 'header__socials',
                                    'style' => 'light'
                                ]); ?>
                            </div>
                            <div class="wholesale__tel">
                                <?php if ($phone): ?>
                                    <a href="tel:{phone}" class="header__link">{phone}</a>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="wholesale__line"></div>
            <?php if ($data['wholesaleImg']) : ?>
                <div class="wholesale__image-block">
                    <img class="wholesale__image" src="<?= $data['wholesaleImg'] ?>" alt="">
                </div>
            <?php endif; ?>
        </div>
    </div>
</section>

<?php
/** @var array $data */

$phone = Simflex\Core\Core::siteParam('phone');

?>

<?php if($data['title'] || $data['image']): ?>
    <section class="wholesale-promo">
        <div class="wholesale-promo__container promo__container wrapper">
            <div class="wholesale-promo__content">
                <div class="wholesale-promo__leftside">
                    <div class="wholesale-promo__block">
                        <div class="wholesale-promo__block--top">
                            <h3 class="wholesale-promo__title">
                                <?= $data["title"] ?>
                            </h3>
                            <div class="wholesale-promo__subtitle">
                                <?= $data["first-text"] ?>
                            </div>
                            <div class="wholesale-promo__block--line"></div>
                            <div class="wholesale-promo__personal">
                                <?= $data["second-text"] ?>
                            </div>
                        </div>
                        <div class="wholesale-promo__block--bottom">
                            <?php
                            App\Layout\Components\Common\UI\Button\Layout::draw([
                                'class_name' => 'wholesale-promo__btn',
                                'style' => 'primary',
                                'text' => 'Связаться с нами',
                                'modal' => 'callback',
                                'type' => 'button',
                                'budget' => $data['budget'],
                            ]); ?>
                            <div class="wholesale-promo__social-content">
                                <div class="wholesale-promo__social">
                                    <?php
                                    App\Layout\Components\Common\UI\Socials\Layout::draw([
                                        'class_name' => 'header__socials',
                                        'style' => 'light',
                                    ]);
                                    ?>
                                </div>
                                <div class="wholesale-promo__tel">
                                    <?php if ($phone): ?>
                                        <a href="tel:{phone}" class="header__link">{phone}</a>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <?php if ($data['image']) : ?>
                    <div class="wholesale-promo__image-block">
                        <img class="wholesale-promo__image" src="/uf/images/source/<?= $data['image'] ?>" alt="">
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </section>
<?php endif; ?>

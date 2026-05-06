<?php
/** @var array $data */

$items = json_decode($data['items'], true)['v'] ?? [];
?>

<?php if ($data['title'] || $items): ?>
    <section class="promo-about">
        <div class="promo__container wrapper">
            <div class="promo-about__content">
                <div class="promo-about__content--wrapper">
                    <?php if($data['title']): ?>
                        <h2 class="promo-about__content--title">
                            <?= $data['title'] ?>
                        </h2>
                    <?php endif; ?>
                    <?php if($data['subtitle']): ?>
                        <div class="promo-about__content--subtitle">
                            <?= $data['subtitle'] ?>
                        </div>
                    <?php endif; ?>
                </div>

                <?php if($items): ?>
                    <ul class="promo-about__content--grid">
                        <?php foreach ($items as $i): ?>
                            <li class="promo-about__item">
                                <h4 class="promo-about__item--title">
                                    <?= $i['title'] ?>
                                </h4>
                                <div class="promo-about__item--text">
                                    <?= $i['text'] ?>
                                </div>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>
            </div>
        </div>
    </section>
<?php endif; ?>
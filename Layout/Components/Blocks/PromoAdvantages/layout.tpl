<?php
/** @var array $data */

$items = json_decode($data['items'], true)['v'] ?? [];

?>

<?php if ($data['title'] || $data['subtitle']): ?>
    <section class="promo-advantages">
        <div class="promo__container wrapper">
            <div class="promo-advantages__content">
                <div class="promo-advantages__content--wrapper">
                    <?php if ($data['title']): ?>
                        <h2 class="promo-advantages__content--title">
                            <?= $data['title'] ?>
                        </h2>
                    <?php endif; ?>
                    <?php if ($data['subtitle']): ?>
                        <div class="promo-advantages__content--subtitle">
                            <?= $data['subtitle'] ?>
                        </div>
                    <?php endif; ?>
                </div>

                <?php if ($data['items']): ?>
                    <ul class="promo-advantages__content--grid">
                        <?php foreach ($items as $i): ?>
                            <li class="promo-advantages__item">
                                <h4 class="promo-advantages__item--title">
                                    <?= $i['title'] ?>
                                </h4>
                                <div class="promo-advantages__item--text">
                                    <?= $i['text'] ?>
                                </div>
                            </li>
                        <?php endforeach ?>
                    </ul>
                <?php endif; ?>
            </div>
        </div>
    </section>
<?php endif; ?>
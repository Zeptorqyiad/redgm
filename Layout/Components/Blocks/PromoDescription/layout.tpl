<?php
/** @var array $data */

?>

<?php if($data['title'] || $data['image']): ?>
    <section class="promo-description">
        <div class="promo__container wrapper">
            <div class="promo-description__content">
                <div class="promo-description__ls">
                    <?php if($data['title']): ?>
                        <h2 class="promo-description__ls--title">
                            <?= $data['title'] ?>
                        </h2>
                    <?php endif; ?>
                    <?php if($data['subtitle']): ?>
                        <div class="promo-description__ls--subtitle">
                            <?= $data['subtitle'] ?>
                        </div>
                    <?php endif; ?>
                </div>
                <div class="promo-description__rs">
                    <?php if($data['image']): ?>
                        <img src="/uf/images/source/<?= $data['image'] ?>" alt="">
                    <?php else: ?>
                        <div class="promo-description__rs--plug"></div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </section>
<?php endif; ?>
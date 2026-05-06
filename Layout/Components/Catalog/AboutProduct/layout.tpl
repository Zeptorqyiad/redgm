<?php
/** @var array $data */

$items = json_decode($data['items'], true)['v'];
$baseParam = json_decode($data['base_param'], true)['v'];
$secParam = json_decode($data['sec_param'], true)['v'];
$files = json_decode($data['files'], true)['v'];

?>

<?php if (!empty($items)): ?>
    <section id="about-prod" class="about-product">
        <div class="about-product__container wrapper">
            <div class="about-product__content">
                <div class="about-product__content--ls">
                    <h3 class="about-product__title title">
                        О товаре
                    </h3>

                    <ul class="about-product__grid">
                        <?php foreach ($items as $i): ?>
                            <?php if ($i['title'] || $i['subtitle']): ?>
                                <li class="about-product__grid--item">
                                    <div class="about-product__grid-text">
                                        <div class="about-product__grid-text--title">
                                            <?= $i['title'] ?>
                                        </div>
                                        <div class="about-product__grid-text--subtitle">
                                            <?= $i['subtitle'] ?>
                                        </div>
                                    </div>
                                </li>
                            <?php elseif ($i['image']): ?>
                                <li class="about-product__grid--item">
                                    <img src="<?= $i['image'] ?>" alt="">
                                </li>
                            <?php endif; ?>
                        <?php endforeach; ?>
                    </ul>
                </div>

                <div class="about-product__content--rs">
                    <h3 class="about-product__title title">
                        Характеристики:
                    </h3>

                    <?php if ($data['base_title'] && $data['base_param']): ?>
                        <div class="about-product__property">
                            <div class="about-product__property--title">
                                <?= $data['base_title'] ?>
                            </div>

                            <ul class="about-product__list">
                                <?php foreach ($baseParam as $p): ?>
                                    <li class="about-product__list--item">
                                        <span>
                                            <?= $p['value'] ?>
                                        </span>
                                        <span>
                                            <?= $p['key'] ?>
                                        </span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        </div>
                    <?php endif; ?>

                    <?php if ($data['sec_title'] && $data['sec_param']): ?>
                        <div class="about-product__property">
                            <div class="about-product__property--title">
                                <?= $data['sec_title'] ?>
                            </div>

                            <ul class="about-product__list">
                                <?php foreach ($secParam as $s): ?>
                                    <li class="about-product__list--item">
                                        <span>
                                            <?= $s['key'] ?>
                                        </span>
                                        <span>
                                            <?= $s['value'] ?>
                                        </span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        </div>
                    <?php endif; ?>

                    <?php if (!empty($files)): ?>
                    <div class="about-product__cert">
                        <h3 class="about-product__cert--title">
                            Сертификаты:
                        </h3>

                        <div class="about-product__files">
                            <?php foreach ($files as $f): ?>
                                <a href="/uf/files/<?= $f['file'] ?>"
                                   download="<?= $f['file'] ?>"
                                   class="about-product__file"
                                >
                                    <div class="about-product__file--icon">
                                        <?= renderIcon('file') ?>
                                    </div>
                                    <div class="about-product__file--text">
                                        <?= $f['text'] ?>
                                    </div>
                                    <div class="about-product__file--size">
                                        <?= $f['size'] . ' mb' ?>
                                    </div>
                                </a>
                            <?php endforeach; ?>
                        </div>
                    </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </section>
<?php endif; ?>
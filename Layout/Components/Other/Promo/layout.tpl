<?php
/** @var array $data */
$items = json_decode($data['subtitle'], true)['v'] ?? [];
?>

<section class="promo">
    <div class="promo__container wrapper">
        <div class="promo__cont">
            <div class="promo__leftside">
                <div class="promo__leftside--mob">
                    <?php if($data['title']): ?>
                        <h2 class="promo__title">
                            <?= $data['title'] ?>
                        </h2>
                    <?php endif; ?>
                    <div class="promo__content--badges">
                        <?php if ($data['date']): ?>
                            <span class="promo__content-badge badge-date">
                            <?= $data['date'] ?>
                        </span>
                        <?php endif ?>
                        <?php if ($data['badge']): ?>
                            <span class="promo__content-badge badge-finish">
                            <?= $data['badge'] ?>
                        </span>
                        <?php endif ?>
                    </div>
                </div>

                <?php if($data['image']): ?>
                    <div class="promo__img">
                        <img src="/uf/images/source/<?= $data['image'] ?>" alt="">
                    </div>
                <?php endif; ?>

                <?php
                    App\Layout\Components\Common\PromoPriceCallback\Layout::draw([
                        'title' => $data['promo_block-title'],
                        'subtitle' => $data['promo_block-subtitle'],
                        'link_tg' => $data['promo_block-link_tg'],
                        'path' => $data['promo_block-path'],
                        'price' => $data['promo_block-price'],
                        'price-through' => $data['promo_block-price-through'],
                        'link-wt' => $data['link-wt'],
                    ]);
                ?>

                <div class="promo__content">
                    <?php if($data['title']): ?>
                        <h2 class="promo__content--title">
                            <?= $data['title'] ?>
                        </h2>
                    <?php endif; ?>
                    <?php if($items): ?>
                        <div class="promo__content--description">
                            <?php foreach ($items as $i): ?>
                                <div class="promo__content--description-title">
                                    <?= $i['title'] ?>
                                </div>
                                <?= $i['toc'] ?>
                                <?= $i['content'] ?>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                    <?php if($data['personal-title'] || $data['personal-list']): ?>
                        <div class="promo__personal">
                            <?php if($data['personal-title']): ?>
                                <h3 class="promo__personal--title">
                                    <?= $data['personal-title'] ?>
                                    <span>
                                        <?= $data['personal-title-accent'] ?>
                                    </span>
                                </h3>
                            <?php endif; ?>
                            <?php if($data['personal-list']): ?>
                                <div class="promo__personal--list">
                                    <?= $data['personal-list'] ?>
                                </div>
                            <?php endif; ?>
                            <?php if($data['personal-text']): ?>
                                <div class="promo__personal--text">
                                    <?= $data['personal-text'] ?>
                                </div>
                            <?php endif; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
            <div class="promo__rightside">
                <?php if($data['title']): ?>
                    <h2 class="promo__title mob-hidden">
                        <?= $data['title'] ?>
                    </h2>
                <?php endif; ?>
                <div class="promo__content--badges mob-hidden">
                    <?php if ($data['date']): ?>
                        <span class="promo__content-badge badge-date">
                            <?= $data['date'] ?>
                        </span>
                    <?php endif ?>
                    <?php if ($data['badge']): ?>
                        <span class="promo__content-badge promo__badge">
                            <?= $data['badge'] ?>
                        </span>
                    <?php endif ?>
                </div>
                <?php
                    App\Layout\Components\Common\PromoPriceCallback\Layout::draw([
                        'title' => $data['promo_block-title'],
                        'subtitle' => $data['promo_block-subtitle'],
                        'link_tg' => $data['promo_block-link_tg'],
                        'path' => $data['promo_block-path'],
                        'price' => $data['promo_block-price'],
                        'price-through' => $data['promo_block-price-through'],
                        'link-wt' => $data['link-wt'],
                    ]);
                ?>
            </div>
        </div>
    </div>
</section>
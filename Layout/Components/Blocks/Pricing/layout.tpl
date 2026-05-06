<?php
/** @var array $data */

$percent = json_decode($data['percents'], true)['v'];
$cards = json_decode($data['cards'], true)['v'];
?>

<?php if (!empty($data['title'])): ?>
<section class="pricing">
    <div class="pricing__container wrapper">
        <h2 class="pricing__title">
            <span><?= $data['title'] ?></span>
            <span class="pricing__title-accent"><?= $data['title_accent'] ?></span>
        </h2>

        <div class="pricing__content">
            <div class="pricing__params">
                <img src="<?= $data['img'] ?>" alt="">
                <div class="pricing__text">
                    <h3 class="pricing__subtitle"><?= $data['desc'] ?></h3>
                    <ul class="pricing__list">
                        <?php foreach ($percent as $p):
                            App\Layout\Components\Common\PercentItem\Layout::draw([
                                'percent' => $p['percent'],
                                'title' => $p['title'],
                            ]);
                        endforeach ?>
                    </ul>
                </div>

            </div>

            <div class="pricing__info">
                <ul class="pricing__cards">
                    <?php foreach ($cards as $c):
                        App\Layout\Components\Common\PricingCard\Layout::draw([
                            'title' => $c['title'],
                            'text' => $c['text'],
                        ]);
                    endforeach ?>
                </ul>

                <div class="pricing__graph">
                    <h3 class="pricing__subtitle"><?= $data['subtitle'] ?></h3>
                    <img src="<?= $data['graph_s'] ?>" data-fancybox="graph_s" alt="" draggable="false">
                </div>
            </div>
        </div>
    </div>
</section>
<?php endif; ?>

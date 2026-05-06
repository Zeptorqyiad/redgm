<?php
/** @var array $data */

$list = json_decode($data['list'], true)['v'];

?>

<?php if (!empty($data['title'])): ?>
<section class="season">
    <div class="season__container wrapper">
        <h2 class="season__title">
            <span><?= $data['title'] ?></span>
            <span class="season__title-accent"><?= $data['title_accent'] ?></span>
        </h2>
        <div class="season__content">
            <div class="season__wrapper">

                <p class="season__desc">
                    <?= $data['desc'] ?>
                </p>
                <div class="season__graph">
                    <img src="<?= $data['graph_l'] ?>" data-fancybox="graph_l" alt="" draggable="false">
                    <h3 class="season__subtitle">
                        <?= $data['graph_caption'] ?>
                    </h3>
                    <div class="season__text">
                        <?= $data['season_text'] ?>
                    </div>

                </div>
            </div>

            <ul class="season__list">
                <?php foreach ($list as $i):
                    App\Layout\Components\Common\SeasonCard\Layout::draw([
                        'title' => $i['title'],
                        'text' => $i['text'],
                    ]);
                endforeach ?>
            </ul>
        </div>

    </div>
</section>
<?php endif; ?>
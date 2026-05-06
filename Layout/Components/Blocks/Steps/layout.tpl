<?php
/** @var array $data */

$cards = json_decode($data['cards'], true)['v'];

?>

<?php if (!empty($cards)): ?>
    <section class="steps">
        <div class="steps__container wrapper">
            <h2 class="steps__title">
                <span><?= $data['title'] ?></span>
                <span class="steps__title-accent"><?= $data['title_accent'] ?></span>
            </h2>

            <ul class="steps__list">
                <?php foreach ($cards as $i):
                    App\Layout\Components\Common\StepsCard\Layout::draw([
                        'title' => $i['title'],
                        'text' => $i['text'],
                        'img' => $i['img'],
                    ]);
                endforeach ?>
            </ul>
        </div>
    </section>
<?php endif; ?>
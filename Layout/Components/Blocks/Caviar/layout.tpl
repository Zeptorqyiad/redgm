<?php
/** @var array $data */

?>

<section class="caviar" id="caviar">
    <div class="caviar__container wrapper">
        <h2 class="caviar__title">
            <span><?= $data['title'] ?></span>
            <span class="caviar__title-accent"><?= $data['titleAccent'] ?></span>
        </h2>
        <div class="caviar__content">
            <div class="caviar__img">
                <img src="<?= $data['img'] ?>">
            </div>
            <ul class="caviar__list">
                <?php
                foreach ($data['caviarCards'] as $card) {
                    App\Layout\Components\Common\CaviarCard\Layout::draw([
                        'img' => $card['img'],
                        'title' => $card['title'],
                        'text' => $card['text'],
                    ]);
                }
                ?>
            </ul>
        </div>

    </div>
</section>
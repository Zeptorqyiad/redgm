<?php
/** @var array $data */

?>

<section class="vendors">
    <div class="vendors__container wrapper">

        <h2 class="vendors__title">
            <span><?= $data['title'] ?></span>
            <span class="vendors__title-accent"><?= $data['titleAccent'] ?></span>
        </h2>

        <div class="vendors__content">
            <div class="vendors__info">
                <p class="vendors__descr">
                    <?= $data['descr'] ?>
                </p>

                <ul class="vendors__list">
                    <?php
                    foreach ($data['vendorsCards'] as $card) {
                        App\Layout\Components\Common\VendorsCard\Layout::draw([
                            'img' => $card['img'],
                            'title' => $card['title'],
                            'text' => $card['text'],
                        ]);
                    }
                    ?>
                </ul>

                <div class="vendors__caption">
                    <?php
                    foreach ($data['vendorsTexts'] as $text): ?>
                        <span class="vendors__caption-text"><?= $text['captionF'] ?></span>
                        <span class="vendors__caption-accent"><?= $text['captionAccentF'] ?></span>
                        <span class="vendors__caption-text"><?= $text['captionS'] ?></span>
                        <span class="vendors__caption-accent"><?= $text['captionAccentS'] ?></span>
                        <span class="vendors__caption-text"><?= $text['captionT'] ?></span>
                    <?php
                    endforeach ?>
                </div>
            </div>

            <div class="vendors__logos">
                <h3 class="vendors__logos-title">
                    <?= $data['logosTitle'] ?>
                </h3>

                <ul class="vendors__logos-list">
                    <?php
                    foreach ($data['vendorsLogos'] as $card) {
                        App\Layout\Components\Common\VendorsLogo\Layout::draw([
                            'img' => $card['img'],
                        ]);
                    }
                    ?>
                </ul>

                <p class="vendors__logos-caption"><?= $data['logosCaption'] ?></p>
            </div>
        </div>

    </div>
</section>

<?php
/** @var array $data */

?>

<section class="advantages-list <?= $data["class_name"] ?>" id="<?= $data["sectionId"] ?>">
    <div class="advantages-list__container wrapper">
        <h2 class="advantages-list__title">
            <span><?= $data["advantagesListTitle"] ?></span>
            <?php
            if ($data['accent']): ?>
                <span class="advantages-list__title-accent"><?= $data["advantagesListTitleAccent"] ?></span>
            <?php
            endif; ?>
        </h2>

        <ul class="advantages-list__list">
            <?php
            foreach ($data['advantagesList'] as $advantagesItem) {
                App\Layout\Components\Common\AdvantagesCard\Layout::draw([
                    'class_name' => 'advantages__card',
                    'title' => $advantagesItem['title'],
                    'text' => $advantagesItem['text'],
                    'img' => $advantagesItem['img'],
                ]);
            }
            ?>
        </ul>
        <h3 class="advantages-list__subtitle">
            «Красный жемчуг» - Ваш икорный сомелье и надежный поставщик
            для вашего бизнесе
        </h3>
    </div>
</section>

<?php
/** @var array $data */

?>

<section class="delivery-advantages">
    <div class="delivery-advantages__container wrapper">
        <h2 class="delivery-advantages__title">
            <span> <?= $data['title'] ?> </span>
            <span class="delivery-advantages__title-accent"> <?= $data['titleAccent'] ?> </span>
        </h2>
        <ul class="delivery-advantages__blocks">
            <li class="delivery-advantages__block delivery-advantages__first">
                <?php
                foreach ($data['firstBlock'] as $block): ?>
                    <div class="delivery-advantages__text delivery-advantages__text-f">
                        <h3 class="delivery-advantages__subtitle"><?= $block['title'] ?></h3>
                        <p><?= $block['textFirst'] ?></p>
                        <p><?= $block['textSecond'] ?></p>
                    </div>
                    <div class="delivery-advantages__imgs">
                        <img src="<?= $block['imgFirst'] ?>">
                        <img src="<?= $block['imgSecond'] ?>">
                    </div>
                <?php
                endforeach ?>
            </li>

            <li class="delivery-advantages__block delivery-advantages__second">
                <?php
                foreach ($data['secondBlock'] as $block): ?>
                    <div class="delivery-advantages__left">
                        <div class="delivery-advantages__text">
                            <h3 class="delivery-advantages__subtitle"><?= $block['title'] ?></h3>
                            <p><?= $block['textFirst'] ?></p>
                            <p><?= $block['textSecond'] ?></p>

                        </div>
                        <img class="delivery-advantages__img" src="<?= $block['imgFirst'] ?>">
                    </div>

                    <div class="delivery-advantages__right">
                        <img src="<?= $block['imgSecond'] ?>">
                    </div>
                <?php
                endforeach ?>
            </li>

            <li class="delivery-advantages__block delivery-advantages__third">
                <?php
                foreach ($data['thirdBlock'] as $block): ?>
                    <div class="delivery-advantages__text  delivery-advantages__text-f">
                        <h3 class="delivery-advantages__subtitle"><?= $block['title'] ?></h3>
                        <p><?= $block['textFirst'] ?></p>
                        <p><?= $block['textSecond'] ?></p>
                    </div>
                    <div class="delivery-advantages__imgs">
                        <img src="<?= $block['imgFirst'] ?>">
                        <img src="<?= $block['imgSecond'] ?>">
                    </div>
                <?php
                endforeach ?>
            </li>

            <li class="delivery-advantages__block delivery-advantages__fourth">
                <?php
                foreach ($data['fourthBlock'] as $block): ?>
                    <div class="delivery-advantages__left">
                        <div class="delivery-advantages__text">
                            <h3 class="delivery-advantages__subtitle"><?= $block['title'] ?></h3>
                            <p><?= $block['textFirst'] ?></p>
                            <p><?= $block['textSecond'] ?></p>

                        </div>
                        <img class="delivery-advantages__img" src="<?= $block['imgFirst'] ?>">
                    </div>

                    <div class="delivery-advantages__right">
                        <img src="<?= $block['imgSecond'] ?>">
                    </div>
                <?php
                endforeach ?>
            </li>

        </ul>
    </div>
</section>
<?php
/** @var array $data */

?>

<div class="process-block">
    <div class="process-block__top">
        <span class="process-block__num"><?= $data['num'] ?></span>
        <h3 class="process-block__title">
            <?= $data['title'] ?>
        </h3>
    </div>

    <div class="process-block__text">
        <?= $data['text'] ?>
    </div>
</div>
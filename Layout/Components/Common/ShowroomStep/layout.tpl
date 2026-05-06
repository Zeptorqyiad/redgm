<?php
/** @var array $data */

?>

<li class="showroom-step">
    <p class="showroom-step__num">
        <span class="showroom-step__num-accent"><?= $data['accent'] ?></span>
        <span class="showroom-step__num-common">/<?= $data['num'] ?></span>
    </p>
    <p class="showroom-step__text">
        <?= $data['text'] ?>
    </p>
</li>
<?php
/** @var array $data */

?>

<li class="types-item">
    <?php
    if ($data['icon']): ?>
        <img class="types-item__icon" src="<?= $data['icon'] ?>" alt="">
    <?php
    endif; ?>
    <h3 class="types-item__title"><?= $data['title'] ?></h3>
    <div class="types-item__text"><?= $data['text'] ?></div>
</li>

<?php
/** @var array $data */

?>

<li class="partners__item partners-item" <?= $data['class_name'] ?>>
    <img src="<?= $data['img'] ?>">
    <div class="partners-item__info">
        <p><?= $data['text'] ?></p>
    </div>
</li>

<?php
/** @var array $data */

?>
<?php if ($data['title'] || $data['text']): ?>
    <li class="steps-card steps-card-text">
        <h3 class="steps-card__title"><?= $data['title'] ?></h3>
        <div class="steps-card__text"><?= $data['text'] ?></div>
    </li>
<?php endif; ?>
<?php if ($data['img']): ?>
    <li class="steps-card steps-card-img">
        <img src="<?= $data['img'] ?>" alt="">
    </li>
<?php endif; ?>

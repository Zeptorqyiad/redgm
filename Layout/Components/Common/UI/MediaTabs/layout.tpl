<?php
/** @var array $data */

?>

<a href="<?= $data['link'] ?>" class="media-tab <?= $data['className'] ?>">
    <?php if($data['icon']): ?>
        <img src="/uf/files/<?= $data['icon'] ?>" alt="">
    <?php endif; ?>
    <?php if($data['svg']): ?>
        <?= $data['svg'] ?>
    <?php endif; ?>
    <span class="media-tab__badge">
        <?= $data['text'] ?>
    </span>
    <div class="media-tab__views">
        <?= $data['value'] ?>
    </div>
</a>

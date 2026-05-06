<?php
/** @var array $data */

?>

<li class="banner__category">
    <a href="<?= $data['path'] ?>" class="banner__category--link" draggable="false">
        <img src="/uf/images/source/<?= $data['photo'] ?>" alt="" draggable="false">

        <div class="banner__category--title">
            <?= $data['name'] ?>
        </div>
    </a>
</li>
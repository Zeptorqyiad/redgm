<?php
/** @var array $data */

?>

<li class="other-product-category">
    <div class="other-product-category__ls">
        <a href="<?= '/' . $data['items']->path . '/' ?>"
            class="other-product-category__ls--title">
            <?= $data['items']->name ?>
            <?= renderIcon('arrow-up-right') ?>
        </a>
        <div class="other-product-category__ls--subcategory">
            <?php foreach ($data['items']->subcategories as $sub): ?>
                <a href="<?= '/' . $sub->path . '/' ?>">
                    <?= $sub->name ?>
                </a>
            <?php endforeach; ?>
        </div>
    </div>
    <div class="other-product-category__rs">
        <?php if ($data['items']->min_img): ?>
            <img src="/uf/images/source/<?= $data['items']->min_img ?>" alt="">
        <?php endif; ?>
    </div>
</li>

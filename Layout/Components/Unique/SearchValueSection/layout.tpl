<?php
/** @var array $data */
?>

<div class="search-value">
    <div class="search-value__container wrapper">
        <h2 class="search-value__title">
            По запросу: <?= $data['value'] ?>
        </h2>
        <?php if ($data['result']): ?>
            <div class="search-value__result">
                найдено <?= $data['result'] ?> товара
            </div>
        <?php endif; ?>
    </div>
</div>
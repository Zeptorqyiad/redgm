<?php
/** @var array $data */

$badgeClasses = [
    'product-badge',
    "product-badge-{$data['color']}",
    $data['className'] ?? ''
];
?>

<div class="<?= implode(' ', $badgeClasses) ?>">
    <span class="product-badge__text">
        <?= $data['text'] ?>
    </span>
</div>
<?php
/** @var array $data */

$buttonClasses = [
    'link-new',
    $data['className'] ?? ''
];
?>

<a class="<?= implode(' ', $buttonClasses) ?>" <?= buildAttrs($data['attributes'] ?? []) ?>>
    <?php if ($data['text']): ?>
        <span>
            <?= $data['text'] ?>
        </span>
    <?php else: ?>
        тестовая ссылка
    <?php endif; ?>
</a>

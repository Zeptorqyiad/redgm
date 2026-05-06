<?php
/** @var array $data */

$style = $data['style'] ?? 'primary';
$size = $data['size'] ?? 'smaller';
$theme = $data['theme'] ?? 'default';
$active = $data['active'] ?? false;
$additionalClass = $data['additional_class'] ?? '';
$iconLeft = $data['icon_left'] ?? null;
$text = $data['text'] ?? '';
$textBold = $data['text_bold'] ?? false;
$badge = $data['badge'] ?? null;
$iconRight = $data['icon_right'] ?? null;
$attributes = $data['attributes'] ?? [];
$link = $data['link'] ?? null;

$cn = 'tab tab_style-' . $style;
$cn .= ' tab_size-' . $size;
$cn .= ' tab_theme-' . $theme;

if ($active) {
    $cn .= ' tab_active';
}

$cn .= ' ' . $additionalClass;

$attributesString = '';
foreach ($attributes as $key => $value) {
    $attributesString .= ' ' . $key . '=' . htmlspecialchars(json_encode($value), ENT_QUOTES);
}

$tag = $link ? 'a' : 'div';
$hrefAttr = $link ? ' href="' . htmlspecialchars($link, ENT_QUOTES) . '"' : '';
?>
<<?= $tag ?> class="<?= $cn ?>"<?= $attributesString ?><?= $hrefAttr ?> draggable="false">
<?php if ($iconLeft): ?>
    <span class="tab__icon tab__icon_left">
        <svg viewBox="0 0 24 24">
            <use xlink:href="/assets/icons/svg-defs.svg#<?= $iconLeft ?>"></use>
        </svg>
    </span>
<?php endif; ?>
<span class="tab__text">
        <?php if ($textBold): ?>
            <strong><?= $text ?></strong>
        <?php else: ?>
            <?= $text ?>
        <?php endif; ?>
    </span>
<?php if ($badge): ?>
    <div class="tab__badge">
        <?php App\Layout\Components\Common\UI\Budge\Layout::draw($badge); ?>
    </div>
<?php endif; ?>
<?php if ($iconRight): ?>
    <span class="tab__icon tab__icon_right">
        <svg viewBox="0 0 24 24">
            <use xlink:href="/assets/icons/svg-defs.svg#<?= $iconRight ?>"></use>
        </svg>
    </span>
<?php endif; ?>
</<?= $tag ?>>
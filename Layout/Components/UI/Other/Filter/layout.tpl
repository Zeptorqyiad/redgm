<?php
/** @var array $data */

$filterClasses = [
    'filter',
    "filter-type_{$data['type']}",
    $data['className'] ?? ''
];

$arr = [];
$arrType = '';

if(isset($data['data']['checkbox'])):
    $arr = $data['data']['checkbox'];
    $arrType = 'checkbox';
endif;

if(isset($data['data']['radio'])):
    $arr = $data['data']['radio'];
    $arrType = 'radio';
endif;
?>

<?php if ($data['type'] === 'category'): ?>
    <div class="<?= implode(' ', $filterClasses) ?>" <?= buildAttrs($data['attributes'] ?? []) ?>
         data-filter-group="<?= $data['groupName'] ?>">
        <h3 class="filter__title"><?= $data['data']['title'] ?></h3>
        <?php if (isset($data['data']['imgCategories'])): ?>
            <div class="filter__subcategories-wrap">
                <div class="filter__subcategories">
                    <?php foreach ($data['data']['imgCategories'] as $i): {
                        App\Layout\Components\UI\Core\TabImage\Layout::drawTabImage(
                            className: 'js--item-more',
                            text: $i['text'],
                            link: $i['link'],
                            image: $i['image'] ? '/uf/images/source/'.$i['image'] : '',
                            style: $i['style'] ?? App\Layout\Components\UI\Core\TabImage\TabImageStyle::Secondary,
                            size: $i['size'] ?? App\Layout\Components\UI\Core\TabImage\TabImageSize::Small,
                        );
                    } ?>
                    <?php endforeach; ?>
                </div>
                <button class="filter__button-more" type="button">Показать все</button>
            </div>
        <?php endif; ?>
        <?php if (isset($data['data']['categories'])): ?>
            <div class="filter__content">
                <div class="filter__subcategories">
                    <?php
                    foreach ($data['data']['categories'] as $c):
                        App\Layout\Components\UI\Core\TabImage\Layout::drawTabImage(
                            className: 'tab-cat js--item-more',
                            text: $c['text'],
                            link: $c['link'],
                            image: $c['image'] ? '/uf/images/source/'.$c['image'] : '',
                            style: $c['style'] ?? App\Layout\Components\UI\Core\TabImage\TabImageStyle::Secondary,
                            size: $c['size'] ?? App\Layout\Components\UI\Core\TabImage\TabImageSize::Small,
                        );
                    endforeach;
                    ?>
                </div>
                <button class="filter__button-more" type="button">Показать все</button>
            </div>
        <?php endif; ?>
    </div>

<?php elseif ($data['type'] === 'field-select'): ?>
    <div class="<?= implode(' ', $filterClasses) ?> " <?= buildAttrs($data['attributes'] ?? []) ?>
         data-filter-group="<?= $data['groupName'] ?>">

        <div class="filter__top_mobile">
            <span class="filter__title"><?= $data['title'] ?></span>
            <?php if(!empty($arr) && count($arr) > 5):
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'filter__button-all js--show-subfilter',
                    text: 'Все',
                    icon: 'chevron-right',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                    iconPos: \App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right,
                );
            endif; ?>
        </div>
    </div>

<?php elseif ($data['type'] === 'switch'): ?>
    <fieldset class="<?= implode(' ', $filterClasses) ?> " <?= buildAttrs($data['attributes'] ?? []) ?>
              data-filter-group="<?= $data['groupName'] ?>">
        <?php foreach ($data['data']['switches'] as $s): ?>
            <?php App\Layout\Components\UI\Core\ToggleSwitch\Layout::drawToggle(
                text: $s['text'],
                tooltip: $s['tooltip'] ?? '',
                size: $s['size'] ?? App\Layout\Components\UI\Core\ToggleSwitch\ToggleSize::Small,
                position: $s['position'] ?? App\Layout\Components\UI\Core\ToggleSwitch\TogglePosition::Left,
                attributes: $s['attributes'] ?? [],
            ); ?>
        <?php endforeach; ?>
    </fieldset>

<?php elseif ($data['type'] === 'range'): ?>
    <div class="<?= implode(' ', $filterClasses) ?> " <?= buildAttrs($data['attributes'] ?? []) ?>
         data-filter-group="<?= $data['groupName'] ?>">
        <div class="filter__top">
            <span class="filter__title"><?= $data['title'] ?></span>
            <button class="filter__button-reset" type="button" data-reset-group="<?= $data['groupName'] ?>">
                сбросить
            </button>
            <?= renderIcon('chevron-up-sm', ' filter__button-hide') ?>
        </div>
    </div>

<?php elseif ($data['type'] === 'tag-list'): ?>
    <div class="<?= implode(' ', $filterClasses) ?> " <?= buildAttrs($data['attributes'] ?? []) ?>
         data-filter-group="<?= $data['groupName'] ?>">
        <div class="filter__top">
            <h5 class="filter__title"><?= $data['title'] ?></h5>
            <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'filter__tags-more',
                text: 'Все',
                icon: 'chevron-right-sm',
                style: $data['data']['style'] ?? App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                size: $data['data']['size'] ?? App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::ExtraSmall,
                iconPos: App\Layout\Components\UI\Core\Buttons\Button\ButtonIconPos::Right
            ); ?>
        </div>
        <fieldset>
            <?php foreach ($data['data']['tags'] as $t): ?>
                <?php
                App\Layout\Components\UI\Core\Chip\Layout::drawChip(
                    text: $t['text'],
                    attributes: [
                        'name' => $t['name'],
                        'id' => $t['id'],
                        'value' => $t['value'],
                    ] + ($t['checked'] ? ['checked' => 'checked'] : []));
                ?>
            <?php endforeach; ?>
        </fieldset>
    </div>
<?php endif; ?>

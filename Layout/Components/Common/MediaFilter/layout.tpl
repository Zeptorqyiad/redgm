<?php
/** @var array $data */
$totalCount = App\Extensions\Blog\Model\BlogCategory::getTotalCount();
$cats = App\Extensions\Blog\Model\BlogCategory::findAdv()->all();
?>

<div class="<?= $data['className'] ?>">
    <?php
    App\Layout\Components\Common\UI\MediaTabs\Layout::draw([
        'className' => !$data['cats'] ? 'active' : '',
        'text' => 'Все категории',
        'link' => '/media/',
        'value' => $totalCount,
    ]);

    foreach ($cats as $cat) {
        if ($cat->getCount() != 0) {
            App\Layout\Components\Common\UI\MediaTabs\Layout::draw([
                'className' => $data['cats'] == $cat->bc_id ? 'active' : '',
                'text' => $cat->name,
                'icon' => $cat->icon,
                'value' => $cat->getCount(),
                'link' => '/media/?c=' . $cat->bc_id,
            ]);
        }
    }
    ?>
</div>

<?php
/** @var array $content */

$c = $content->loadFrom('/');

$q = App\Extensions\Promotion\Model\Promotion::findAdv();
$pag = $_REQUEST['page'] ?? 0;
$count = $q
    ->select('count(*)')
    ->fetchScalar();
$items = $q
    ->select('*')
    ->limit('20 offset ' . ($pag * 20))
    ->orderBy('npp desc')
    ->where(['is_active' => 1])
    ->all();

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]);
?>

<main>
    <?php
        App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Common\FirstscreenImg\Layout::draw([
            'firstscreenTitle' => $content['params']['promotions_title'],
            'firstscreenDescr' => $content['params']['promotions_descr'],
            'titleClass' => 'promotions__title',
            'class_name' => 'promotions__fs',
        ]);

        if (!empty($items)) {
            App\Layout\Components\Blocks\Promotions\Layout::draw([
                'items' => $items,
            ]);
        }

        App\Layout\Components\Common\UI\Pagination\Layout::draw([
            'link' => '/promotions/',
            'page' => $pag,
            'hasPrev' => !!$pag,
            'pages' => ceil($count / 20),
            'hasNext' => $pag < ceil($count / 20) - 1,
            'className' => 'promotions-pagination'
        ]);

        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $content['params']['promos_map_title'],
            'mapDescr' => $content['params']['promos_map_descr'],
        ]);
        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
    ?>
</main>

<?php
    App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
    App\Layout\Components\Common\Footer\Layout::draw();
?>

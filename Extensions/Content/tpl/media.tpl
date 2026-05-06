<?php
/** @var array $content */

$q = App\Extensions\Blog\Model\Blog::findAdv()->where(['is_active' => 1]);
$c = $_REQUEST['c'] ?? 0;
if ($this->c) {
    $q->andWhere(['bc_id' => $this->c]);
}

$pag = $_REQUEST['page'] ?? 0;
$cards = $q->select('*')->limit('16 offset ' . ($pag * 16))->orderBy('npp DESC')->all();

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]);
?>

<main>
    <?php
    App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

    App\Layout\Components\Blocks\MediaContent\Layout::draw([
        'title' => $content['params']['media-content_title'],
        'subtitle' => $content['params']['media-content_subtitle'],
        'cards' => $cards,
        'cats' => $c,
    ]);
    App\Layout\Components\Common\Tapbar\Layout::draw();

    ?>
</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
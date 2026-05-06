<?php
/** @var array $data */
$q = App\Extensions\Blog\Model\Blog::findAdv()->where(['is_active' => 1]);
$c = $_REQUEST['c'] ?? 0;
if ($c) {
    $q->andWhere(['bc_id' => $c]);
}

?>

<div class="modal-filter" data-modal="categoryFilter">
    <div class="modal-filter__content" data-modal-content="categoryFilter">
        <?php
            App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
                'class_name' => 'modal-filter__close',
                'close' => 'categoryFilter',
                'style' => 'secondary'
            ]);

            App\Layout\Components\Common\MediaFilter\Layout::draw([
                'className' => 'modal-filter__content--category',
                'cats' => $c,
            ]);
        ?>
    </div>
    <div class="modal-filter__mask" data-modal="categoryFilter"></div>
</div>

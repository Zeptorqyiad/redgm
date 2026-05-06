<?php
/** @var array $data */

// ======== Вывод только главных категорий ======= //
$allCategories = $data['category'];
$mainCategories = array_filter($allCategories, function($c) {
    return $c->pid === null;
});
// =============================================== //

// ============= Вывод подкатегорий ============== //
foreach ($mainCategories as $main) {
    $main->subcategories = array_filter($allCategories, function($sub) use ($main) {
        return $sub->pid === $main->category_id;
    });
}
$data['main_categories'] = $mainCategories;
// =============================================== //

?>

<section class="other">
    <div class="other__container wrapper">
        <h2 class="other__title title">
            <?= $data['title'] ?>
        </h2>
        <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'style' => 'secondary',
                'text' => 'Вся продукция',
                'path' => '/catalog/',
                'class_name' => 'other__link link'
            ]);
        ?>
        <ul class="other__list list">
            <?php foreach ($data['main_categories'] as $main):
                App\Layout\Components\Catalog\ProductCategory\Layout::draw([
                    'items' => $main,
                ]);
            ?>
            <?php endforeach; ?>
        </ul>
    </div>
</section>

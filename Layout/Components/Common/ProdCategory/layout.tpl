<?php
/** @var array $data */

// ======== Вывод только главных категорий ======= //
$allCategories = $data['category'];
$mainCategories = array_filter($allCategories, function($c) {
    return $c->pid === null;
});

// ============= Вывод подкатегорий ============== //
foreach ($mainCategories as $main) {
    $main->subcategories = array_filter($allCategories, function($sub) use ($main) {
        return $sub->pid === $main->category_id;
    });
}
$data['main_categories'] = $mainCategories;

?>

<section class="prod-category">
    <div class="prod-category__container wrapper">
        <div class="prod-category__top">
            <div class="prod-category__top--ls">
                <h2 class="prod-category__title">
                    <?= $data["title"] ?>
                </h2>
                <div class="prod-category__subtitle">
                    <?= $data['subtitle'] ?>
                </div>
            </div>
            <div class="prod-category__top--rs">
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'prod-category__link',
                        text: 'Вся продукция',
                        link: '/catalog/',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    );
                ?>
            </div>
        </div>

        <div class="prod-category__list">
            <?php foreach ($data['main_categories'] as $main): ?>
                <li class="prod-category__item">

                    <?php if ($main->min_img): ?>
                        <a href="<?= $main->path . '/' ?>" class="prod-category__item_top">
                            <img src="/uf/images/source/<?= $main->min_img ?>"
                                 class="prod-category__item_top--image"
                                 alt=""
                                 draggable="false">
                        </a>
                    <?php endif; ?>

                    <div class="prod-category__item_bottom">

                        <?php if ($main->name): ?>
                            <a href="<?= $main->path . '/' ?>">
                                <h4 class="prod-category__item_bottom--title">
                                    <?= $main->name ?>
                                    <?= renderIcon('arrow-up-right') ?>
                                </h4>
                            </a>
                        <?php endif; ?>

                        <?php if ($main->subtitle): ?>
                            <span class="prod-category__item_bottom--text">
                                <?= $main->subtitle ?>
                            </span>
                        <?php endif; ?>

                        <?php if (!empty($main->subcategories)): ?>
                            <?php
                                App\Layout\Components\Common\Separator\Layout::draw([
                                    'className' => 'lighter margin-null',
                                ]);
                            ?>
                            <div class="prod-category__item_bottom--pid">
                                <?php foreach ($main->subcategories as $sub): ?>
                                    <a href="<?= $sub->path . '/' ?>">
                                        <?= $sub->name ?>
                                    </a>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                    </div>
                </li>
            <?php endforeach; ?>
        </div>
    </div>
</section>

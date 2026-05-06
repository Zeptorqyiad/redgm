<?php
/** @var array $data */

$blog = App\Extensions\Blog\Model\Blog::findAdv();
$pag = $_REQUEST['page'] ?? 0;
$count = $blog->select('count(*)')->fetchScalar();

$requestUri = $_SERVER['REQUEST_URI'];

?>

<section class="media-content">
    <div class="media-content__container wrapper">
        <div class="media-content__header">
            <?php
                if (strpos($requestUri, '/media/?c=') !== false):
                    $categoryId = $_GET['c'];
                    $n = $data['cards'][0]
                ?>
                    <h2 class="media-content__header--title">
                        <?= $n->category->media_title ?>
                    </h2>
                    <div class="media-content__header--subtitle">
                        <?= $n->category->media_text ?>
                    </div>
                <?php elseif (preg_match('#/media/$#', $requestUri)): ?>
                    <h2 class="media-content__header--title">
                        <?= $data['title'] ?>
                    </h2>
                    <div class="media-content__header--subtitle">
                        <?= $data['subtitle'] ?>
                    </div>
                <?php endif; ?>

            <?php
                App\Layout\Components\Common\Separator\Layout::draw([
                    'className' => 'light',
                ]);
            ?>
        </div>

        <div class="media-content__section">
            <?php
            App\Layout\Components\Common\UI\Button\Layout::draw([
                'class_name' => 'modal-filter__btn button full-btn popup-link',
                'style' => 'white',
                'text' => 'Все категории',
                'modal' => 'categoryFilter',
                'type' => 'button',
                'icon-filter' => true,
            ]);

            App\Layout\Components\Common\MediaFilter\Layout::draw([
                'className' => 'media-content__tabs',
                'cats' => $data['cats'],
            ]);
            ?>

            <div class="media-content__article">
                <?php
                App\Layout\Components\Common\UI\Pagination\Layout::draw([
                    'pages' => ceil($count / 16),
                    'page' => $pag,
                    'hasPrev' => $pag > 0,
                    'hasNext' => ($pag + 1) < ceil($count / 16),
                    'link' => '/media/',
                    'cb' => 'loadPage',
                ])
                ?>

                <ul class="media-content__list">
                    <?php foreach ($data['cards'] as $item):?>
                        <li class="media-content__item">
                            <?php
                            $cat = $item->category->name;
                            App\Layout\Components\Common\BlogCard\Layout::draw([
                                'id' => $item->blog_id,
                                'badge' => $cat,
                                'title' => $item->name,
                                'text' => $item->short,
                                'photo' => $item->photo,
                                'date' => $item->date,
                                'path' => '/media/' . $item->alias . '/',
                                'likes' => $item->likes,
                                'views' => $item->views,
                                'video_h' => $item->video_horizontal,
                                'video_v' => $item->video_vertical,
                                'link_active' => $item->link_active,
                                'video' => $item->video,
                            ]);
                            ?>
                        </li>
                    <?php endforeach; ?>
                </ul>
            </div>
        </div>
    </div>
</section>

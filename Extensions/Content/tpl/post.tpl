<?php
/** @var array $content */

$c = $content->loadFrom('/');

$q = App\Extensions\Blog\Model\Blog::findAdv();
$items = $q->select('*')->limit(15)->orderBy('date desc')->all();

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

<main>
    <?php
    \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

    if (!empty($this->post->video_horizontal) || !empty($this->post->video_vertical) || !empty($this->post->video)) {
        App\Layout\Components\Common\VideoContent\Layout::draw([
            'title' => $this->post->name,
            'description' => $this->post->short,
            'content' => $this->post->content,
            'video_h' => $this->post->video_horizontal,
            'video_v' => $this->post->video_vertical,
            'date' => $this->post->date,
            'views' => $this->post->views,
            'video' => $this->post->video,
        ]);
    } else {
        App\Layout\Components\Other\Post\Layout::draw([
            'title' => $this->post->name,
            'description' => $this->post->short,
            'image' => $this->post->photo_big,
            'date' => $this->post->date,
            'views' => $this->post->views,
            'content' => $this->post->content,
        ]);
    }

    if (empty($this->post->video_horizontal) && empty($this->post->video_vertical) && empty($this->post->video)) {
        App\Layout\Components\Common\Wholesale\Layout::draw([
            'wholesale' => self::getTableFrom('wholesale', $c),
            'class' => 'wholesale__main',
            'wholesaleTitle' => $c['params']['wholesale_title'],
            'wholesaleDescrFirst' => $c['params']['wholesale_descr_first'],
            'wholesaleDescrSecond' => $c['params']['wholesale_descr_second'],
            'wholesaleImg' => '/uf/images/source/' . $c['params']['wholesale_img']
        ]);
    }

    App\Layout\Components\Blocks\MainBlogSlider\Layout::draw([
        'mainSliderTitle' => 'Другие Новости и статьи',
        'items' => $items,
    ]);

    if (empty($this->post->video_horizontal) && empty($this->post->video_vertical)) {
        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $c['params']['map_title'],
            'mapDescr' => $c['params']['map_descr'],
        ]);
    }

    App\Layout\Components\Common\Tapbar\Layout::draw();
    App\Layout\Components\Other\Notification\Layout::draw();
    App\Layout\Components\Other\Cookie\Layout::draw();
    ?>
</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
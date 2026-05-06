<?php
/** @var object $content */

use App\Extensions\Vacancy\Model\Vacancy;

$index = $content->loadFrom('/');
$q = App\Extensions\Blog\Model\Blog::findAdv();
$items = $q->select('*')->limit(15)->orderBy('date desc')->all();
$vacancy = Vacancy::findAdv()->select('*')->all();
?>

<?php App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

<main>
    <?php
    App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

    App\Layout\Components\Blocks\Vacancy\Fs\Layout::draw([
        'title' => $content['short'] ?? '',
        'text' => $content['text'] ?? '',
        'cards' => self::getTableFrom('vacancy_fs_cards', $content),
        'images' => self::getTableFrom('vacancy_fs_images', $content),
        'tg_text' => $content['params']['vacancy_fs_tg_text'] ?? '',
        'tg' => $content['params']['vacancy_fs_tg'] ?? '',
        'tg_bot' => $content['params']['vacancy_fs_tg_bot'] ?? ''
    ]);

    App\Layout\Components\Blocks\Vacancy\Main\Layout::draw([
        'title' => $content['params']['vacancy_main_title'] ?? '',
        'b_title' => $content['params']['vacancy_main_b_title'] ?? '',
        'b_text' => $content['params']['vacancy_main_b_text'] ?? '',
        'link_hh' => $content['params']['vacancy_main_link_hh'] ?? '',
        'link_tg' => $content['params']['vacancy_main_link_tg'] ?? '',
        'b_empty_title' => $content['params']['vacancy_main_b_empty_title'] ?? '',
        'b_empty_text' => $content['params']['vacancy_main_b_empty_text'] ?? '',
        'cards' => $vacancy
    ]);

    App\Layout\Components\Common\About\Layout::draw([
        'aboutList' => self::getTableFrom('aboutList', $index),
        'mainAboutTitle' => $index['params']['main_about_title'],
        'mainAboutTitleAccent' => $index['params']['main_about_title_accent'],
        'mainAboutDescrFirst' => $index['params']['main_about_descr_first'],
        'mainAboutDescrSecond' => $index['params']['main_about_descr_second'],
        'mainAboutDescrSec' => $index['params']['main_about_descr_sec'],
        'aboutImg' => '/uf/images/source/' . $index['params']['about_img'],
        'aboutNum' => $index['params']['about_num'],
        'aboutText' => $index['params']['about_text'],
        'class' => 'about__main'
    ]);

    App\Layout\Components\Blocks\MainBlogSlider\Layout::draw([
        'mainSliderTitle' => $index['params']['main_slider_title'],
        'items' => $items,
    ]);

    App\Layout\Components\Common\Seo\Layout::draw([
        'seo1-title' => $content['params']['vacancy_seo_title_first'],
        'seo1-desc' => $content['params']['vacancy_seo_descr_first'],
        'seo2-title' => $content['params']['vacancy_seo_title_second'],
        'seo2-desc' => $content['params']['vacancy_seo_descr_second'],
    ]);

    App\Layout\Components\Common\Tapbar\Layout::draw();
    App\Layout\Components\Other\Cookie\Layout::draw();
    ?>
</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>


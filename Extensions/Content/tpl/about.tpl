<?php

$index = $content->loadFrom('/');
$aboutNumCards = self::getTableFrom('aboutNumCards', $content);
$aboutNumCard = self::getTableFrom('aboutNumCard', $content);
$partnersCards = self::getTableFrom('partners_cards', $index);
$progressCards = self::getTableFrom('progress_cards', $content);
$directorsCards = self::getTableFrom('directors_cards', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

<main>
    <?php
    \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

    App\Layout\Components\Common\FirstscreenImg\Layout::draw([
        'firstscreenTitleAccent' => $content['params']['about_firstscreen_title_accent'],
        'firstscreenTitle' => $content['params']['about_firstscreen_title'],
        'firstscreenCaption' => $content['params']['about_firstscreen_caption'],
        'firstscreenDescr' => $content['params']['about_firstscreen_descr'],
        'firstscreenImg' => '/uf/images/source/' . $content['params']['about_firstscreen_img'],
        'anchor' => 'true',
        'button' => true,
        'anchorPath' => '/about/#about',
        'img' => true,
        'class_name' => 'firstscreen-img__about'
    ]);

    App\Layout\Components\Blocks\AboutUniq\Layout::draw([
        'aboutTitleAccent' => $content['params']['about_num_title_accent'],
        'aboutTitle' => $content['params']['about_num_title'],
        'aboutNumCards' => $aboutNumCards,
        'aboutNumCard' => $aboutNumCard,
        'aboutUniqNum' => $content['params']['about_num_uniq_title'],
        'aboutUniqText' => $content['params']['about_num_uniq_text'],
        'aboutUniqImg' => '/uf/images/source/' . $content['params']['about_num_uniq_img'],

    ]);

    App\Layout\Components\Common\Mission\Layout::draw([
        'missionTitle' => $index['params']['about_mission_title'],
        'missionTitleAccent' => $index['params']['about_mission_title_accent'],
        'missionInfo' => $index['params']['about_mission_text'],
        'missionImg' => '/uf/images/source/' . $index['params']['about_mission_img'],
        'missionDescr' => $index['params']['about_mission_descr'],
    ]);

    App\Layout\Components\Blocks\Presentation\Layout::draw([
        'titleAccent' => $content['params']['video_title_accent'],
        'title' => $content['params']['video_title'],
        'textFirst' => $content['params']['video_text_f'],
        'textSec' => $content['params']['video_text_s'],
        'video' => '/uf/files/' . $content['params']['video'],
    ]);

    App\Layout\Components\Blocks\ProgressSlider\Layout::draw([
        'progressSliderTitleAccent' => $content['params']['progress_slider_title_accent'],
        'progressSliderTitle' => $content['params']['progress_slider_title'],
        'progressSliderDescr' => $content['params']['progress_slider_descr'],
        'progressCards' => $progressCards,

    ]);

    App\Layout\Components\Common\Partners\Layout::draw([
        'partnersTitle' => $index['params']['partners_title'],
        'partnersCards' => $partnersCards,
    ]);

    App\Layout\Components\Common\Advantages\Layout::draw([
        'advantagesTitle' => $index['params']['main_advantages_title'],
        'advantagesTitleAccent' => $index['params']['main_advantages_title_accent'],
        'advantagesSubtitleFirst' => $index['params']['main_advantages_title_first'],
        'advantagesDescrFirst' => $index['params']['main_advantages_descr_first'],
        'advantagesSubtitleSecond' => $index['params']['main_advantages_title_second'],
        'advantagesDescrSecond' => $index['params']['main_advantages_descr_second'],
        'advantagesDescrSecondS' => $index['params']['main_advantages_descr_second_s'],
        'advantagesSubtitleThird' => $index['params']['main_advantages_title_third'],
        'advantagesDescrThird' => $index['params']['main_advantages_descr_third'],
        'advantagesSubtitleFourth' => $index['params']['main_advantages_title_fourth'],
        'advantagesDescrFourth' => $index['params']['main_advantages_descr_fourth'],
        'advantagesImgFirst' => '/uf/images/source/' . $index['params']['advantages_img_first'],
        'advantagesImgSecond' => '/uf/images/source/' . $index['params']['advantages_img_second'],
        'advantagesImgThird' => '/uf/images/source/' . $index['params']['advantages_img_third'],
        'advantagesImgFourth' => '/uf/images/source/' . $index['params']['advantages_img_fourth'],
        'advantagesImgFifth' => '/uf/images/source/' . $index['params']['advantages_img_fifth'],
        'advantagesImgSixth' => '/uf/images/source/' . $index['params']['advantages_img_sixth'],
        'advantagesImgSeventh' => '/uf/images/source/' . $index['params']['advantages_img_seventh'],
        'textFirst' => $index['params']['text_first'],
        'textSecond' => $index['params']['text_second'],
        'textThird' => $index['params']['text_third'],
        'textFourth' => $index['params']['text_fourth'],
    ]);

    App\Layout\Components\Common\FormBlock\Layout::draw([
        'mapTitle' => $index['params']['map_title'],
        'mapDescr' => $index['params']['map_descr'],
    ]);

    App\Layout\Components\Common\Seo\Layout::draw([
        'seo1-title' => $content['params']['about_seo_title_first'],
        'seo1-desc' => $content['params']['about_seo_descr_first'],
        'seo2-title' => $content['params']['about_seo_title_second'],
        'seo2-desc' => $content['params']['about_seo_descr_second'],
    ]);
    App\Layout\Components\Common\Tapbar\Layout::draw();
    App\Layout\Components\Other\Cookie\Layout::draw();
    ?>

</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>


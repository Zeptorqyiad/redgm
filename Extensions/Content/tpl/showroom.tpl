<?php

$index = $content->loadFrom('/');

$advantagesList = self::getTableFrom('showroom_advantages', $content);
$showroomCards = self::getTableFrom('showroom_slides', $content);
$steps = self::getTableFrom('showroom_steps', $content);
$stockCards = self::getTableFrom('stock_cards', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

    <main>
        <?php
        \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Common\FirstscreenImg\Layout::draw([
            'link' => true,
            'firstscreenTitleAccent' => $content['params']['showroom_firstscreen_title_accent'],
            'firstscreenTitle' => $content['params']['showroom_firstscreen_title'],
            'firstscreenCaption' => $content['params']['showroom_firstscreen_caption'],
            'firstscreenDescr' => $content['params']['showroom_firstscreen_descr'],
            'firstscreenImg' => '/uf/images/source/' . $content['params']['showroom_firstscreen_img'],
            'titleClass' => 'showroom__title',
            'anchor' => true,
            'anchorPath' => '/showroom/#showroom-advantages',
            'img' => true
        ]);

        App\Layout\Components\Common\AdvantagesList\Layout::draw([
            'class_name' => 'showroom__advantages',
            'sectionId' => 'showroom-advantages',
            'advantagesListTitle' => $content['params']['showroom_adv_title'],
            'advantagesList' => $advantagesList,
        ]);

        App\Layout\Components\Blocks\ShowroomMission\Layout::draw([
            'srMissionTitleAccent' => $content['params']['showroom_mission_title_accent'],
            'srMissionTitle' => $content['params']['showroom_mission_title'],
            'srMissionImg' => '/uf/images/source/' . $content['params']['showroom_mission_img'],
        ]);

        App\Layout\Components\Blocks\ShowroomSlider\Layout::draw([
            'showroomSliderTitle' => $content['params']['showroom_slider_title'],
            'showroomCards' => $showroomCards,
        ]);

        App\Layout\Components\Blocks\ShowroomMap\Layout::draw([
            'showroomMapTitle' => $content['params']['showroom_map_title'],
            'showroomMapDescr' => $content['params']['showroom_map_descr'],
            'showroomFrame' => $content['params']['showroom_map_frame'],
            'steps' => $steps,
        ]);

        App\Layout\Components\Blocks\Stock\Layout::draw([
            'stockTitleAccent' => $content['params']['stock_title_accent'],
            'stockTitle' => $content['params']['stock_title'],
            'stockCards' => $stockCards,
            'stockText' => $content['params']['stock_text'],
            'stockImg' => '/uf/images/source/' . $content['params']['stock_img'],
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>
    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
<?php

$index = $content->loadFrom('/');
$advantagesList = self::getTableFrom('delivery_advantages', $content);
$qtyList = self::getTableFrom('qty_list', $index);
$qtySlides = self::getTableFrom('qty_slides', $index);
$faqList = self::getTableFrom('faq_list', $index);
$dispositionList = self::getTableFrom('disposition_list', $content);
$regionsCards = self::getTableFrom('regions_cards', $index);

$firstBlock = self::getTableFrom('first_block', $content);
$secondBlock = self::getTableFrom('sec_block', $content);
$thirdBlock = self::getTableFrom('third_block', $content);
$fourthBlock = self::getTableFrom('fourth_block', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

    <main>
        <?php
        \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Common\FirstscreenImg\Layout::draw([
            'class_name' => 'firstscreen-img__delivery',
            'firstscreenTitleAccent' => $content['params']['delivery_firstscreen_title_accent'],
            'firstscreenTitle' => $content['params']['delivery_firstscreen_title'],
            'firstscreenCaption' => $content['params']['delivery_firstscreen_caption'],
            'firstscreenDescr' => $content['params']['delivery_firstscreen_descr'],
            'firstscreenImg' => '/uf/images/source/' . $content['params']['delivery_firstscreen_img'],
            'img' => true,
            'button' => true,
            'anchor' => 'true',
            'anchorPath' => '/delivery/#delivery-adv',
        ]);

        App\Layout\Components\Common\AdvantagesList\Layout::draw([
            'accent' => true,
            'class_name' => 'advantages-list__delivery',
            'advantagesListTitle' => $content['params']['delivery_advantages_list_title'],
            'advantagesListTitleAccent' => $content['params']['delivery_advantages_title_accent'],
            'advantagesList' => $advantagesList,
            'sectionId' => 'delivery-adv'
        ]);

        App\Layout\Components\Blocks\DeliveryAdvantages\Layout::draw([
            'title' => $content['params']['delivery_adv_title'],
            'titleAccent' => $content['params']['delivery_adv_title_accent'],
            'firstBlock' => $firstBlock,
            'secondBlock' => $secondBlock,
            'thirdBlock' => $thirdBlock,
            'fourthBlock' => $fourthBlock,
        ]);

        App\Layout\Components\Blocks\Disposition\Layout::draw([
            'title' => $content['params']['disposition_title'],
            'descr' => $content['params']['disposition_descr'],
            'dispositionList' => $dispositionList,
        ]);

        App\Layout\Components\Common\Quality\Layout::draw([
            'qualityTitle' => $index['params']['quality_title'],
            'qualityTitleAccent' => $index['params']['quality_title_accent'],
            'qualityDescr' => $index['params']['quality_descr'],
            'qtyList' => $qtyList,
            'qtySlides' => $qtySlides,
        ]);

        App\Layout\Components\Common\Regions\Layout::draw([
            'regionsTitle' => $index['params']['regions_title'],
            'regionsTitleAccent' => $index['params']['regions_title_accent'],
            'regionsDescr' => $index['params']['regions_descr'],
            'regionsCards' => $regionsCards,
            'map' => '/uf/images/source/' . $index['params']['regions_map'],
        ]);

        App\Layout\Components\Common\Showroom\Layout::draw([
            'titleAccent' => $index['params']['showroom_title_accent'],
            'title' => $index['params']['showroom_title'],
            'descr' => $index['params']['showroom_descr'],
            'showroomSlides' => self::getTableFrom('delivery_sr_slides', $index),
        ]);

        App\Layout\Components\Common\Mission\Layout::draw([
            'missionTitle' => $index['params']['about_mission_title'],
            'missionTitleAccent' => $index['params']['about_mission_title_accent'],
            'missionInfo' => $index['params']['about_mission_text'],
            'missionImg' => '/uf/images/source/' . $index['params']['about_mission_img'],
            'missionDescr' => $index['params']['about_mission_descr'],
        ]);

        App\Layout\Components\Common\Partners\Layout::draw([
            'partnersTitle' => $index['params']['partners_title'],
            'partnersCards' => self::getTableFrom('partners_cards', $index),
        ]);

        App\Layout\Components\Common\Faq\Layout::draw([
            'faqTitle' => $index['params']['faq_title'],
            'faqDescr' => $index['params']['faq_descr'],
            'faqList' => $faqList,
        ]);

        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $index['params']['map_title'],
            'mapDescr' => $index['params']['map_descr'],
        ]);

        App\Layout\Components\Common\Seo\Layout::draw([
            'seo1-title' => $content['params']['delivery_seo_title_first'],
            'seo1-desc' => $content['params']['delivery_seo_descr_first'],
            'seo2-title' => $content['params']['delivery_seo_title_second'],
            'seo2-desc' => $content['params']['delivery_seo_descr_second'],
        ]);
        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>
    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
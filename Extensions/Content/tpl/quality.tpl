<?php

$index = $content->loadFrom('/');
$qtyList = self::getTableFrom('qty_list', $index);
$qtySlides = self::getTableFrom('qty_slides', $index);
$faqList = self::getTableFrom('faq_list', $index);
$regionsCards = self::getTableFrom('regions_cards', $index);
$partnersCards = self::getTableFrom('partners_cards', $index);
$caviarCards = self::getTableFrom('caviar_cards', $content);
$vendorsCards = self::getTableFrom('vendors_cards', $content);
$vendorsTexts = self::getTableFrom('vendors_texts', $content);
$vendorsLogos = self::getTableFrom('vendors_logos', $content);
$processSlides = self::getTableFrom('process_slides', $content);
$processSlidesM = self::getTableFrom('process_slides', $content);
$processList = self::getTableFrom('process_tabs', $content);
$processTabs = self::getTableFrom('process_tabs', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

    <main>
        <?php
        \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Common\FirstscreenImg\Layout::draw([
            'button' => true,
            'class_name' => 'firstscreen-img__qty ',
            'firstscreenTitleAccent' => $content['params']['qty_firstscreen_title_accent'],
            'firstscreenTitle' => $content['params']['qty_firstscreen_title'],
            'firstscreenCaption' => $content['params']['qty_firstscreen_caption'],
            'firstscreenDescr' => $content['params']['qty_firstscreen_descr'],
            'firstscreenImg' => '/uf/images/source/' . $content['params']['qty_firstscreen_img'],
            'anchor' => true,
            'anchorPath' => '/quality/#caviar',
            'img' => true
        ]);

        App\Layout\Components\Blocks\Caviar\Layout::draw([
            'title' => $content['params']['caviar_title'],
            'titleAccent' => $content['params']['caviar_title_accent'],
            'img' => '/uf/images/source/' . $content['params']['caviar_title_img'],
            'caviarCards' => $caviarCards,
        ]);

        App\Layout\Components\Blocks\Vendors\Layout::draw([
            'title' => $content['params']['vendors_title'],
            'titleAccent' => $content['params']['vendors_title_accent'],
            'descr' => $content['params']['vendors_descr'],
            'vendorsCards' => $vendorsCards,
            'vendorsTexts' => $vendorsTexts,
            'vendorsLogos' => $vendorsLogos,
            'logosTitle' => $content['params']['logos_title'],
            'logosCaption' => $content['params']['logos_caption'],
        ]);

        App\Layout\Components\Common\Quality\Layout::draw([
            'qualityTitle' => $index['params']['quality_title'],
            'qualityTitleAccent' => $index['params']['quality_title_accent'],
            'qualityDescr' => $index['params']['quality_descr'],
            'qtyList' => $qtyList,
            'qtySlides' => $qtySlides,
        ]);

        App\Layout\Components\Blocks\Process\Layout::draw([
            'title' => $content['params']['process_title'],
            'titleAccent' => $content['params']['process_title_accent'],
            'descr' => $content['params']['process_descr'],
            'processSlides' => $processSlides,
            'processSlidesM' => $processSlidesM,
            'processList' => $processList,
            'processTabs' => $processTabs,
        ]);

        App\Layout\Components\Common\Regions\Layout::draw([
            'regionsTitle' => $index['params']['regions_title'],
            'regionsTitleAccent' => $index['params']['regions_title_accent'],
            'regionsDescr' => $index['params']['regions_descr'],
            'regionsCards' => $regionsCards,
            'map' => '/uf/images/source/' . $index['params']['regions_map'],
        ]);

//        App\Layout\Components\Common\Mission\Layout::draw([
//            'missionTitle' => $index['params']['about_mission_title'],
//            'missionTitleAccent' => $index['params']['about_mission_title_accent'],
//            'missionInfo' => $index['params']['about_mission_text'],
//            'missionImg' => '/uf/images/source/' . $index['params']['about_mission_img'],
//            'missionDescr' => $index['params']['about_mission_descr'],
//        ]);

        App\Layout\Components\Common\Partners\Layout::draw([
            'partnersTitle' => $index['params']['partners_title'],
            'partnersCards' => $partnersCards,
        ]);

        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $index['params']['map_title'],
            'mapDescr' => $index['params']['map_descr'],
        ]);

        App\Layout\Components\Common\Seo\Layout::draw([
            'seoTitleFirst' => $content['params']['qty_seo_title_first'],
            'seoDescrFirst' => $content['params']['qty_seo_descr_first'],
            'seoTitleSecond' => $content['params']['qty_seo_title_second'],
            'seoDescrSecond' => $content['params']['qty_seo_descr_second'],
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>
    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
<?php

$index = $content->loadFrom('/');
$regionsCards = self::getTableFrom('regions_cards', $index);
//$contactsCards = self::getTableFrom('contacts_cards', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>
    <main>
        <?php
        App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        $q = App\Extensions\Contact\Model\Contact::findAdv();

        $cards = $q->select('*')->all();

        App\Layout\Components\Common\Firstscreen\Layout::draw([
            'fsTitle' => $content['params']['contacts_title'],
            'fsDescr' => $content['params']['contacts_descr'],
        ]);

        App\Layout\Components\Blocks\Contacts\Layout::draw([
            'contactsSubtitle' => $content['params']['contacts_subtitle'],
            'contactsDescr' => $content['params']['contacts_text'],
            'mscStorageImg' => '/uf/images/source/' . $content['params']['storage_card_img'],
            'mscShowroomImg' => '/uf/images/source/' . $content['params']['showroom_card_img'],
            'spbImg' => '/uf/images/source/' . $content['params']['spb_card_img'],
            'linkName' => $content['params']['link_name'],
            'cards' => $cards,
        ]);

        App\Layout\Components\Common\Regions\Layout::draw([
            'regionsTitle' => $index['params']['regions_title'],
            'regionsTitleAccent' => $index['params']['regions_title_accent'],
            'regionsDescr' => $index['params']['regions_descr'],
            'regionsCards' => $regionsCards,
            'map' => '/uf/images/source/' . $index['params']['regions_map'],
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>

    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
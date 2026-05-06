<?php

$policyBlocks = self::getTableFrom('policy_blocks', $content);

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

<main>
    <?php
    \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

    App\Layout\Components\Other\Policy\Layout::draw([
        'policyTitle' => $content['params']['policy_title'],
        'policyBlocks' => $policyBlocks,
    ]);
    App\Layout\Components\Other\Cookie\Layout::draw();
    ?>
</main>
<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw([
    'class_name' => 'footer__bottom-padding'
]);
?>

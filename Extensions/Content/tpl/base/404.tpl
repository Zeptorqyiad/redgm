<?php

App\Layout\Components\Common\Header\Layout::draw();

App\Layout\Components\Other\NotFound\Layout::draw();

?>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw([
    'main' => true
]);
App\Layout\Components\Common\Footer\Layout::draw([
    'class_name' => 'footer__bottom-padding'
]);
?>
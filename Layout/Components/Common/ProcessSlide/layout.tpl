<?php
/** @var array $data */

?>

<div class="process-slide">
    <img src="<?= $data['img'] ?>">
    <?php
    App\Layout\Components\Common\AboutInfo\Layout::draw([
        'class' => 'process-slide__info',
        'text' => $data['text'],
    ]);
    ?>
</div>

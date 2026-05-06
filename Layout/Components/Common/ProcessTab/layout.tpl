<?php
/** @var array $data */

?>

<div class="<?= $data["class_name"] ?> process-tab">
    <button class="process-tab__top">
        <span class="process-tab__num"><?= $data['num'] ?></span>
        <p class="process-tab__title"> <?= $data['title'] ?> </p>
        <div class="process-tab__toggle">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                <path d="M6 9L12 15L18 9" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
        </div>
    </button>
    <div class="process-tab__body">
        <div class="process-tab__text">
            <?= $data['text'] ?>
        </div>
    </div>
</div>
<?php
/** @var array $data */

?>

<section class="policy">
    <div class="policy__container wrapper">
        <h1 class="policy__title">
            <?= $data['policyTitle'] ?>
        </h1>
        <?php
        foreach ($data['policyBlocks'] as $policyBlock): ?>
            <div class="policy__block">
                <h2 class="policy__subtitle"><?= $policyBlock['subtitle'] ?></h2>
                <div class="policy__text">
                    <?= $policyBlock['text'] ?>
                </div>

            </div>
        <?php
        endforeach; ?>

    </div>
</section>



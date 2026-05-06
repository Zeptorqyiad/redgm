<?php
/** @var array $data */

?>

<?php if ($data['seo1-title'] || $data['seo1-desc'] || $data['seo2-title'] || $data['seo2-desc']): ?>
    <section class="seo">
        <div class="seo__container wrapper">
            <div class="seo__block">
                <h2 class="seo__title">
                    <?= $data['seo1-title'] ?>
                </h2>
                <div class="seo__descr">
                    <?= $data['seo1-desc'] ?>
                </div>
            </div>

            <div class="seo__block">
                <h2 class="seo__title">
                    <?= $data['seo2-title'] ?>
                </h2>
                <div class="seo__descr">
                    <?= $data['seo2-desc'] ?>
                </div>
            </div>
        </div>
    </section>
<?php endif; ?>
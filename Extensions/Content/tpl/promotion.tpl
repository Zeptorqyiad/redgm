<?php
/** @var array $content */

$c = $content->loadFrom('/');

$q = App\Extensions\Promotion\Model\Promotion::findAdv()->where(['is_active' => 1]);
$itemsPromo = $q->select('*')->limit(15)->orderBy('npp desc')->all();

App\Layout\Components\Common\Header\Layout::draw([
    'main' => true,
]); ?>

    <main>
        <?php
        \App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        App\Layout\Components\Other\Promo\Layout::draw([
            'title' => $this->promotion->name,
            'description' => $this->promotion->short,
            'image' => $this->promotion->photo_big,
            'date' => $this->promotion->date,
            'badge' => $this->promotion->badge,
            'subtitle' => $this->promotion->content,
            'personal-title' => $this->promotion->pr_pers_title,
            'personal-title-accent' => $this->promotion->pr_pers_title_accent,
            'personal-list' => $this->promotion->pr_pers_list,
            'personal-text' => $this->promotion->pr_pers_text,
            'promo_block-title' => $this->promotion->pr_block_title,
            'promo_block-subtitle' => $this->promotion->pr_block_subtitle,
            'promo_block-price' => $this->promotion->pr_block_price,
            'promo_block-price-through' => $this->promotion->pr_block_price_through,
//            'promo_block-path' => $this->promotion->pr_block_path,
            'promo_block-path' => '/catalog/krevetki/krevetki-cistye/',
            'promo_block-link_tg' => $this->promotion->pr_block_link_tg,
            'link-wt' => $this->promotion->link_wt,
        ]);

        App\Layout\Components\Blocks\PromotionsSlider\Layout::draw([
            'badge' => $this->promotion->badge,
            'title' => $content['params']['promotion-slider_title'],
            'items' => $itemsPromo,
        ]);

        if (!empty($this->promotion->goods_link_tg)) {
            App\Layout\Components\Common\GoodsPricing\Layout::draw([
                'title' => $c['params']['goods-pricing-title'],
                'ls-title' => $c['params']['goods-pricing_ls-title'],
                'ls-subtitle' => $c['params']['goods-pricing_ls-subtitle'],
                'ls-items' => self::getTableFrom('goods-pricing_ls-items', $c),
                'ls-image' => $c['params']['goods-pricing_ls-image'],
                'rs-title' => $c['params']['goods-pricing_rs-title'],
                'rs-subtitle' => $c['params']['goods-pricing_rs-subtitle'],
                'rs-items' => self::getTableFrom('goods-pricing_rs-items', $c),
                'rs-image' => $c['params']['goods-pricing_rs-image'],
                'tg-link' => $this->promotion->goods_link_tg,
            ]);
        }

        App\Layout\Components\Blocks\PromoDescription\Layout::draw([
            'title' => $this->promotion->section_descr_title,
            'subtitle' => $this->promotion->section_descr_text,
            'image' => $this->promotion->section_descr_img,
        ]);

        App\Layout\Components\Blocks\PromoAdvantages\Layout::draw([
            'title' => $this->promotion->section_adv_title,
            'subtitle' => $this->promotion->section_adv_subtitle,
            'items' => $this->promotion->section_adv_items,
        ]);

        App\Layout\Components\Common\WholesalePromo\Layout::draw([
            'title' => $this->promotion->wholesale_title,
            'first-text' => $this->promotion->wholesale_f_text,
            'second-text' => $this->promotion->wholesale_s_text,
            'image' => $this->promotion->wholesale_img,
        ]);

        App\Layout\Components\Blocks\PromoDiscount\Layout::draw([
            'title' => $this->promotion->discount_title,
            'subtitle' => $this->promotion->discount_subtitle,
            'items' => $this->promotion->discount_items,
            'link' => $this->promotion->pr_block_link_tg,
        ]);

        App\Layout\Components\Blocks\PromoAbout\Layout::draw([
            'title' => $this->promotion->pr_about_title,
            'subtitle' => $this->promotion->pr_about_subtitle,
            'items' => $this->promotion->pr_about_items,
        ]);

        App\Layout\Components\Blocks\PromoForm\Layout::draw([
            'className' => 'promo-form',
            'title' => $this->promotion->form_title,
            'subtitle' => $this->promotion->form_subtitle,
            'rs-title' => $this->promotion->form_rs_title,
            'items' => $this->promotion->form_rs_items,
            'rs-text' => $this->promotion->form_rs_text,
            'image' => $this->promotion->form_rs_img,
            'link_tg' => $this->promotion->pr_block_link_tg,
            'link-wt' => $this->promotion->link_wt,
        ]);

        App\Layout\Components\Common\Faq\Layout::draw([
            'className' => 'promo-faq',
            'title' => $c['params']['faq_title'],
            'description' => $c['params']['faq_descr'],
            'items' => $this->promotion->pr_faq_list,
        ]);

        App\Layout\Components\Common\Seo\Layout::draw([
            'seo1-title' => $this->promotion->pr_seo_f_title,
            'seo1-desc' => $this->promotion->pr_seo_f_descr,
            'seo2-title' => $this->promotion->pr_seo_s_title,
            'seo2-desc' => $this->promotion->pr_seo_s_descr,
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>
    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw(['main' => true]);
App\Layout\Components\Common\Footer\Layout::draw();
?>
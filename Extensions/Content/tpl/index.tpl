<?php
/** @var array $content */

use App\Extensions\Site\Catalog\Model\CatalogSliders;
use App\Extensions\Product\Model\Product;
use App\Extensions\Product\Model\ProductCategory;

$blog = App\Extensions\Blog\Model\Blog::findAdv();
$items = $blog->select('*')->limit(15)->orderBy('date desc')->all();
$promo = App\Extensions\Promotion\Model\Promotion::findAdv();
$itemsPromo = $promo->select('*')->limit(15)->orderBy('npp desc')->all();
$ps = App\Extensions\Promotion\Model\PromoSettings::findOne([]);

$prod = Product::findAdv()->where(['is_active' => 1])->limit(10)->all();
$cat = ProductCategory::findAdv()->where(['is_active' => 1])->all();
$cs = CatalogSliders::findAdv()->where(['is_active' => 1])->all();

App\Layout\Components\Common\Header\Layout::draw();
?>

<main>
    <?php
    App\Layout\Components\Blocks\FirstscreenMain\Layout::draw([
        'titleTexts' => self::getTableFrom('title_texts', $content),
        'titleTextsMob' => self::getTableFrom('title_texts_mob', $content),
        'firstscreenMainDescr' => $content['params']['firstscreen_descr'],
        'firstscreenF' => self::getTableFrom('firstscreen_f', $content),
        'firstscreenS' => self::getTableFrom('firstscreen_s', $content),
        'firstscreenT' => self::getTableFrom('firstscreen_t', $content),
        'tabs' => self::getTableFrom('firstscreen_tabs', $content)
    ]);

    App\Layout\Components\Common\GoodsPricing\Layout::draw([
        'title' => $content['params']['goods-pricing-title'],
        'ls-title' => $content['params']['goods-pricing_ls-title'],
        'ls-subtitle' => $content['params']['goods-pricing_ls-subtitle'],
        'ls-items' => self::getTableFrom('goods-pricing_ls-items', $content),
        'ls-image' => $content['params']['goods-pricing_ls-image'],
        'rs-title' => $content['params']['goods-pricing_rs-title'],
        'rs-subtitle' => $content['params']['goods-pricing_rs-subtitle'],
        'rs-items' => self::getTableFrom('goods-pricing_rs-items', $content),
        'rs-image' => $content['params']['goods-pricing_rs-image'],
        'tg-link' => $content['params']['goods-pricing_rs-link'],
    ]);

    if ($ps->toggle) {
        App\Layout\Components\Blocks\PromoMobile\Layout::draw([
            'img' => '/uf/images/source/' . $ps->img,
            'title' => $ps->text,
            'path' => $ps->link,
        ]);
    }

    App\Layout\Components\Common\AdvantagesList\Layout::draw([
        'accent' => true,
        'advantagesListTitle' => $content['params']['advantages_list_title'],
        'advantagesListTitleAccent' => $content['params']['advantages_list_title_accent'],
        'advantagesList' => self::getTableFrom('advantages_list', $content),
    ]);

    if ($ps->toggle) {
        App\Layout\Components\Blocks\PromotionsSlider\Layout::draw([
            'title' => $content['params']['promo_title'],
            'items' => $itemsPromo,
        ]);
    }

    App\Layout\Components\Common\ProdCategory\Layout::draw([
        'title' => $content['params']['main_catalog_title'],
        'subtitle' => $content['params']['catalog_subtitle'],
        'category' => $cat,
    ]);

    App\Layout\Components\Catalog\ProductsSlider\Layout::draw([
        'slider' => $cs,
        'products' => $prod
    ]);

    App\Layout\Components\Common\About\Layout::draw([
        'aboutList' => self::getTableFrom('aboutList', $content),
        'mainAboutTitle' => $content['params']['main_about_title'],
        'mainAboutTitleAccent' => $content['params']['main_about_title_accent'],
        'mainAboutDescrFirst' => $content['params']['main_about_descr_first'],
        'mainAboutDescrSecond' => $content['params']['main_about_descr_second'],
        'mainAboutDescrSec' => $content['params']['main_about_descr_sec'],
        'aboutImg' => '/uf/images/source/' . $content['params']['about_img'],
        'aboutNum' => $content['params']['about_num'],
        'aboutText' => $content['params']['about_text'],
        'class' => 'about__main'
    ]);

    App\Layout\Components\Common\Wholesale\Layout::draw([
        'wholesale' => self::getTableFrom('wholesale', $content),
        'class' => 'wholesale__main',
        'wholesaleTitle' => $content['params']['wholesale_title'],
        'wholesaleDescrFirst' => $content['params']['wholesale_descr_first'],
        'wholesaleDescrSecond' => $content['params']['wholesale_descr_second'],
        'wholesaleImg' => '/uf/images/source/' . $content['params']['wholesale_img']
    ]);

    App\Layout\Components\Common\Advantages\Layout::draw([
        'advantagesTitle' => $content['params']['main_advantages_title'],
        'advantagesTitleAccent' => $content['params']['main_advantages_title_accent'],
        'advantagesSubtitleFirst' => $content['params']['main_advantages_title_first'],
        'advantagesDescrFirst' => $content['params']['main_advantages_descr_first'],
        'advantagesSubtitleSecond' => $content['params']['main_advantages_title_second'],
        'advantagesDescrSecond' => $content['params']['main_advantages_descr_second'],
        'advantagesDescrSecondS' => $content['params']['main_advantages_descr_second_s'],
        'advantagesSubtitleThird' => $content['params']['main_advantages_title_third'],
        'advantagesDescrThird' => $content['params']['main_advantages_descr_third'],
        'advantagesDescrThirdS' => $content['params']['main_advantages_descr_third_s'],
        'advantagesSubtitleFourth' => $content['params']['main_advantages_title_fourth'],
        'advantagesDescrFourth' => $content['params']['main_advantages_descr_fourth'],
        'advantagesImgFirst' => '/uf/images/source/' . $content['params']['advantages_img_first'],
        'advantagesImgSecond' => '/uf/images/source/' . $content['params']['advantages_img_second'],
        'advantagesImgThird' => '/uf/images/source/' . $content['params']['advantages_img_third'],
        'advantagesImgFourth' => '/uf/images/source/' . $content['params']['advantages_img_fourth'],
        'advantagesImgFifth' => '/uf/images/source/' . $content['params']['advantages_img_fifth'],
        'advantagesImgSixth' => '/uf/images/source/' . $content['params']['advantages_img_sixth'],
        'advantagesImgSeventh' => '/uf/images/source/' . $content['params']['advantages_img_seventh'],
        'textFirst' => $content['params']['text_first'],
        'textSecond' => $content['params']['text_second'],
        'textThird' => $content['params']['text_third'],
        'textFourth' => $content['params']['text_fourth'],
    ]);

    App\Layout\Components\Blocks\MainBlogSlider\Layout::draw([
        'mainSliderTitle' => $content['params']['main_slider_title'],
        'items' => $items,
    ]);

    App\Layout\Components\Common\Partners\Layout::draw([
        'partnersTitle' => $content['params']['partners_title'],
        'partnersCards' => self::getTableFrom('partners_cards', $content),
    ]);

    App\Layout\Components\Common\Faq\Layout::draw([
        'title' => $content['params']['faq_title'],
        'description' => $content['params']['faq_descr'],
        'faqList' => self::getTableFrom('faq_list', $content),
    ]);

    App\Layout\Components\Common\FormBlock\Layout::draw([
        'mapTitle' => $content['params']['map_title'],
        'mapDescr' => $content['params']['map_descr'],
        'class' => 'main-map__main',
    ]);

    App\Layout\Components\Common\Seo\Layout::draw([
        'seo1-title' => $content['params']['main_seo_title_first'],
        'seo1-desc' => $content['params']['main_seo_descr_first'],
        'seo2-title' => $content['params']['main_seo_title_second'],
        'seo2-desc' => $content['params']['main_seo_descr_second'],
    ]);
    App\Layout\Components\Common\Tapbar\Layout::draw();
    App\Layout\Components\Other\Cookie\Layout::draw();
    ?>
</main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw();
App\Layout\Components\Common\Footer\Layout::draw();

?>
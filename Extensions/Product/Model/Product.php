<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int product_id
 * @property int npp
 * @property string path
 * @property string alias
 * @property string name
 * @property string desc
 * @property string photo
 * @property text image_slider
 * @property string meta_title
 * @property string meta_de
 * @property string meta_kw
 * @property boolean is_new
 * @property boolean is_promo
 * @property string price
 * @property string price_base
 * @property string seo_title2
 * @property boolean is_of_the_day
 * @property text banner_descr
 * @property text banner_bull
 * @property text about_items
 * @property string about_base_title
 * @property text about_base_param
 * @property string about_sec_title
 * @property text about_sec_param
 * @property text about_files
 * @property string pricing_title
 * @property string pricing_title_accent
 * @property string pricing_image
 * @property text pricing_desc
 * @property text pricing_percents
 * @property text pricing_cards
 * @property string pricing_subtitle
 * @property string pricing_graph
 * @property string season_title
 * @property string season_title_accent
 * @property text season_desc
 * @property text season_list
 * @property string season_graph_l
 * @property string season_graph_caption
 * @property text season_text
 * @property string steps_title
 * @property string steps_title_accent
 * @property text steps_cards
 * @property string reorder_image
 * @property text reorder_text
 * @property string reorder_title_r
 * @property text reorder_description
 * @property text reorder_bull
 * @property boolean is_gift
 * @property text banner_video
 */
class Product extends ModelBase
{
    protected static $table = 'catalog_product';
    protected static $primaryKeyName = 'product_id';

    public function getSlider(): array
    {
        return json_decode($this->image_slider, true)['v'] ?? [];
    }
}
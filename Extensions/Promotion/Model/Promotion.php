<?php

namespace App\Extensions\Promotion\Model;

use Simflex\Core\ModelBase;

/**
 * @property int promotion_id
 * @property int npp
 * @property string name
 * @property string short
 * @property string date
 * @property string photo
 * @property string alias
 * @property string content
 * @property string photo_big
 * @property string badge
 * @property string pr_about_title
 * @property text pr_about_subtitle
 * @property text pr_about_items
 * @property string section_adv_title
 * @property text section_adv_subtitle
 * @property text section_adv_items
 * @property string section_descr_title
 * @property text section_descr_text
 * @property string section_descr_img
 * @property string discount_title
 * @property text discount_subtitle
 * @property text discount_items
 * @property text pr_faq_list
 * @property string form_title
 * @property text form_subtitle
 * @property string form_rs_title
 * @property text form_rs_items
 * @property text form_rs_text
 * @property string form_rs_img
 * @property string wholesale_title
 * @property text wholesale_f_text
 * @property text wholesale_s_text
 * @property string wholesale_img
 * @property text pr_subtitle
 * @property string pr_pers_title
 * @property string pr_pers_title_accent
 * @property text pr_pers_list
 * @property text pr_pers_text
 * @property string pr_block_title
 * @property text pr_block_subtitle
 * @property string pr_block_price
 * @property string pr_block_price_through
 * @property string pr_block_link_tg
 * @property string pr_block_path
 * @property string goods_link_tg
 * @property string pr_seo_f_title
 * @property text pr_seo_f_descr
 * @property string pr_seo_s_title
 * @property text pr_seo_s_descr
 * @property string meta_title
 * @property text meta_de
 * @property text meta_kw
 */
class Promotion extends ModelBase
{
    protected static $table = 'promotion';
    protected static $primaryKeyName = 'promotion_id';
}
<?php
namespace App\Extensions\Product\Model;

use App\Extensions\Blog\Model\Blog;
use App\Extensions\Blog\Model\text;
use Simflex\Core\ModelBase;

/**
 * @property int category_id
 * @property boolean is_active
 * @property int pid
 * @property int npp
 * @property string name
 * @property string name_2
 * @property text short
 * @property string alias
 * @property string path
 * @property string photo
 * @property string photo_large
 * @property int banner_enable
 * @property int is_sale
 * @property text seo
 * @property text seo2
 * @property string seo_title
 * @property string seo_title2
 * @property string meta_title2
 * @property text meta_desc
 * @property text meta_keywords
 * @property string subtitle
 * @property int is_on_home
 * @property text banners
 * @property string banner_title
 * @property string banner_accent_title
 * @property text banner_subtitle
 * @property string min_img
 */
class ProductCategory extends ModelBase
{
    protected static $table = 'catalog_category';
    protected static $primaryKeyName = 'category_id';

    public function getFullPath(): string
    {
      $path = trim($this->path, '/');
      if (strpos($path, 'catalog/') === 0) {
        $path = substr($path, strlen('catalog/'));
      }
      return $path;
    }

    public function getFullUrl(): string
    {
      $fullPath = $this->getFullPath();
      return '/catalog/' . ($fullPath ? $fullPath . '/' : '');
    }
}
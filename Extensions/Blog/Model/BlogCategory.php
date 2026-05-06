<?php
namespace App\Extensions\Blog\Model;

use Simflex\Core\ModelBase;

/**
 * @property int bc_id
 * @property int npp
 * @property string cat_name
 * @property string icon
 * @property string category_name
 * @property string media_title
 * @property text media_text
 */
class BlogCategory extends ModelBase
{
    protected static $table = 'blog_category';
    protected static $primaryKeyName = 'bc_id';

    public function getCount()
    {
        return Blog::findAdv()->where('bc_id = ' . $this->bc_id)->select('count(*)')->fetchScalar();
    }

    public static function getTotalCount()
    {
        return Blog::findAdv()->select('count(*)')->fetchScalar();
    }
}
<?php
namespace App\Extensions\Site\Catalog\Model;

use Simflex\Core\ModelBase;

/**
 * @property int catalog_sliders_id
 * @property int npp
 * @property string name
 * @property boolean is_active
 */
class CatalogSliders extends ModelBase
{
    protected static $table = 'catalog_sliders';
    protected static $primaryKeyName = 'catalog_sliders_id';
}
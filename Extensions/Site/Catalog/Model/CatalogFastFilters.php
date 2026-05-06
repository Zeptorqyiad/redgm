<?php
namespace App\Extensions\Site\Catalog\Model;

use Simflex\Core\ModelBase;

/**
 * @property int cb_id
 * @property int npp
 * @property string name
 * @property string badge_name
 * @property boolean is_active
 */
class CatalogFastFilters extends ModelBase
{
    protected static $table = 'catalog_badges';
    protected static $primaryKeyName = 'cb_id';
}
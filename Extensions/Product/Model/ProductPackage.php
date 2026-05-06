<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int package_id
 * @property int npp
 * @property string name
 * @property boolean is_active
 */
class ProductPackage extends ModelBase
{
    protected static $table = 'catalog_package';
    protected static $primaryKeyName = 'package_id';
}
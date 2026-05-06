<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int p2c_id
 * @property int package_id
 * @property int product_id

 */
class ProductPushToCardPackage extends ModelBase
{
    protected static $table = 'catalog_p2c_package';
    protected static $primaryKeyName = 'p2c_id';
}
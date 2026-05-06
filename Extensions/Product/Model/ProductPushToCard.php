<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int p2c_id
 * @property int category_id
 * @property int product_id

 */
class ProductPushToCard extends ModelBase
{
    protected static $table = 'catalog_p2c';
    protected static $primaryKeyName = 'p2c_id';
}
<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int weight_id
 * @property int npp
 * @property string name
 * @property boolean is_active
 */
class ProductWeight extends ModelBase
{
    protected static $table = 'catalog_weight';
    protected static $primaryKeyName = 'weight_id';
}
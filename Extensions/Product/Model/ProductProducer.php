<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int producer_id
 * @property int npp
 * @property string name
 * @property boolean is_active
 */
class ProductProducer extends ModelBase
{
    protected static $table = 'catalog_producer';
    protected static $primaryKeyName = 'producer_id';
}
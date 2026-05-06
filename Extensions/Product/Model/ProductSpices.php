<?php

namespace App\Extensions\Product\Model;

use Simflex\Core\ModelBase;

/**
 * @property int species_id
 * @property int npp
 * @property string name
 * @property boolean is_active
 */
class ProductSpices extends ModelBase
{
    protected static $table = 'catalog_species';
    protected static $primaryKeyName = 'species_id';
}
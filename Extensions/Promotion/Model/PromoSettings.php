<?php

namespace App\Extensions\Promotion\Model;

use Simflex\Core\ModelBase;

/**
 * @property int promo_settings_id
 * @property bool toggle
 * @property string img
 * @property string text
 * @property string link
 */

class PromoSettings extends ModelBase
{
    protected static $table = 'promo_settings';
    protected static $primaryKeyName = 'promo_settings_id';
}
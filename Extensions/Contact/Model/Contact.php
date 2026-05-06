<?php

namespace App\Extensions\Contact\Model;

use Simflex\Core\ModelBase;

/**
 * @property int contact_id
 * @property string title
 * @property string photo
 * @property string phone
 * @property string address
 */
class Contact extends ModelBase
{
    protected static $table = 'contact';
    protected static $primaryKeyName = 'contact_id';
}
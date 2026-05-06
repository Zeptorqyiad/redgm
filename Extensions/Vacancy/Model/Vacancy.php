<?php

namespace App\Extensions\Vacancy\Model;

use Simflex\Core\ModelBase;

/**
 * @property int vacancy_id
 * @property string title
 * @property string price
 * @property array badges
 * @property string photo
 * @property string phone
 * @property string address
 * @property string link
 */
class Vacancy extends ModelBase
{
    protected static $table = 'vacancy';
    protected static $primaryKeyName = 'vacancy_id';
}
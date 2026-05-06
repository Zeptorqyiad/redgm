<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('promo_common', function (Schema\Table $c) {
            $c->id('promo_id');
            $c->integer('npp');
        });
    }

    public function down(Schema $s)
    {
        $s->dropTable('promo_common');
    }
};
<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('contact', function (Schema\Table $n) {
            $n->text('card_id');
        });
    }

    public function down(Schema $s)
    {
        $s->table('contact', function (Schema\Table $n) {
            $n->dropColumns('card_id');
        });
    }
};
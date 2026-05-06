<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('product', function (Schema\Table $n) {
            $n->text('season_text');
        });
    }

    public function down(Schema $s)
    {
        $s->table('product', function (Schema\Table $n) {
            $n->dropColumns('season_text');
        });
    }
};
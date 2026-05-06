<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('blog', function(Schema\Table $v) {
            $v->integer('views')->setDefault(0);
        });

    }

    public function down(Schema $s)
    {
        $s->table('blog', function(Schema\Table $v) {
            $v->dropColumns('views');
        });
    }
};
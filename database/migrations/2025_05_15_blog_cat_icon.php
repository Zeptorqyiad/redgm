<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('blog_category', function (Schema\Table $c) {
            $c->text('icon');
        });
    }

    public function down(Schema $s)
    {
        $s->table('blog_category', function (Schema\Table $c) {
            $c->dropColumns('icon');
        });
    }
};
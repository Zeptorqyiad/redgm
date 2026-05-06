<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('blog_category', function (Schema\Table $c) {
            $c->string('media_title');
            $c->text('media_text');
        });
    }

    public function down(Schema $s)
    {
        $s->table('blog_category', function (Schema\Table $c) {
            $c->dropColumns(['media_title', 'media_text']);
        });
    }
};
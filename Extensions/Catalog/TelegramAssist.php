<?php
namespace App\Extensions\Catalog;

use Simflex\Core\Core;

class TelegramAssist
{
    protected $template;
    protected $data;
    protected $body;

    public function tpl(string $template, array $data = []): self
    {
        $this->template = $template;
        $this->data = $data;
        return $this;
    }

    public function content(string $data): self
    {
        $this->body = $data;
        return $this;
    }

    public static function fixMessage(string $in): string
    {
        return str_replace(
            ['_', '*', '[', ']', '(', ')', '~', '`', '>', '#', '+', '-', '=', '|', '{', '}', '.', '!'],
            [
                '\\_',
                '\\*',
                '\\[',
                '\\]',
                '\\(',
                '\\)',
                '\\~',
                '\\`',
                '\\>',
                '\\#',
                '\\+',
                '\\-',
                '\\=',
                '\\|',
                '\\{',
                '\\}',
                '\\.',
                '\\!'
            ],
            $in
        );
    }

    public function send(): bool
    {
        if (!$this->body) {
            $this->body = $this->runTemplate();
        }

        $md = $this->body;
        $ch = curl_init();

        curl_setopt(
            $ch,
            CURLOPT_URL,
            'https://api.telegram.org/bot' . Core::siteParam('form_tg_token') . '/sendMessage'
        );
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query([
            'chat_id' => Core::siteParam('form_tg_chat_id'),
            'parse_mode' => 'MarkdownV2',
            'text' => $md
        ]));

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        return !!curl_exec($ch);
    }

    protected function runTemplate()
    {
        ob_start();
        extract($this->data ?? []);
        include __DIR__ . '/tpl/mail/' . $this->template;
        return ob_get_clean();
    }
}
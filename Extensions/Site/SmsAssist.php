<?php
namespace App\Extensions\Site;

use Simflex\Core\Log;

class SmsAssist
{
    protected const API_URL = 'https://sms.ru/sms/sends';

    protected string $to;
    protected string $text;

    public static function to(string $to): self
    {
        $instance = new self();
        $instance->to = str_replace(['+', ' ', '-'], '', $to);
        return $instance;
    }

    public function text(string $text): self
    {
        $this->text = $text;
        return $this;
    }

    public function send(): bool
    {
        if (env('SMS_DISABLE')) {
            return true;
        }

        // do a get request to the API
        $query = http_build_query([
            'api_id' => env('SMS_API_ID'),
            'to' => $this->to,
            'msg' => $this->text,
            'json' => 1,
        ]);

        $ret = file_get_contents(self::API_URL . '?' . $query);
        Log::debug('sms send result: ' . $ret);
        return true;
    }
}
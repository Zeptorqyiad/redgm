<?php

namespace App\Extensions\Form\Component;

use App\Extensions\Catalog\MailAssist;
use App\Extensions\Content\Content;
use App\Plugins\ReCaptcha\ReCaptcha;
use Simflex\Core\ComponentBase;
use Simflex\Core\Container;
use Simflex\Core\Core;
use Simflex\Core\DB;

use Simflex\Core\Time;

class AjaxForm extends ComponentBase
{
    protected $errors = [];
    protected $data = [];

    protected function content()
    {
        $fake = $_REQUEST['last_name'] ?? '';
        if (trim($fake) != '') {
            // shrug
            exit(json_encode(['success' => true]));
        }

        if (!ReCaptcha::checkResponse()) {
            return json_encode(['success' => false]);
        }

        $name = $_REQUEST['name'] ?? '';
        $email = strtolower($_REQUEST['email'] ?? '');
        $volume = $_REQUEST['volume'] ?? '';
        $phone = $_REQUEST['phone'] ?? '';
        $from = $_REQUEST['from'] ?? '';
        $fromTitle = $_REQUEST['from_title'] ?? '';
        $city = $_REQUEST['city'] ?? '';
        $date = Time::create()->asMySQL();

        $this->data = compact('name', 'email', 'phone', 'date', 'from', 'fromTitle','volume', 'city');

        // insert to db
        DB::query(
            'insert into callback (name, phone, message, date) values (?, ?, ?, ?)',
            [$name, $phone, json_encode([
                'email' => $email,
                'city' => $city,
            ]), $date]
        );

        $this->data['id'] = DB::insertId();

        DB::query(
            'insert into callback_email (email, is_subscribed) select ?, 1 where not exists(select 1 from callback_email where email = ?)',
            [$email, $email]
        );

        $c = curl_init('https://crm.redgm.ru/rest/33/dfu6u7c7t4kqn8zh/crm.lead.add.json');
        curl_setopt($c, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($c, CURLOPT_HTTPHEADER, ['Content-Type: application/json']);
        curl_setopt($c, CURLOPT_POST, true);
        curl_setopt($c, CURLOPT_POSTFIELDS, json_encode([
            'fields' => [
                'TITLE' => 'redgm.ru - ' . $this->data['name'],
                'NAME' => explode(' ', $this->data['name'])[0],
                'LAST_NAME' => explode(' ', $this->data['name'])[1] ?? '',
                'EMAIL' => [[
                    'VALUE' => $this->data['email'],
                    'VALUE_TYPE' => 'WORK',
                ]],
                'PHONE' => [[
                    'VALUE' => $this->data['phone'],
                    'VALUE_TYPE' => 'WORK',
                ]],
                'SOURCE' => 'WEB',
                'COMMENTS' => implode("\n\n", [$this->data['city'], $this->data['volume']]),
            ],
        ]));
        curl_exec($c);

        exit(json_encode(['success' => $this->sendTelegram() && $this->sendMail(), 'errors' => $this->errors]));
    }

    protected function sendMail()
    {
        $m = new MailAssist(Core::siteParam('form_email'), 'Новая заявка с сайта');

        $fileData = $_FILES['file'] ?? '';
        if ($fileData && $fileData['error'] == UPLOAD_ERR_OK) {
            $m->file($fileData['tmp_name'], $fileData['name']);
            $fileData = <<<HTML
<br/><p><b>Файл прикреплен к этому сообщению</b></p>
HTML;
        } else {
            $fileData = '';
        }

        $userData = $_REQUEST['email'] ?? '';
        if ($userData) {
            $userData = <<<HTML
<br/><p><b>Прайс-лист отправлен клиенту</b></p>
HTML;

            $m2 = new MailAssist($this->data['email'], 'Прайс-лист');
            $m2->file($_SERVER['DOCUMENT_ROOT'] . '/uf/price.pdf', 'pricelist.pdf');
            $m2->content('Прайс-лист для ' . $this->data['name']);
            $m2->send();
        } else {
            $userData = '';
        }

        $html = <<<HTML
<p><b>Страница: </b> <a href="{$this->data['from']}">{$this->data['fromTitle']}</a></p>
<p></p>
<p><b>ID заявки: </b> {$this->data['id']}</p>
<p><b>Имя: </b> {$this->data['name']}</p>
<p><b>E-mail: </b> {$this->data['email']}</p>
<p><b>Телефон: </b> {$this->data['phone']}</p>
<p><b>Город: </b> {$this->data['city']}</p>
<p><b>Объем: </b> {$this->data['volume']}</p>
<p></p>
$fileData
$userData
HTML;

        $m->content($html);
        return $m->send();
    }

    protected function sendTelegram()
    {
        $patch = function ($i) {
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
                $i
            );
        };

        $fileData = $_FILES['file'] ?? '';
        if ($fileData && $fileData['error'] == UPLOAD_ERR_OK) {
            $fileData = 'Файл отправлен на почту';
        } else {
            $fileData = '';
        }

        $userData = $_REQUEST['price'] ?? '';
        if ($userData) {
            $userData = 'Прайс\\-лист отправлен клиенту';
        } else {
            $userData = '';
        }

        $md = <<<MD
**НОВАЯ ЗАЯВКА**

**Страница: ** [{$patch($this->data['fromTitle'])}]({$patch($this->data['from'])})

**ID заявки: ** {$patch($this->data['id'])}
**Имя: ** {$patch($this->data['name'])}
**E\-mail: ** {$patch($this->data['email'])}
**Телефон: ** {$patch($this->data['phone'])}
**Город: ** {$patch($this->data['city'])}
**Объем: ** {$patch($this->data['volume'])}

$fileData
$userData
MD;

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
        curl_exec($ch);
        return true;
    }
}
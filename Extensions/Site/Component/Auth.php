<?php
namespace App\Extensions\Site\Component;

use App\Extensions\Catalog\SessionAssist;
use App\Plugins\ReCaptcha\ReCaptcha;
use Simflex\Auth\Bootstrap;
use Simflex\Auth\CookieTokenBag;
use Simflex\Auth\Models\UserAuth;
use Simflex\Auth\SessionStorage;
use Simflex\Core\ComponentBase;
use Simflex\Core\Container;
use Simflex\Core\DB;
use Simflex\Core\Helpers\Str;
use Simflex\Core\Models\User;
use Simflex\Core\Session;

class Auth extends ComponentBase
{
    protected function normalizePhone(string $phone): string {
        $phone = preg_replace('/\D/', '', $phone);

        if (strlen($phone) === 11 && $phone[0] === '8') {
            $phone = '7' . substr($phone, 1);
        }
        elseif (strlen($phone) === 10) {
            $phone = '7' . $phone;
        }

        return $phone;
    }

    protected function content()
    {
        $r = Container::getRequest()->getPath();
        if (str_starts_with($r, '/auth/return/')) {
            $this->oauthComplete(Container::getRequest()->getUrlLastPart());
        }

        if (!method_exists($this, $_REQUEST['action'])) {
            exit('{"success":false}');
        }

        exit(json_encode($this->{$_REQUEST['action']}(), JSON_UNESCAPED_UNICODE));
    }

    protected function login()
    {
        if (Container::getUser()) {
            return ['success' => false, 'error' => 'logged_in'];
        }

        $login = DB::escape($_REQUEST['login'] ?? '');

        $password = (string) ($_REQUEST['password'] ?? null);

        if ($password === '') {
            $phone = DB::escape($_REQUEST['phone'] ?? '');
            return $this->handlePhoneLogin($phone);
        }

        $login = DB::escape($_REQUEST['login'] ?? '');

        $password = DB::escape($password);
        $user = User::findOne("login like '$login' or email like '$login' or phone like '$login'");
        if (!$user || !$user->active) {
            return ['success' => false, 'error' => 'wrong_username_or_password'];
        }

        if (!$this->verifyHash($password, $user->password)) {
            return ['success' => false, 'error' => 'wrong_username_or_password'];
        }

        $this->auth($user);
        return ['success' => true];
    }

    protected function sendSms($phone, $message)
    {
        $apiId = env('SMS_API_ID', '');
        if (!$apiId) {
            error_log('SMS_API_ID not set');
            return false;
        }

        if (env('SMS_DISABLE', 0) == 1) {
            error_log("SMS disabled. Would send to $phone: $message");
            return true;
        }

        $url = "https://sms.ru/sms/send?api_id=" . urlencode($apiId) .
            "&to=" . urlencode($phone) .
            "&msg=" . urlencode($message) .
            "&json=1";

        $response = file_get_contents($url);
        if (!$response) {
            error_log("SMS send failed: no response");
            return false;
        }

        $data = json_decode($response, true);
        if ($data['status'] !== 'OK' || $data['status_code'] !== 100) {
            error_log("SMS send failed: " . json_encode($data));
            return false;
        }

        return true;
    }

    protected function handlePhoneLogin($phone)
    {
        $phone = $this->normalizePhone($phone);
        if (strlen($phone) !== 11 || !preg_match('/^(7|8)\d{10}$/', $phone)) {
            return ['success' => false, 'error' => 'invalid_phone'];
        }

        $user = User::findOne("phone like '$phone'");
        if (!$user || !$user->active) {
            return ['success' => false, 'error' => 'user_not_found'];
        }

        Session::set('login_name', $user->name);

        $code = random_int(100000, 999999);

        $user->code = $code;
        if (!$user->save()) {
            return ['success' => false, 'error' => 'system_error', 'extra' => DB::error()];
        }

        $smsSent = $this->sendSms($phone, "Ваш код для входа: $code");
        if (!$smsSent) {
            return ['success' => false, 'error' => 'sms_send_failed'];
        }

        Session::set('login_phone', $phone);

        return ['success' => true];
    }

    protected function register()
    {
        if (Container::getUser()) {
            return ['success' => false, 'error' => 'logged_in'];
        }

        $name = $_REQUEST['name'] ?? null;
        $phone = $_REQUEST['phone'] ?? null;
        $email = $_REQUEST['email'] ?? null;

        if (!$name || !$phone) {
            return ['success' => false, 'error' => 'missing_data'];
        }

        $phone = $this->normalizePhone($phone);
        if (strlen($phone) !== 11 || !preg_match('/^(7|8)\d{10}$/', $phone)) {
            return ['success' => false, 'error' => 'invalid_phone'];
        }

        $cond = "phone like '$phone'";
        if ($email) {
            $cond .= " or email like '$email'";
        }
        $user = User::findOne($cond);

        if ($user) {
            return ['success' => false, 'error' => 'user_exists', 'modal' => 'modal-exist'];
        }

        $code = random_int(100000, 999999);
        Session::set('reg_pending', [
            'name' => $name,
            'phone' => $phone,
            'email' => $email ?: null,
            'code' => $code
        ]);

        $smsSent = $this->sendSms($phone, "Ваш код для регистрации: $code");
        if (!$smsSent) {
            return ['success' => false, 'error' => 'sms_send_failed'];
        }

        return ['success' => true];
    }

    protected function complete()
    {
        $u = User::findOne(['user_id' => $_REQUEST['u']]);
        if (!$u || !$u->code || $u->code != $_REQUEST['c']) {
            header('Location: /');
            exit;
        }

        $u->code = 0;
        $u->save();

        Session::set('email_confirmed', true);
        header('Location: /user/');
        exit;
    }

    protected function resendMail()
    {
        if (!Container::getUser()) {
            return ['success' => false];
        }

        $u = Container::getUser();
        if (!$u->code) {
            return ['success' => false];
        }


        return ['success' => true];
    }

    protected function logout()
    {
        if (!Container::getUser()) {
            header('Location: /');
            exit;
        }

        SessionStorage::set(0);
        Bootstrap::signOut();

        header('Location: /');
        exit;
    }

    protected function verifyCode()
    {
        $code = (string) ($_REQUEST['code'] ?? '');
        $phone = (string) ($_REQUEST['phone'] ?? '');

        if (!$code || !$phone) {
          return ['success' => false, 'error' => 'missing_fields'];
        }

        $phone = $this->normalizePhone($phone);
        $phone = DB::escape($phone);
        $code = DB::escape($code);

        $user = User::findOne("phone like '$phone'");

        if ($user) {
          if (!$user->active || $user->code != $code) {
            return ['success' => false, 'error' => 'not_correct_code'];
          }

          $user->code = 0;
          if (!$user->save()) {
            return ['success' => false, 'error' => 'system_error'];
          }

          $this->auth($user);
          return ['success' => true, 'name' => $user->name];
        } else {
          // Это регистрация: проверяем сессию
          $regData = Session::get('reg_pending');
          if (!$regData || $regData['phone'] != $phone || $regData['code'] != (int)$code) {
            return ['success' => false, 'error' => 'not_correct_code'];
          }

          // Создаём пользователя из сессии
          $user = new User();
          $user->role_id = 3;
          $user->active = 1;
          $user->login = $phone;
          $user->password = '';
          $user->email = $regData['email'];
          $user->name = $regData['name'];
          $user->phone = $phone;
          $user->hash = '';
          $user->hash_admin = '';
          $user->code = 0;

          if (!$user->save()) {
            return ['success' => false, 'error' => 'save_error', 'extra' => DB::error()];
          }

          $this->auth($user);
          return ['success' => true, 'name' => $user->name];
        }
    }

    protected function reset()
    {
        if (Container::getUser()) {
            return ['success' => false, 'error' => 'logged_in'];
        }

        if (!ReCaptcha::checkResponse()) {
            return ['success' => false];
        }

        $email = DB::escape($_REQUEST['email']);

        $user = User::findOne("login like '$email' or email like '$email'");
        if (!$user || !$user->active) {
            return ['success' => false, 'error' => 'user_not_found'];
        }

        $pw = Str::random(16);
        DB::query('update user set password = ? where user_id = ?', [$this->makeHash($pw), $user->user_id]);

        return ['success' => true];
    }

    protected function oauth()
    {
        $sb = null;
        switch ($_REQUEST['id']) {
            case 'vk':
                $sb = new Vk();
                break;
            case 'yandex':
                $sb = new Yandex();
                break;
        }

        if (!$sb) {
            header('Location: /');
            exit;
        }

        $sb->beginOAuth();
    }

    protected function detach()
    {
        if (!Container::getUser()) {
            header('Location: /');
            exit;
        }

        $u = Container::getUser();
        $id = DB::escape($_REQUEST['id']);
        DB::query("update user set {$id}_active = 0, {$id}_id = '' where user_id = ?", [$u->user_id]);
        $u->reload();
        header('Location: /user/');
        exit;
    }

    protected function oauthComplete(string $id)
    {
        $sb = null;
        switch ($id) {
            case 'vk':
                $sb = new Vk();
                break;
            case 'yandex':
                $sb = new Yandex();
                break;
        }

        if (!$sb) {
            var_dump('no sb');
            // header('Location: /');
            exit;
        }

        $id = DB::escape($id);

        $data = $sb->handleResponse();
        if (!$data['id']) {
            var_dump('no id');
            // header('Location: /');
            exit;
        }

        if (Session::get('oauth_admin_upload') ?? false) {
            Session::set('oauth_data', $data);
            header('Location: /admin/shop/product/product/?action=vkUploadAuth');
            exit;
        }

        $u = Container::getUser();
        if (!$u) {
            // find acc
            $u = User::findOne("{$id}_id like '{$data['id']};;%' or email like '{$data['email']}'");
            if (!$u) {
                // create user
                $u = new User();
                $u->role_id = 3;
                $u->active = 1;
                $u->login = $data['email'];
                $u->password = '';
                $u->email = $data['email'];
                $u->name = $data['first_name'];
                $u->last_name = $data['last_name'];
                $u->hash = '';
                $u->hash_admin = '';
                $u->code = 0;
                $u->phone = '';
                $u->{$id . '_id'} = implode(';;', [$data['id'], $data['name']]);
                $u->{$id . '_active'} = 1;

                if (!$u->save()) {
                    var_dump('cant save reg');
                    // header('Location: /');
                    exit;
                }

                $u->reload();

                // auth newly created
                $this->auth($u);
                header('Location: /user/');
                exit;
            }
        }

        // enable shit
        $r = DB::query("update user set {$id}_id = ?, {$id}_active = 1 where user_id = ?", [implode(';;', [$data['id'], $data['name']]), $u->user_id]);
        if (!$r) {
            var_dump('cant save normal', DB::error());
            // header('Location: /');
            exit;
        }

        $u->reload();

        // login
        $this->auth($u);
        header('Location: /user/');
        exit;
    }

    protected function auth($user)
    {
        SessionStorage::set($user->user_id);
        Bootstrap::authByUser($user);

        $auth = UserAuth::create($user->user_id);
        $cookies = new CookieTokenBag(CookieTokenBag::defaultPrefix());
        $cookies->set($auth->token, new \DateTime('1 WEEK'));
    }

    protected function verifyHash(string $in, string $hash): bool
    {
        if (strlen($hash) == 40) {
            $salt = substr($hash, 0, 8);
            return ($salt . md5($salt . $in)) == $hash;
        }

        $digestMeta = explode('$', $hash);
        if (!($digestMeta[2] ?? null)) {
            return false;
        }

        return hash_equals($hash, $this->makeHash($in, $digestMeta[2]));
    }

    protected function makeHash(string $in, string $salt = ''): string
    {
        if ($in === null) {
            throw new \InvalidArgumentException('Password input cannot be null');
        }
        return crypt($in, '$6$' . ($salt ?: Str::random(16)) . '$');
    }
}
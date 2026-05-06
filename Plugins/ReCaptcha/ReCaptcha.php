<?php
namespace App\Plugins\ReCaptcha;

class ReCaptcha
{
    public static function renderFunc($name, $id)
    {
        echo <<<JS
<script>
function $name (tok)
{
    const form = document.querySelector(`$id`);
    form.querySelector('input[data-rc]').value = tok;
    form.requestSubmit();
}
</script>
JS;

    }

    public static function renderSubmit($name)
    {
        echo 'data-sitekey="'.env('RC_SITE').'" data-callback="'.$name.'"';
    }

    public static function renderInput()
    {
        echo '<input data-rc type="hidden" name="g-recaptcha-response" value="" />';
    }

    public static function checkResponse()
    {
        if (env('RC_DISABLE')) {
            return true;
        }

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, 'https://www.google.com/recaptcha/api/siteverify');
        curl_setopt($ch,CURLOPT_POST, true);
        curl_setopt($ch,CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch,CURLOPT_POSTFIELDS, http_build_query([
            'secret' => env('RC_SECRET'),
            'response' => $_POST['g-recaptcha-response'] ?? '',
        ]));

        $ret = curl_exec($ch);
        curl_close($ch);

        $ret = json_decode($ret, true) ?: ['success' => false];
        return $ret['success'];
    }
}
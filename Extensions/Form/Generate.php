<?php
namespace App\Extensions\Form;

use FtpClient\FtpClient;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Worksheet\Worksheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Simflex\Core\DB;

class Generate
{
    public static function generateXlsx()
    {
        $sheet = new Spreadsheet();

        $ws = $sheet->getActiveSheet();
        $ws->setCellValue('A1', 'ID');
        $ws->setCellValue('B1', 'Имя');
        $ws->setCellValue('C1', 'Телефон');
        $ws->setCellValue('D1', 'Почта');
        $ws->setCellValue('E1', 'Город');
        $ws->setCellValue('F1', 'Дата');

        $i = 2;
        $q = DB::query('select * from callback order by date desc');
        while ($r = DB::fetch($q)) {
            $json = json_decode($r['message'], true) ?: ['email' => '', 'city' => ''];

            $ws->setCellValue('A' . $i, $r['callback_id']);
            $ws->setCellValue('B' . $i, $r['name']);
            $ws->setCellValue('C' . $i, $r['phone']);
            $ws->setCellValue('D' . $i, $json['email']);
            $ws->setCellValue('E' . $i, $json['city']);
            $ws->setCellValue('F' . $i, $r['date']);

            ++$i;
        }

        $xlsx = new Xlsx($sheet);
        $xlsx->save('/var/www/u109860/data/www/new.redgm.ru/uf/out.xlsx');

        self::uploadToFtp();
    }

    public static function uploadToFtp()
    {
        $ftp = new FtpClient();
        $ftp->connect(env('FTP_HOST'));
        $ftp->login(env('FTP_USER'), env('FTP_PASS'));
        $ftp->chdir('/files');
        $ftp->put('orders.xlsx', '/var/www/u109860/data/www/new.redgm.ru/uf/out.xlsx', FTP_BINARY);
        $ftp->quit();
    }

    public static function downloadFromFtp()
    {
        $ftp = new FtpClient();
        $ftp->connect(env('FTP_HOST'));
        $ftp->login(env('FTP_USER'), env('FTP_PASS'));
        $ftp->pasv(true);
        $ftp->chdir('/files/Price');

        $files = $ftp->nlist();
        $ftp->get('/var/www/u109860/data/www/new.redgm.ru/uf/price.pdf', $files[0], FTP_BINARY);
        $ftp->quit();
    }
}